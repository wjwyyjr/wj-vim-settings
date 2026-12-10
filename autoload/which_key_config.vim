" *****************************************************************************
"                 Copyright (C) 2026, Bruce Wang. All Rights Reserved
"
"   FileName:   which_key_config.vim
"   Desc:       vim-which-key Chinese menu & grouping configuration
"   Author:     Bruce Wang
"   Email:      wjwyyjr@gmail.com
"   LastChange: 2026-12-06
" *****************************************************************************
function! which_key_config#Setup() abort
    let g:which_key_use_floating_win = 1        " 使用 Vim 9 原生浮窗展示按键提示面板
    let g:which_key_hspace           = 2        " 列与列之间保留 2 格紧凑间距，便于多列完整显示

    let g:which_key_map = {}

    " 顶层高频单键与屏蔽多余编号标签
    let g:which_key_map['1'] = '切换 1~0 号标签页'
    let g:which_key_map['2'] = 'which_key_ignore'
    let g:which_key_map['3'] = 'which_key_ignore'
    let g:which_key_map['4'] = 'which_key_ignore'
    let g:which_key_map['5'] = 'which_key_ignore'
    let g:which_key_map['6'] = 'which_key_ignore'
    let g:which_key_map['7'] = 'which_key_ignore'
    let g:which_key_map['8'] = 'which_key_ignore'
    let g:which_key_map['9'] = 'which_key_ignore'
    let g:which_key_map['0'] = 'which_key_ignore'
    let g:which_key_map['-'] = '上一个标签页'
    let g:which_key_map['+'] = '下一个标签页'
    let g:which_key_map['a'] = '切换 .h / .cpp 文件'
    let g:which_key_map['b'] = 'Buffer 模糊切换'
    let g:which_key_map['d'] = '关闭当前 Buffer'
    let g:which_key_map['D'] = '仅保留当前 Buffer'
    let g:which_key_map['e'] = '编辑 .vimrc 配置'
    let g:which_key_map['G'] = '当前文件 Git 提交历史'
    let g:which_key_map['h'] = '打开中文速查表 (help.md)'
    let g:which_key_map['H'] = '查阅光标词 Vim 帮助'
    let g:which_key_map['I'] = '[Verilog] 追踪端口信号'
    let g:which_key_map['k'] = '高亮标记当前单词'
    let g:which_key_map['K'] = '清除全部单词高亮'
    let g:which_key_map['o'] = '打开头文件 / [V]返回例化'
    let g:which_key_map['p'] = '粘贴生成函数实现'
    let g:which_key_map['s'] = '重载 .vimrc 使配置生效'
    let g:which_key_map['u'] = '跳至声明 / [V]例化起始'
    let g:which_key_map['U'] = '跳至函数实现'
    let g:which_key_map['y'] = '复制函数声明'
    let g:which_key_map['z'] = '最大化/还原当前分屏'

    " Tabular 快速对齐提示
    let g:which_key_map['=']  = '按 = 号垂直对齐'
    let g:which_key_map['l']  = '按 | 竖线垂直对齐'
    let g:which_key_map['\']  = '按 \ 反斜杠垂直对齐'
    let g:which_key_map[':']  = '按 : 冒号垂直对齐'
    let g:which_key_map[';']  = '按 ; 分号垂直对齐'
    let g:which_key_map["'"]  = '按单引号垂直对齐'
    let g:which_key_map["''"] = '按行尾单引号垂直对齐'
    let g:which_key_map['"']  = '按双引号垂直对齐'
    let g:which_key_map['_']  = '按 - 横线垂直对齐'
    let g:which_key_map[' ']  = '按空格垂直对齐'

    " LeaderF 模糊搜索（由于 ,f 自身已绑定菜单，which-key 会将 f* 展开显示）
    let g:which_key_map['f']   = 'LeaderF 功能菜单'
    let g:which_key_map['ff']  = '搜索函数 / 端口信号'
    let g:which_key_map['fm']  = '最近打开的文件 (MRU)'
    let g:which_key_map['ft']  = '当前 Buffer 符号'
    let g:which_key_map['fb']  = '全部 Buffer 符号'
    let g:which_key_map['fl']  = '搜索当前文件行'
    let g:which_key_map['fw']  = '切换已打开窗口'
    let g:which_key_map['fr']  = 'ripgrep 交互全局搜索'
    let g:which_key_map['fra'] = 'rg 搜光标词(无边界)'
    let g:which_key_map['frb'] = 'rg 搜光标词(整词匹配)'
    let g:which_key_map['frc'] = 'rg 搜光标词(正则无边界)'
    let g:which_key_map['frd'] = 'rg 搜光标词(正则整词)'

    " Git 与交互替换（由于 ,g 与 ,r 自身已有绑定，展开显示中文说明）
    let g:which_key_map['g']  = '仓库 Git 提交历史 (GV)'
    let g:which_key_map['gs'] = '打开 Git 状态面板'
    let g:which_key_map['gd'] = '查看当前文件 Diff'
    let g:which_key_map['r']  = '交互式替换词 (EasyReplace)'
    let g:which_key_map['rc'] = '直接替换光标下单词'

    " 插入与 Verilog 自动辅助（由于 ,i 自身已有绑定，展开显示中文说明）
    let g:which_key_map['i']   = '跳至定义 / [V]跟随例化'
    let g:which_key_map['ic']  = '插入 80 字符分割线'
    let g:which_key_map['ii']  = '[Verilog] 自动例化子模块'
    let g:which_key_map['ip']  = '[Verilog] 自动提取参数'
    let g:which_key_map['ipv'] = '[Verilog] 填充参数值'
    let g:which_key_map['ir']  = '[Verilog] 自动声明 reg'
    let g:which_key_map['iw']  = '[Verilog] 自动声明 wire'
    let g:which_key_map['id']  = '[Verilog] 自动补全声明'
    let g:which_key_map['it']  = '[Verilog] 打开 RTL 树'
    let g:which_key_map['if']  = '[Verilog] 插入目录注释'
    let g:which_key_map['al']  = '[Verilog] 对齐信号声明'
    let g:which_key_map['blk'] = '[Verilog] 生成 always 块'
    let g:which_key_map['bus'] = '[Verilog] 生成总线信号'
    let g:which_key_map['clk'] = '[Verilog] 生成时钟信号'
    let g:which_key_map['sig'] = '[Verilog] 生成普通信号'
    let g:which_key_map['neg'] = '[Verilog] 信号取反'
    let g:which_key_map['inv'] = '[Verilog] 逻辑反转'
    let g:which_key_map['hd']  = '[Verilog] 插入文件头注释'

    " EasyMotion 与视图开关（由于 ,w 自身已有绑定，展开显示中文说明）
    let g:which_key_map['w']  = 'EasyMotion 单词跳转'
    let g:which_key_map['wc'] = '切换搜索忽略大小写 (ic)'
    let g:which_key_map['ww'] = '切换自动折行 (wrap)'

    " 双逗号扩展（由于 ,, 为 EasyMotion 前缀，展开显示中文说明）
    let g:which_key_map[',']   = 'EasyMotion 跳转前缀'
    let g:which_key_map[',i']  = '安装插件 (PlugInstall)'
    let g:which_key_map[',u']  = '更新插件 (PlugUpdate)'
    let g:which_key_map[',c']  = '清理插件 (PlugClean)'
    let g:which_key_map[',y']  = '复制到系统剪切板'
    let g:which_key_map[',p']  = '从系统剪切板粘贴'
    let g:which_key_map[',t']  = '生成 try-catch 代码块'
    let g:which_key_map[',fp'] = '格式化 C++ 函数参数'
    let g:which_key_map[',if'] = '格式化 C++ if 语句'

    " 二级中文分组菜单（纯前缀键，按下后进入子菜单）
    let g:which_key_map.c = {
                \ 'name' : '+检查与代码注释',
                \ 'k' : '开启 ALE 并立即检查',
                \ 't' : '切换 ALE 开/关状态',
                \ 'q' : '关闭 ALE 并清空标记',
                \ 'c' : '注释/反注释当前行',
                \ 'u' : '取消注释',
                \ 'l' : '左对齐注释',
                \ 'b' : '两端对齐注释',
                \ 's' : '性感块注释',
                \ 'A' : '行尾追加注释',
                \ 'y' : '复制并注释',
                \ 'm' : '最小化块注释',
                \ 'n' : '嵌套注释',
                \ 'i' : '逐行反转注释',
                \ ' ' : '切换注释状态',
                \ '$' : '注释到行尾',
                \ 'a' : '切换注释符风格',
                \ }

    let g:which_key_map.j = {
                \ 'name' : '+LSP 代码导航 (Verible)',
                \ 'd' : '跳转到定义',
                \ 'r' : '查找所有引用',
                \ 'h' : '悬停查看端口/类型',
                \ }

    let g:which_key_map.m = {
                \ 'name' : '+编译构建',
                \ 'c' : 'iverilog 异步编译当前文件',
                \ }

    let g:which_key_map.v = {
                \ 'name' : '+配置与格式化',
                \ 'c' : '编辑自定义配置',
                \ 'p' : '编辑自定义插件',
                \ }
    let g:which_key_map['vc'] = '编辑自定义配置'
    let g:which_key_map['vp'] = '编辑自定义插件'

    let g:which_key_map.n = {
                \ 'name' : '+Verilog 时序波形',
                \ 'e' : { 'name': '+neg', 'g': '[Verilog] 信号取反' },
                \ }

    let g:which_key_map['/'] = {
                \ 'name' : '+Verilog 自动注释',
                \ '/' : '自动块注释',
                \ 'e' : '行尾对齐注释',
                \ }

    call which_key#register(',', 'g:which_key_map')
endfunction
