tree -L 3 -I 'node_modules|.git'
ctags -x --c-kinds=fp .
ctags -x --c-kinds=c .
