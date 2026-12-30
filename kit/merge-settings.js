// Adds or removes the kit's settings without touching anything else in settings.json.
// Run by install.sh with macOS's built-in osascript.
// Arguments: mode (add or remove), settings, kit settings, state, hook command, settings out, state out
ObjC.import('Foundation')

function read(path, fallback) {
  if (!$.NSFileManager.defaultManager.fileExistsAtPath(path)) return fallback
  const text = ObjC.unwrap($.NSString.stringWithContentsOfFileEncodingError(path, $.NSUTF8StringEncoding, null))
  if (text === undefined) throw new Error('Could not read ' + path)
  if (text.trim() === '') return fallback
  const value = JSON.parse(text)
  if (value === null || typeof value !== 'object' || Array.isArray(value)) throw new Error(path + ' is not a settings file')
  return value
}

function write(path, value) {
  const ok = $(JSON.stringify(value, null, 2) + '\n')
    .writeToFileAtomicallyEncodingError(path, true, $.NSUTF8StringEncoding, null)
  if (!ok) throw new Error('Could not write ' + path)
}

function add(settings, kit, state, hookCommand) {
  const log = []
  const permissions = (settings.permissions = settings.permissions || {})
  for (const list of ['ask', 'deny']) {
    permissions[list] = permissions[list] || []
    for (const rule of kit.permissions[list]) {
      if (permissions[list].includes(rule)) continue
      permissions[list].push(rule)
      if (!state[list].includes(rule)) state[list].push(rule)
      log.push('add ' + list + ' rule: ' + rule)
    }
  }
  if (permissions.defaultMode === undefined) {
    permissions.defaultMode = kit.permissions.defaultMode
    state.defaultMode = kit.permissions.defaultMode
    log.push('start sessions in Manual mode (Claude asks before changes)')
  }
  const hooks = (settings.hooks = settings.hooks || {})
  const before = (hooks.PreToolUse = hooks.PreToolUse || [])
  const present = before.some((group) => (group.hooks || []).some((hook) => hook.command === hookCommand))
  if (!present) {
    before.push({ matcher: 'Bash', hooks: [{ type: 'command', command: hookCommand }] })
    log.push('add the guard before terminal commands')
  }
  return log
}

function remove(settings, state, hookCommand) {
  const permissions = settings.permissions || {}
  for (const list of ['ask', 'deny']) {
    if (!permissions[list]) continue
    permissions[list] = permissions[list].filter((rule) => !state[list].includes(rule))
    if (permissions[list].length === 0) delete permissions[list]
  }
  if (state.defaultMode && permissions.defaultMode === state.defaultMode) delete permissions.defaultMode
  if (settings.permissions && Object.keys(permissions).length === 0) delete settings.permissions
  if (settings.hooks && settings.hooks.PreToolUse) {
    settings.hooks.PreToolUse = settings.hooks.PreToolUse
      .map((group) => ({ ...group, hooks: (group.hooks || []).filter((hook) => hook.command !== hookCommand) }))
      .filter((group) => group.hooks.length > 0)
    if (settings.hooks.PreToolUse.length === 0) delete settings.hooks.PreToolUse
    if (Object.keys(settings.hooks).length === 0) delete settings.hooks
  }
  return ["remove the kit's safety rules and guard from settings.json"]
}

function run([mode, settingsPath, kitPath, statePath, hookCommand, settingsOut, stateOut]) {
  const settings = read(settingsPath, {})
  const state = Object.assign({ ask: [], deny: [] }, read(statePath, {}))
  const log = mode === 'remove'
    ? remove(settings, state, hookCommand)
    : add(settings, read(kitPath, null), state, hookCommand)
  write(settingsOut, settings)
  write(stateOut, state)
  return log.join('\n')
}
