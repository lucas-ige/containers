" Copyright (c) 2026 Institut des Géosciences de l'Environnement, France.
"
" License: BSD 3-clause "new" or "revised" license (BSD-3-Clause).
"
" Vim customization.

" Trim trailing spaces
fun! TrimTrailingSpaces()
	let l:save = winsaveview()
	keeppatterns %s/\s\+$//e
	call winrestview(l:save)
endfun
autocmd BufWritePre * if !&binary | call TrimTrailingSpaces() | endif
