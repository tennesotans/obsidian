Having syncthing copy git info is *bad*!
A good idea is to add/commit/push/pull from a single machine to avoid conflicts.

```
// Syncthing Ignore Patterns (.stignore)
// Ignore all Git internal data, worktrees, and repository metadata

// Core Git repository directory and worktree metadata
(?d).git
(?d).git/
(?d).git/worktrees/

// Git configuration, attributes, and submodule files
(?d).gitignore
(?d).gitmodules
(?d).gitattributes
(?d).gitkeep
(?d).mailmap
(?d).gitconfig

// Temporary merge, patch, and rebase artifacts
(?d)*.orig
(?d)*.rej
(?d)*~
(?d).#*
(?d)#*#
```