-- Git: new branch
rex.action({
  name = "new_branch",
  title = "Git: New Branch…",
  run = function()
    local name, why = rex.ui.input({
      title = "New branch",
      placeholder = "feature/…",
      value = "feature/",
      confirm = "Create branch",
    })
    if name == nil then
      if why ~= "cancelled" then
        rex.log("warn", "new_branch: " .. why)
      end
      return
    end

    -- Type the command at the focused terminal's prompt.
    rex.block.call("com.superlogical.terminal", "write", {
      data = "git switch -c " .. name .. "\r",
    })
  end,
})

rex.bind("ctrl+a>b", "new_branch")
