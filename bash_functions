# bash_functions 

# Get this directory
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
## Make sure to be in interactive shell and not login
if [[ $- == *i* ]]
then
    ## Add colors in the terminal
    if [ -f ${SCRIPT_DIR}/prompt_colors.sh ]; then
        source ${SCRIPT_DIR}/prompt_colors.sh
    fi
    
    function update_custom_prompt() {
        ## Add a git prompt
        if [ -f ${SCRIPT_DIR}/detect_git.py ]; then
            PS1_GIT="$(python3 ${SCRIPT_DIR}/detect_git.py 2>&1)"
        else
            PS1_GIT=""
        fi
        ## Add a python venv prompt
        if [ -f ${SCRIPT_DIR}/detect_venv.py ]; then
            PS1_PY_VENV=$(python3 ${SCRIPT_DIR}/detect_venv.py 2>&1)
        else
            PS1_PY_VENV=""
        fi
        if [ -f ${SCRIPT_DIR}/prompt_colors.sh ]; then
            bash_prompt $PS1_GIT $PS1_PY_VENV
            bash_prompt_command
        fi
    }
    PROMPT_COMMAND=update_custom_prompt
fi

