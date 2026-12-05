" *****************************************************************************
"                 Copyright (C) 2025, Bruce Wang. All Rights Reserved
"
"   FileName:   eda.vim
"   Desc:       EDA & IC design filetype detection
"   Author:     Bruce Wang
"   Email:      wjwyyjr@gmail.com
"   LastChange: 2026-12-05
" *****************************************************************************
" 约束与功耗意图文件按 Tcl 高亮
augroup EDAFiletypeDetect
    autocmd!
    autocmd BufNewFile,BufRead *.sdc,*.xdc,*.upf,*.cpf setfiletype tcl
    " 波形/寄生/反标大文件禁用语法与撤销以防止 Vim 卡死
    autocmd BufReadPre *.vcd,*.spef,*.sdf setlocal syntax=off foldmethod=manual noswapfile bufhidden=unload
    autocmd BufEnter,BufRead *.vcd,*.spef,*.sdf setlocal ft=
augroup END
