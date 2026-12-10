# UTF-8, `locale` 查看 LC_* 设置.
# VVI: MacOS 中最好不要设置 LC_ALL. It breaks on some version of MacOS.
# 设置了 LC_ALL 后, 其他 LC_* 强制等于 LC_ALL, 单独设置其他 LC_* 无效.
unset LC_ALL  # 清除 LC_ALL 设置
export LANG=en_US.UTF-8 # 设置了 LANG, 但是没有设置 LC_ALL 的情况下, 其他 LC_* 默认等于 LANG, 但可以单独设置其他 LC_*.

# VVI: 很多工具的 config 文件保存地址, eg: Ghostty, Neovim, Lazygit, Yazi ...
export XDG_CONFIG_HOME="$HOME/.config"
[[ -d "$XDG_CONFIG_HOME" ]] || mkdir -p "$XDG_CONFIG_HOME"

# NOTE: 手动安装 https://github.com/neovim/neovim/releases/
# Run: `$ xattr -c ./nvim-macos-arm64.tar.gz` (to avoid "unknown developer" warning)
# Extract: `$ tar xzvf nvim-macos-arm64.tar.gz`
# export PATH=$HOME/nvim-macos-arm64/bin:$PATH
export EDITOR=nvim  # EDITOR editor should be able to work without use of "advanced" terminal functionality.
export VISUAL=$EDITOR  # VISUAL editor could be a full screen editor as vi or emacs.

# ulimit -n 设计的初衷, 是防止多用户服务器上的某个恶意用户或写死循环的 Bug 程序,
# 通过疯狂打开文件把整台机器的全局句柄池 (fs.file-max) 耗尽.
# Hard limit default is unlimited
# Soft limit default is 256 (Linux limit is 65536), too low for neovim 0.13+
ulimit -Sn 65536

# 加载顺序重要
source "$XDG_CONFIG_HOME/zsh_config/env.zsh"
source "$XDG_CONFIG_HOME/zsh_config/options.zsh"
source "$XDG_CONFIG_HOME/zsh_config/funcs.zsh"
source "$XDG_CONFIG_HOME/zsh_config/aliases.zsh"  # 在 funcs 后加载, 可以覆盖 funcs
source "$XDG_CONFIG_HOME/zsh_config/keybindings.zsh"
source "$XDG_CONFIG_HOME/zsh_config/plugins.zsh"  # compinit 放在最后执行

# 加载临时 config 文件, 主要用于 local use
[ -f "$XDG_CONFIG_HOME/zsh_config/tmp_config.zsh" ] && source "$XDG_CONFIG_HOME/zsh_config/tmp_config.zsh"

# NOTE: 安全清洗开头 {:}, 结尾 {:}, 以及中间连续的多个冒号 {::}
# zsh 专用函数 typeset -U 表示 unique 可以去重
typeset -U path PATH
path=($path)



