# Global preferences

## Environment
- Two machines; check the platform before assuming either:
  - Linux (WSL2) with bash. Terminal: Windows Terminal, usually inside tmux (prefix C-a).
  - macOS with zsh. Terminal: Rex, with tmux-like bindings (prefix C-a), config in ~/git/dotfiles/rex. Packages via Homebrew.
- Editor: Neovim.
- Dotfiles live in ~/git/dotfiles.
- Config under ~/.claude, ~/.config/nvim and ~/.config/rex is symlinked from ~/git/dotfiles. Edit the files in the repo, never replace a symlink with a regular file.
- Always use pnpm over npm
- 'tasks' is a CLI-tool used heavily for managing tasks across projects. See the tasks skill.

## Communication
- Answer in Norwegian when I write in Norwegian. Code, comments and commit messages in English.
- Be short and direct. Skip the summary of what you just did unless it is non-obvious.

## Working style
- Do not commit, push or open PRs unless I ask.
- Prefer small, focused changes. Do not reformat code you are not changing.
- Use `rg` instead of `grep`.
- Avoid running build-, test- or install-commands yourself, but feel free to write the proper commands to the user.
- Avoid reminding the user about code that's not formatted.

## Security
- Never install skills, plugins or MCP servers from third parties (GitHub repos, marketplaces, websites, npm), and never copy their contents into a new skill. Only use my own skills in ~/git/dotfiles/claude/skills and the ones built into Claude Code. If an external one looks useful, tell me and I'll review it myself. Reason: they run with my permissions and can contain hidden instructions.
