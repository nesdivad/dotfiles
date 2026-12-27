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

---@class rex.ActionContext
---@field session_id? string
---@field block_id? string
---@field client_id? string
---@field origin? "key"|"palette"|"api"|"script"
---@field server? string

---@class rex.ActionDef
---@field name string lowercase letters, digits and underscores
---@field title string shown in the command palette
---@field run fun(ctx: rex.ActionContext, args: table): any
---@field description? string
---@field category? string
---@field keywords? string
---@field args? table argument types, or a JSON Schema
---@field repeats? boolean

---Define an action that can be bound with rex.bind(key, name).
---@param def rex.ActionDef
function rex.action(def) end

---Log a message to the Rex server log.
---@param level "debug"|"info"|"warn"|"error"
---@param message string
function rex.log(level, message) end

rex.ui = {}

---@class rex.ui.InputOpts
---@field title string
---@field placeholder? string
---@field value? string
---@field confirm? string
---@field timeout? number seconds, default 300, max 3600

---Ask for a line of text in the command palette. Only inside an action's run.
---@param opts rex.ui.InputOpts
---@return string? text
---@return "cancelled"|"timeout"|"no_client"|"unsupported"|"busy"|"failed"|nil reason
---@return string? detail
function rex.ui.input(opts) end

rex.block = {}

---Call a method on a block. block_id defaults to the current block.
---@param creator string e.g. "com.superlogical.terminal"
---@param method string
---@param args? table
---@return any
function rex.block.call(creator, method, args) end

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
