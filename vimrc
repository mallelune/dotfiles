" VIM Configuration - Fabien

" -- Tags
" Défauts - Thème - Clavier - Aliases - Affichage - Recherche - Beep - Comportement

" -- Défauts
" Charge les réglages de confort de Vim (sinon ignorés dès qu'un ~/.vimrc existe)
unlet! skip_defaults_vim
source $VIMRUNTIME/defaults.vim


" -- Thème
" Plugins chargés automatiquement depuis ~/.vim/pack/*/start/ (plus besoin de pathogen)
syntax enable
set termguicolors         " Couleurs 24 bits (truecolor)
set background=dark       " Utilise la version sombre du thème
colorscheme solarized8


" -- Clavier
inoremap ,, <Esc>
" Effacer le surlignage des recherches
nnoremap ,q :nohlsearch<CR>


" -- Aliases
" command! Nt NERDTree     " À réactiver si tu installes NERDTree
command! Nt Lexplore      " Explorateur intégré en panneau latéral


" -- Affichage
set title                 " Met à jour le titre de la fenêtre ou du terminal
set number                " Affiche le numéro des lignes
set wrap                  " Affiche les lignes trop longues sur plusieurs lignes
set scrolloff=2           " Garde au moins 2 lignes autour du curseur
set laststatus=2          " Affiche la status line même sans split
set statusline=%t         " Nom du fichier (sans le chemin)
set statusline+=[%{strlen(&fenc)?&fenc:'none'}, " Encodage
set statusline+=%{&ff}]   " Format de fichier
set statusline+=%h        " Fichier d'aide
set statusline+=%m        " Modifié
set statusline+=%r        " Lecture seule
set statusline+=%y        " Type de fichier
set statusline+=%=        " Séparateur gauche/droite
set statusline+=%c,       " Colonne du curseur
set statusline+=%l/%L     " Ligne / total
set statusline+=\ %P      " Pourcentage dans le fichier


" -- Recherche
set ignorecase            " Ignore la casse lors d'une recherche
set smartcase             " Si la recherche contient une majuscule,
                          " réactive la sensibilité à la casse
set incsearch             " Surligne les résultats pendant la saisie
set hlsearch              " Garde les résultats surlignés


" -- Beep
set visualbell            " Empêche Vim de biper


" -- Comportement
" Comportement « habituel » de la touche retour arrière
set backspace=indent,eol,start
" Cache les fichiers au lieu d'obliger à enregistrer avant d'en ouvrir d'autres
set hidden
" Comportements spécifiques aux types de fichiers (syntaxe, indentation)
filetype plugin indent on

" -- ALE
let g:ale_linters = {'python': ['ruff']}
