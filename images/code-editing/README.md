These images contain text editors configured to edit computer code.

# Images

 - A podman-compatible Containerfile
 - An apptainer-compatible definition file (`./build-apptainer-image.bash` to build)

# Main features

 - Emacs configured the way I like it. This includes:
   * LSP-assisted programming with eglot in Emacs for Python, C, and C++
   * Auto-formatting with Ruff when saving Python files
   * Auto-formatting with clang-format when saving C files

 - Vim configured to auto-format with Ruff when saving corresponding files.

# Main software used in these images

 - The [Ubuntu](https://ubuntu.com/) GNU/Linux container image
 - The [Ruff](https://docs.astral.sh/ruff/) Python linter and code formatter
 - The [clangd](https://clangd.llvm.org/) language server for C and C++
 - The [clang-format](https://clang.llvm.org/docs/ClangFormat.html) tool to format C and C++ code
 - The [GNU Emacs](https://www.gnu.org/software/emacs/) text editor
 - The [Vim](https://www.vim.org/) text editor
 - The [vim-plug](https://github.com/junegunn/vim-plug) pluggin manager for Vim
 - The [vim-lsp](https://github.com/prabirshrestha/vim-lsp) language server protocol for Vim
