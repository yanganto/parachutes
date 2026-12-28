call plug#begin('~/.config/nvim/plugged')
let g:plug_url_format = 'git@github.com:%s.git'
" Displays
Plug 'kshenoy/vim-signature'
Plug 'Yggdroot/indentLine'
Plug 'tpope/vim-commentary'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'RRethy/vim-illuminate'

" Browsing
Plug 'scrooloose/nerdtree'
Plug 'Xuyuanp/nerdtree-git-plugin'
Plug 'liuchengxu/vim-clap'
Plug 'ludovicchabant/vim-gutentags'
Plug 'liuchengxu/vista.vim'
Plug 'JefferyBoy/search_highlight.nvim'

" Editor
Plug 'tpope/vim-surround'
Plug 'tpope/vim-repeat'
Plug 'dhruvasagar/vim-table-mode'
Plug 'tpope/vim-speeddating'
Plug 'easymotion/vim-easymotion'
Plug 'Konfekt/FastFold'
Plug 'ntpeters/vim-better-whitespace'
Plug 'jiangmiao/auto-pairs'
" Need to pack with nix
" Plug 'raghur/vim-ghost', {'do': ':GhostInstall'}
Plug 'gyim/vim-boxdraw'
Plug 'embear/vim-localvimrc'
Plug 'sindrets/diffview.nvim'

" Version Control Helper
Plug 'airblade/vim-gitgutter'
Plug 'tpope/vim-fugitive'
Plug 'junegunn/gv.vim'

" Syntax
Plug 'cespare/vim-toml'
Plug 'peterhoeg/vim-qml'
Plug 'jceb/vim-orgmode'
Plug 'rhysd/vim-clang-format'
Plug 'digitaltoad/vim-pug'
Plug 'ekalinin/Dockerfile.vim'
Plug 'ap/vim-css-color'
Plug 'pangloss/vim-javascript'
Plug 'mxw/vim-jsx'
Plug 'LnL7/vim-nix'
Plug 'tasn/vim-tsx'
Plug 'qnighy/lalrpop.vim'
Plug 'martinda/Jenkinsfile-vim-syntax'
Plug 'chase/vim-ansible-yaml'
Plug 'tomlion/vim-solidity'
Plug 'jvirtanen/vim-hcl'
" Plug 'zchee/nvim-go', { 'do': 'make'}
" Plug 'posva/vim-vue'
Plug 'hashivim/vim-terraform'
Plug 'yorinasub17/vim-terragrunt'
Plug 'armannikoyan/rusty'
Plug 'yanganto/move.vim', {'branch': 'sui-move'}
Plug 'ekalinin/Dockerfile.vim'
Plug 'earthly/earthly.vim', { 'branch': 'main' }


" Linter
Plug 'neovim/nvim-lspconfig'
Plug 'hrsh7th/nvim-cmp'
Plug 'neovim/nvim-lspconfig'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'hrsh7th/cmp-cmdline'
Plug 'hrsh7th/cmp-vsnip'
Plug 'hrsh7th/vim-vsnip'

Plug 'ojroques/nvim-lspfuzzy'

" Helper
Plug 'yanganto/nvim-translate-byte-literal', {'branch': 'master'}
Plug 'David-Kunz/gen.nvim'
" Plug 'yetone/avante.nvim'
" " Deps
" Plug 'nvim-lua/plenary.nvim'
" Plug 'MunifTanjim/nui.nvim'
" Plug 'MeanderingProgrammer/render-markdown.nvim'

" " Optional deps
" Plug 'hrsh7th/nvim-cmp'
" Plug 'nvim-tree/nvim-web-devicons' "or Plug 'echasnovski/mini.icons'
" Plug 'HakonHarnes/img-clip.nvim'
" Plug 'zbirenbaum/copilot.lua'
" Plug 'stevearc/dressing.nvim' " for enhanced input UI
" Plug 'folke/snacks.nvim' " for modern input UI

" TODO: fix this on Nix
Plug 'yanganto/nvim-translate', {'branch': 'master'}

Plug 'editorconfig/editorconfig-vim'

Plug 'folke/lsp-colors.nvim'

call plug#end()

""""""""""""""""""
""" Preset Env """
""""""""""""""""""

set encoding=utf-8
set langmenu=zh_TW.UTF-8
set guifont=Fira\ Code:h12


hi Comment ctermfg=12 gui=bold guifg=Blue
hi Search cterm=NONE ctermfg=black ctermbg=gray
highlight ExtraWhitespace ctermbg=DarkGray

let g:line_number_mode = "number"
set nu
function! ToggleLineNumberStyle()
  if g:line_number_mode == "hybrid"
    echo "Set Line number relative"
    set nu!
    set rnu
    let g:line_number_mode = "relative"
  elseif g:line_number_mode == "relative"
    echo "Set Line number only"
    set nu
    set rnu!
    let g:line_number_mode = "number"
  elseif g:line_number_mode == "number"
    echo "Set Line number None"
    set nornu
    set nonu
    let g:line_number_mode = "none"
  else
    echo "Set Line number hybrid"
    set nu rnu
    let g:line_number_mode = "hybrid"
  endif
endfunction

let g:conceallevel = 3
set conceallevel=3
function! ToggleConcealLevel()
  if g:conceallevel == 0
    echo "Set conceallevel: 1 "
    set conceallevel=1
    let g:conceallevel = 1
  elseif g:conceallevel == 1
    echo "Set conceallevel: 2"
    set conceallevel=2
    let g:conceallevel = 2
  elseif g:conceallevel == 2
    echo "Set conceallevel: 3"
    set conceallevel=3
    let g:conceallevel = 3
  else
    echo "Set conceallevel: 0"
    set conceallevel=0
    let g:conceallevel = 0
  endif
endfunction

" nvim-cmp
lua <<EOF
  -- Set up nvim-cmp.
  local cmp = require'cmp'

  cmp.setup({
    snippet = {
      -- REQUIRED - you must specify a snippet engine
      expand = function(args)
        vim.fn["vsnip#anonymous"](args.body) -- For `vsnip` users.
        -- require('luasnip').lsp_expand(args.body) -- For `luasnip` users.
        -- require('snippy').expand_snippet(args.body) -- For `snippy` users.
        -- vim.fn["UltiSnips#Anon"](args.body) -- For `ultisnips` users.
        -- vim.snippet.expand(args.body) -- For native neovim snippets (Neovim v0.10+)

        -- For `mini.snippets` users:
        -- local insert = MiniSnippets.config.expand.insert or MiniSnippets.default_insert
        -- insert({ body = args.body }) -- Insert at cursor
        -- cmp.resubscribe({ "TextChangedI", "TextChangedP" })
        -- require("cmp.config").set_onetime({ sources = {} })
      end,
    },
    window = {
      -- completion = cmp.config.window.bordered(),
      -- documentation = cmp.config.window.bordered(),
    },
    mapping = cmp.mapping.preset.insert({
      ['<C-b>'] = cmp.mapping.scroll_docs(-4),
      ['<C-f>'] = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.abort(),
      ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
    }),
    sources = cmp.config.sources({
      { name = 'nvim_lsp' },
      { name = 'vsnip' }, -- For vsnip users.
      -- { name = 'luasnip' }, -- For luasnip users.
      -- { name = 'ultisnips' }, -- For ultisnips users.
      -- { name = 'snippy' }, -- For snippy users.
    }, {
      { name = 'buffer' },
    })
  })

  -- To use git you need to install the plugin petertriho/cmp-git and uncomment lines below
  -- Set configuration for specific filetype.
  --[[ cmp.setup.filetype('gitcommit', {
    sources = cmp.config.sources({
      { name = 'git' },
    }, {
      { name = 'buffer' },
    })
 })
 require("cmp_git").setup() ]]--

  -- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
  cmp.setup.cmdline({ '/', '?' }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
      { name = 'buffer' }
    }
  })

  -- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
  cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
      { name = 'path' }
    }, {
      { name = 'cmdline' }
    }),
    matching = { disallow_symbol_nonprefix_matching = false }
  })

  -- Set up lspconfig.
  local capabilities = require('cmp_nvim_lsp').default_capabilities()
  -- Replace <YOUR_LSP_SERVER> with each lsp server you've enabled.
  vim.lsp.config('<YOUR_LSP_SERVER>', {
    capabilities = capabilities
  })
  vim.lsp.enable('<YOUR_LSP_SERVER>')
EOF

map <F12> <Esc>:call ToggleLineNumberStyle()<CR>
map <F11> <Esc>:call ToggleConcealLevel()<CR>
set ts=4 sts=4 sw=4 expandtab
autocmd Filetype text setlocal ts=2 sts=2 sw=2 expandtab
autocmd Filetype html setlocal ts=2 sts=2 sw=2 expandtab
autocmd Filetype css setlocal ts=2 sts=2 sw=2 expandtab
autocmd Filetype scss setlocal ts=2 sts=2 sw=2 expandtab
autocmd Filetype sass setlocal ts=2 sts=2 sw=2 expandtab
autocmd Filetype rasi setlocal syntax=css
autocmd Filetype js setlocal ts=2 sts=2 sw=2 expandtab

autocmd Filetype json setlocal ts=2 sts=2 sw=2 expandtab
autocmd Filetype yaml setlocal ts=2 sts=2 sw=2 expandtab
autocmd Filetype toml setlocal ts=4 sts=4 sw=4 expandtab

autocmd Filetype vue setlocal ts=2 sts=2 sw=2 expandtab
autocmd Filetype javascript setlocal ts=4 sts=4 sw=4 expandtab
autocmd Filetype typescript setlocal ts=4 sts=4 sw=4 expandtab

autocmd Filetype python setlocal ts=4 sts=4 sw=4 expandtab

autocmd Filetype c setlocal ts=4 sts=4 sw=4 expandtab
autocmd Filetype cpp setlocal ts=4 sts=4 sw=4 expandtab
autocmd Filetype rust setlocal ts=4 sts=4 sw=4 expandtab
autocmd Filetype ron setlocal ts=2 sts=2 sw=2 expandtab syntax=rust
autocmd Filetype move setlocal ts=4 sts=4 sw=4 expandtab

autocmd Filetype markdown setlocal ts=2 sts=2 sw=2 expandtab
autocmd Filetype asciidoc setlocal ts=4 sts=4 sw=4 expandtab

autocmd Filetype sh setlocal ts=4 sts=4 sw=4 expandtab
autocmd Filetype bash setlocal ts=4 sts=4 sw=4 expandtab
autocmd Filetype zsh setlocal ts=4 sts=4 sw=4 expandtab
autocmd Filetype just setlocal ts=2 sts=2 sw=2 expandtab syntax=make
autocmd Filetype tftpl setlocal ts=4 sts=4 sw=4 expandtab syntax=yml
autocmd Filetype org setlocal ts=2 sts=2 sw=2 expandtab

autocmd Filetype vim setlocal ts=2 sts=2 sw=2 expandtab


execute "set colorcolumn=" . join(range(80,99), ',') . ',' . join(range(101,119), ',')
hi ColorColumn ctermbg=236


"""""""""""""""""""
"" Plug Settings ""
"""""""""""""""""""

"NERDTree"
map <F5> <ESC>:NERDTreeToggle<CR>
let g:NERDTreeHighlightCursorline = 1
let g:NERDTreeShowHidden=1

"indentLine"
let g:indentLine_char = '┆'
let g:indentLine_color_term = 236
set list lcs=tab:\┆\
let g:indent_line_mode = "enable"
highlight default TabIndent ctermfg=60 guifg=60
match TabIndent /\t/
function! ToggleIndentLineMode()
  if g:indent_line_mode == "enable"
    set list lcs=tab:\ \
    IndentLinesToggle
    let g:indent_line_mode = "disable"
  else
    set list lcs=tab:\┆\
    IndentLinesToggle
    let g:indent_line_mode = "enable"
  endif
endfunction
map <F6> <ESC>:call ToggleIndentLineMode()<CR>

" Clap
map <C-n> <ESC>:Clap files<CR>

" ALE
" let g:ale_linters = {
" \   'python': ['pylint -j2', 'flake8'],
" \}
" let g:ale_fixers = {
" \   'javascript': ['eslint'],
" \}
" let g:ale_python_pylint_options ='--disable=C0301,F0401,C0111'
" " F0401 - Unable to import
" " C0111 - doc string check
" " C0301 - line too long

" let g:ale_python_flake8_options ='--ignore=E302,E303,E501'
" " E501  - line too long
" " E302  - two line spacing
" " E302  - too many blank lines

" " Auto remove tailing space in python
" autocmd BufWritePre *.py :%s/\s\+$//e

" let g:ale_sign_column_always = 1
" let g:ale_sign_error = '◉'
" let g:ale_sign_warning = '◉'
" highlight clear ALEErrorSign
" highlight clear ALEWarningSign
" highlight ALEErrorSign ctermfg=DarkMagenta guifg=#4B0082
" highlight ALEWarningSign ctermfg=8 ctermbg=DarkGray guifg=#444444
" highlight ALEWarning ctermbg=8 ctermbg=DarkGray
" highlight ALEError ctermbg=9 ctermfg=DarkGray
" let g:ale_echo_msg_error_str = 'E'
" let g:ale_echo_msg_warning_str = 'W'
" let g:ale_echo_msg_format = '【%severity%｜%linter%】%s'
" nmap <silent> <C-k> <Plug>(ale_previous_wrap)
" nmap <silent> <C-j> <Plug>(ale_next_wrap)
" let g:airline#extensions#ale#enabled = 1
" let g:ale_set_signs = 0

" hi Warn gui=bold cterm=bold

" GitGutter
nmap ]h <Plug>(GitGutterNextHunk)
nmap [h <Plug>(GitGutterPrevHunk)

" illuminate
hi illuminatedWord cterm=underline,bold gui=underline,bold

" Translate
let g:translate_dest_lang='zh-TW'
let g:translate_display_option='status'

" " Go Debug
" let g:ConqueTerm_Color = 2
" let g:ConqueTerm_CloseOnEnd = 1
" let g:ConqueTerm_StartMessages = 0

" " CtrlP
" let g:ctrlp_map = '<c-p>'
" let g:ctrlp_cmd = 'CtrlP'

" " Ag
" let g:ag_working_path_mode="r"

" gutentags
let g:gutentags_cache_dir = '~/.cache/gutentags'

" Call local AI
map <F7> <Esc>:'<,'>Gen<CR>

" Call Diff
map <F3> <ESC>:DiffviewOpen 

" Vista
" let g:vista_default_executive = 'TagbarToggle'
let g:vista_mode = "none"
function! ToggleVistaWindow()
  if g:vista_mode == "none"
    let g:vista_sidebar_width = 30
    let g:vista_mode = "small"
    Vista
    echo "Set Vista Window Small"
  elseif g:vista_mode == "small"
    let g:vista_sidebar_width = 60
    let g:vista_mode = "mid"
    Vista! | Vista
    echo "Set Vista Window Middle"
  elseif g:vista_mode == "mid"
    let g:vista_sidebar_width = 90
    let g:vista_mode = "large"
    Vista! | Vista
    echo "Set Vista Window Large"
  else
    let g:vista_mode = "none"
    Vista!
  endif
endfunction
map <F8> <Esc>:call ToggleVistaWindow()<CR>

" Table Mode
map <M-t> <Esc>:TableModeToggle<CR>

" Spell check
function! ToggleSpellCheck()
  set spell!
  if &spell
    echo "Spellcheck ON"
  else
    echo "Spellcheck OFF"
  endif
endfunction
map <F9> <Esc>:call ToggleSpellCheck()<CR>
map <F10> <Esc>]s
" Translate
map <F2> <ESC>:Translate<CR>

" Fold
highlight Folded ctermbg=black ctermfg=239
set foldmethod=syntax
au BufRead,BufNewFile *.py set foldmethod=indent

" FastFold
let g:markdown_folding = 1
let g:tex_fold_enabled = 1
let g:xml_syntax_folding = 1
let g:javaScript_fold = 1
let g:rust_fold = 0

" vim table
let g:table_mode_corner='|'

" Rust fmt
let g:rustfmt_autosave = 0

:lua << END
  vim.lsp.config.rust_analyzer = {
      on_attach = on_attach,
      capabilities = capabilities,
      cmd = { 'rust-analyzer' },
      filetypes = { 'rust' },
      root_markers = {"Cargo.toml", ".git"},
      single_file_support = true,
      settings = {
          ['rust-analyzer'] = {
              diagnostics = {
                  enable = true;
              }
          }
      },
      before_init = function(init_params, config)
          if config.settings and config.settings['rust-analyzer'] then
              init_params.initializationOptions = config.settings['rust-analyzer']
          end
      end,
  }
  vim.lsp.enable("rust_analyzer")
  require('rusty').setup ({
      italic_comments = true,
      colors = {
        foreground = "#c5c8c6",
        background = "#1d1f21",
        selection = "#373b41",
        line = "#282a2e",
        comment = "#969896",
        red = "#cc6666",
        orange = "#de935f",
        yellow = "#f0c674",
        green = "#b5bd68",
        aqua = "#8abeb7",
        blue = "#81a2be",
        purple = "#b294bb",
        window = "#4d5057",
      },
  })
  require("lsp-colors").setup({
    Error = "#db4b4b",
    Warning = "#e0af68",
    Information = "#0db9d7",
    Hint = "#10B981"
  })
  require'lspfuzzy'.setup {
    methods = 'all',
    jump_one = true,
    fzf_preview = {
      'right:+{2}-/2'
    },
    fzf_action = {
      ['ctrl-t'] = 'tabedit',
      ['ctrl-v'] = 'vsplit',
      ['ctrl-x'] = 'split',
    },
    fzf_modifier = ':~:.',
    fzf_trim = true,
  }
  require('gen').setup({
    model = "qwen3", -- The default model to use.
    quit_map = "q", -- set keymap to close the response window
    retry_map = "<c-r>", -- set keymap to re-send the current prompt
    accept_map = "<c-cr>", -- set keymap to replace the previous selection with the last result
    host = "127.0.0.1", -- The host running the Ollama service.
    port = "11434", -- The port on which the Ollama service is listening.
    display_mode = "vertical-split", -- The display mode. Can be "float" or "split" or "horizontal-split" or "vertical-split".
    show_prompt = "full", -- Shows the prompt submitted to Ollama. Can be true (3 lines) or "full".
    show_model = true, -- Displays which model you are using at the beginning of your chat session.
    no_auto_close = true, -- Never closes the window automatically.
    file = false, -- Write the payload to a temporary file to keep the command short.
    hidden = false, -- Hide the generation window (if true, will implicitly set `prompt.replace = true`), requires Neovim >= 0.10
    -- init = function(options) pcall(io.popen, "ollama serve > /dev/null 2>&1 &") end,
    -- Function to initialize Ollama
    command = function(options)
        local body = {model = options.model, stream = true}
        return "curl --silent --no-buffer -X POST http://" .. options.host .. ":" .. options.port .. "/api/chat -d $body"
    end,
    -- The command for the Ollama service. You can use placeholders $prompt, $model and $body (shellescaped).
    -- This can also be a command string.
    -- The executed command must return a JSON object with { response, context }
    -- (context property is optional).
    -- list_models = '<omitted lua function>', -- Retrieves a list of model names
    result_filetype = "markdown", -- Configure filetype of the result buffer
    debug = false -- Prints errors and the command which is run.
  })
  require('gen').prompts['Revise Commit Message'] = {
    prompt = "Revise the commit message as following(you can use `git diff --staged` to know the code changes):\n\n```$text```",
    replace = true,
  }
END

autocmd Filetype python setlocal omnifunc=v:lua.vim.lsp.omnifunc
autocmd Filetype rust setlocal omnifunc=v:lua.vim.lsp.omnifunc
sign define LspDiagnosticsErrorSign text=!
sign define LspDiagnosticsWarningSign text=?
sign define LspDiagnosticsInformationSign text=i
sign define LspDiagnosticsHintSign text=.

let g:completion_enable_auto_popup = 1

" Use <Tab> and <S-Tab> to navigate through popup menu
inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"

" Set completeopt to have a better completion experience
set completeopt=menuone,noinsert,noselect

" Avoid showing message extra message when using completion
set shortmess+=c

nnoremap <silent> <c-]>      <cmd>:vsplit<CR>:lua vim.lsp.buf.definition()<CR>
nnoremap <silent> K          <cmd>lua vim.lsp.buf.hover()<CR>
nnoremap <silent> gi         <cmd>lua vim.lsp.buf.implementation()<CR>
nnoremap <silent><leader> gi <cmd>lua vim.lsp.buf.type_definition()<CR>
nnoremap <silent> <c-k>      <cmd>lua vim.lsp.buf.signature_help()<CR>
nnoremap <silent> gr         <cmd>lua vim.lsp.buf.references()<CR>
nnoremap <silent> g0         <cmd>lua vim.lsp.buf.document_symbol()<CR>
nnoremap <silent> gw         <cmd>lua vim.lsp.buf.workspace_symbol()<CR>
nnoremap <silent> gd         <cmd>lua vim.lsp.buf.declaration()<CR>
nnoremap <silent><Leader> rn <cmd>lua vim.lsp.buf.rename()<CR>
nnoremap <silent><leader> gs <cmd>lua vim.lsp.buf.document_symbol()<CR>
nnoremap <silent><leader> ga <cmd>lua vim.lsp.buf.code_action()<CR>
nnoremap <silent> <c-'>      <cmd>lua vim.lsp.diagnostic.goto_prev()<CR>
nnoremap <silent> <c-;>      <cmd>lua vim.lsp.diagnostic.goto_next()<CR>

" command! -nargs=* <leader>rn :call lua <q-args>)

" vim-translate-byte
nmap tt :<C-u>TranslateByteArray<CR>


" Fmt notify checker
if !exists("g:rustfmt_autosave")
  echo "[WARN] Rust fmt autosave disabled"
endif

" easymotion
nmap s <Plug>(easymotion-s2)

" local vimrc
let g:localvimrc_enable = 1
let g:localvimrc_sandbox = 0
let g:localvimrc_debug = 1

command! CargoPlay !cargo play %
