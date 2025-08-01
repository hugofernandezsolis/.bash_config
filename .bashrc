#!/bin/bash

if [ -d ~/.bash_conf ]; then
    if [ -f ~/.bash_conf/.bash_aliases ]; then
        . ~/.bash_conf/.bash_aliases
    fi

    if [ -f ~/.bash_conf/.bash_functions ]; then
        . ~/.bash_conf/.bash_functions
    fi
fi

PS1='\e[01;36m\u\e[0;36m:\e[01;32m\w\e[00;33m$(parse_git_branch)\e[01;34m$\e[0m '
