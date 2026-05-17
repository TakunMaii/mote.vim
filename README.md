# mote.vim

Basic Vim syntax support for the `mote` language.

## Features

- Filetype detection for `*.mote`
- Basic syntax highlighting for:
  - keywords
  - declarations and calls
  - builtins
  - primitive types
  - user-defined type names
  - members and struct literal fields
  - constants
  - strings and chars
  - numbers
  - line and block comments

## Installation

### vim-plug

```vim
Plug 'YOUR_GITHUB_NAME/mote.vim'
```

### packer.nvim

```lua
use 'YOUR_GITHUB_NAME/mote.vim'
```

### lazy.nvim

```lua
{
  'YOUR_GITHUB_NAME/mote.vim',
}
```

### Native packages

Clone into:

```text
~/.vim/pack/plugins/start/mote.vim
```

or for Neovim:

```text
~/.local/share/nvim/site/pack/plugins/start/mote.vim
```

## Notes

This repository intentionally starts small. It is structured like a standard Vim
plugin so it can grow later with indentation rules, compiler integration, or
additional tooling support.
