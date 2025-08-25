#
# ~/.bashrc
#

# Prefer the user-level Bun install over npm's broken global bun stub.
[[ -d "$HOME/.bun/bin" ]] && PATH="$HOME/.bun/bin:$PATH"
[[ -d "$HOME/.local/bin" ]] && PATH="$HOME/.local/bin:$PATH"

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'

# btop/clock aliases
alias bt='btop-launcher run'
alias bt-theme='btop-launcher theme'
alias bt-themes='btop-launcher themes'
alias bt-edit='btop-launcher edit'
alias bt-reload='btop-launcher reload'
alias bt-status='btop-launcher status'
alias clk='clock'
alias clk-min='clock minimal'
alias clk-date='clock date'
alias clk-fancy='clock fancy'
alias clk-saver='clock screensaver'

alias burp='/usr/lib/jvm/java-21-openjdk/bin/java --add-opens=java.desktop/javax.swing=ALL-UNNAMED --add-opens=java.base/java.lang=ALL-UNNAMED --add-opens=java.base/jdk.internal.org.objectweb.asm=ALL-UNNAMED --add-opens=java.base/jdk.internal.org.objectweb.asm.tree=ALL-UNNAMED --add-opens=java.base/jdk.internal.org.objectweb.asm.Opcodes=ALL-UNNAMED -javaagent:/home/raven/BurpLoaderKeygen.jar -noverify -jar /home/raven/burpsuite_pro_v2026.3.3.jar'

PS1='[\u@\h \W]\$ '
export LD_LIBRARY_PATH=/home/raven/.local/lib:$LD_LIBRARY_PATH
export LD_LIBRARY_PATH=/home/raven/.local/lib:$LD_LIBRARY_PATH

# RAVMP_ANDROID_TOOLCHAIN
export JAVA_HOME="$HOME/.local/jdks/temurin-21"
export ANDROID_HOME="$HOME/Android/Sdk"
export PATH="$JAVA_HOME/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"

# Supabase CLI
export PATH="/home/raven/.supabase/bin:$PATH"

# mise: activate project tool versions
eval "$(mise activate bash)"
