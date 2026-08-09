# Neovim cheat sheet #
## Editor ##
### Increasing and decreasing numbers in visual mode ###
in visual mode, g <CTRL-a> to increment and g <CTRL-x> to decrement
### PWD in the cursor ###
space pa to copy path into the buffer then p to paste
## Netrw ##
### Create a new file or directory ###
% : create new file in the selected directory
d : create a new directory
## Tabs ##
### Open a file in a new tab ###
:tabnew filename
### Navigate between tabs ###
gt / gT
### Close tab ###
:tabclose
### Open netrw in a new tab ###
:Te
### Integrated grep ###
<leader>g
then type your search
## LSP ##
### Formatting the file ###
In normal mode, space lf
### Take suggestion from autocomplete ###
TAB
### Help / docstring ###
On top of the keyword then space h
