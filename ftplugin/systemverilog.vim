" *****************************************************************************
"                 Copyright (C) 2025, Bruce Wang. All Rights Reserved
"
"   FileName:   systemverilog.vim
"   Desc:       some setting for verilog/systemverilog
"   Author:     Bruce Wang
"   Email:      wjwyyjr@gmail.com
"   LastChange: 2026-12-05
"   History:    2025-05-11 Create by Bruce Wang
" *****************************************************************************
" Plug: verilog_systemverilog (buffer-local mappings)
nnoremap <buffer> <leader>u :VerilogGotoInstanceStart<CR>
nnoremap <buffer> <leader>i :VerilogFollowInstance<CR>
nnoremap <buffer> <leader>o :VerilogReturnInstance<CR>
nnoremap <buffer> <leader>I :VerilogFollowPort<CR>

" 强化 gf 跳文件能力：补充常见 RTL 与头文件路径及后缀名
setlocal path+=.,..,../rtl,../inc,../include,../../rtl,../../inc
setlocal suffixesadd+=.sv,.svh,.v,.vh

" 动态适配当前工程 filelist.f 目录结构给 ALE Verilator 使用
let b:ale_verilog_verilator_options = verilog_func#GetVerilatorOptions()

" 一键调用 iverilog 异步编译当前文件，报错直接导入 Quickfix 跳转
nnoremap <buffer> <leader>mc :compiler iverilog \| AsyncRun iverilog -g2012 -Wall -o /tmp/vim_iverilog.out %:p<CR>

" Plug: auto-pairs
if exists('g:AutoPairsLoaded')
    let b:AutoPairs = {'(':')', '[':']', '{':'}','"':'"'}
endif

" my own func
nnoremap <buffer> <leader>if  :call verilog_func#AddVerilogFileDir()<CR>
nnoremap <buffer> <leader>v   :call verilog_func#FormatVerilog(0)<CR>
xnoremap <buffer> <leader>v   :call verilog_func#FormatVerilog(1)<CR>
