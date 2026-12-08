" *****************************************************************************
"                 Copyright (C) 2025, Bruce Wang. All Rights Reserved
"
"   FileName:   verilog_func.vim
"   Desc:       function for verilog/systemverilog
"   Author:     Bruce Wang
"   Email:      wjwyyjr@gmail.com
"   LastChange: 2026-12-05
"   History:    2025-05-11 Create by Bruce Wang
" *****************************************************************************
function! verilog_func#AddVerilogFileDir()
    call append(line(".") + 0, '//Local Variables:' )
    call append(line(".") + 1, '//verilog-library-directories:(".")' )
    call append(line(".") + 2, '//verilog-library-directories-recursive:0' )
endfunction

function! verilog_func#FormatVerilog(...) range abort
    let l:use_range = a:0 > 0 ? a:1 : 0
    let l:cmd = 'verilog-format --failsafe_success=false --column_limit=200 --indentation_spaces=4'
                \ . ' --assignment_statement_alignment=align'
                \ . ' --case_items_alignment=align'
                \ . ' --class_member_variable_alignment=align'
                \ . ' --distribution_items_alignment=align'
                \ . ' --enum_assignment_statement_alignment=align'
                \ . ' --formal_parameters_alignment=align'
                \ . ' --formal_parameters_indentation=indent'
                \ . ' --module_net_variable_alignment=align'
                \ . ' --named_parameter_alignment=align'
                \ . ' --named_parameter_indentation=indent'
                \ . ' --named_port_alignment=align'
                \ . ' --named_port_indentation=indent'
                \ . ' --port_declarations_alignment=align'
                \ . ' --port_declarations_indentation=indent'
                \ . ' --port_declarations_right_align_packed_dimensions=true'
                \ . ' --port_declarations_right_align_unpacked_dimensions=true'
                \ . ' --struct_union_members_alignment=align'
                \ . ' --wrap_end_else_clauses=true'

    if l:use_range
        let l:cmd .= ' --lines=' . a:firstline . '-' . a:lastline
    endif
    let l:cmd .= ' -'

    let l:view = winsaveview()
    let l:lines = getline(1, '$')
    let l:formatted = systemlist(l:cmd, l:lines)

    if v:shell_error != 0 || empty(l:formatted)
        echohl WarningMsg
        echom 'verilog-format 格式化失败，请检查语法错误'
        echohl None
        return
    endif

    if l:formatted !=# l:lines
        let l:old_len = line('$')
        call setline(1, l:formatted)
        if len(l:formatted) < l:old_len
            silent! undojoin
            silent! execute (len(l:formatted) + 1) . ',$delete _'
        endif
    endif
    call winrestview(l:view)
endfunction

" 向上查找工程中的 .ale_verilator.opt 或 filelist.f，提取包含目录(-I/-y)供 ALE Verilator 使用
function! verilog_func#GetVerilatorOptions() abort
    let l:base_opts = '-I/home/wj/IC_Design --lint-only -Wall'
    let l:cur_dir = expand('%:p:h')
    if empty(l:cur_dir)
        return l:base_opts
    endif

    " 1. 优先读取项目根自定义的 .ale_verilator.opt
    let l:opt_file = findfile('.ale_verilator.opt', l:cur_dir . ';')
    if !empty(l:opt_file) && filereadable(l:opt_file)
        let l:custom_lines = filter(readfile(l:opt_file), {_, v -> v !~# '^\s*$' && v !~# '^\s*#'})
        if !empty(l:custom_lines)
            return join(l:custom_lines, ' ') . ' --lint-only -Wall'
        endif
    endif

    " 2. 查找 filelist.f 提取搜索目录 (-y / +incdir+)，避免直接 -f 引起当前缓冲区模块重定义报错
    let l:flist = ''
    for l:candidate in ['filelist.f', 'rtl/filelist.f', 'filelist/filelist.f']
        let l:found = findfile(l:candidate, l:cur_dir . ';')
        if !empty(l:found) && filereadable(l:found)
            let l:flist = fnamemodify(l:found, ':p')
            break
        endif
    endfor

    if empty(l:flist)
        return l:base_opts
    endif

    let l:flist_dir = fnamemodify(l:flist, ':h')
    let l:dirs = {}
    for l:raw in readfile(l:flist)
        let l:line = trim(l:raw)
        if empty(l:line) || l:line =~# '^//' || l:line =~# '^#'
            continue
        endif
        if l:line =~# '^+incdir+'
            let l:inc = substitute(l:line, '^+incdir+', '', '')
            let l:abs = l:inc =~# '^/' ? l:inc : simplify(l:flist_dir . '/' . l:inc)
            if isdirectory(l:abs)
                let l:dirs[l:abs] = 1
            endif
        elseif l:line =~# '^-y\s\+'
            let l:ydir = substitute(l:line, '^-y\s\+', '', '')
            let l:abs = l:ydir =~# '^/' ? l:ydir : simplify(l:flist_dir . '/' . l:ydir)
            if isdirectory(l:abs)
                let l:dirs[l:abs] = 1
            endif
        elseif l:line !~# '^[-+]'
            let l:fpath = l:line =~# '^/' ? l:line : simplify(l:flist_dir . '/' . l:line)
            let l:fdir = fnamemodify(l:fpath, ':h')
            if isdirectory(l:fdir)
                let l:dirs[l:fdir] = 1
            endif
        endif
    endfor

    let l:extra = []
    for l:d in keys(l:dirs)
        call add(l:extra, '-I' . shellescape(l:d) . ' -y ' . shellescape(l:d))
    endfor

    return empty(l:extra) ? l:base_opts : (l:base_opts . ' ' . join(l:extra, ' '))
endfunction
