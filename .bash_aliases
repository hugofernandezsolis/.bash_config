# !/bin/bash

alias update='sudo apt-get update -y && sudo apt-get dist-upgrade --fix-broken --autoremove -y && sudo apt-get autopurge -y'
alias install='sudo apt-get install --fix-broken --autoremove'
alias remove='sudo apt-get purge --autoremove'