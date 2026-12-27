---@meta

---@class rex
rex = {}

---@class rex.Matcher

---@class rex.BindingContext

---Bind a key to an action by name, or to a function.
---@param key string e.g. "ctrl+g"
---@param action string|fun(ctx: rex.BindingContext, ev: table): boolean?
---@param args? table arguments passed to the action
function rex.bind(key, action, args) end

---Remove a binding or mode. Only while the file loads.
---@param key string
function rex.unbind(key) end

---Set a setting. Only while the file loads. Set an item to false to remove it.
---@param name string e.g. "resume.trust.nvim.dir"
---@param value table|string|number|boolean
function rex.set(name, value) end

---Define an action that can be bound with rex.bind(key, name).
---@param def { name: string, run: function }
function rex.action(def) end

---Register an event handler. Only while the file loads.
---@param event string e.g. "block_closed"
---@param handler function
function rex.on(event, handler) end

rex.match = {}

---Match a path under a directory (~ allowed).
---@param dir string
---@return rex.Matcher
function rex.match.under(dir) end

---Match any argument. Requires detect = true in the rule.
---@return rex.Matcher
function rex.match.any() end
