# Respect the TERM of whoever connected.
set -q TERM; or set -gx TERM xterm-256color
set -q COLORTERM; or set -gx COLORTERM truecolor
set -gx CLICOLOR 1
set -gx CLICOLOR_FORCE 1
set -gx FORCE_COLOR true
set -gx GIT_COLOR_UI true
set -gx GIT_PAGER "less"
set -gx PAGER "less"
set -gx LESS "-R"
set -gx LESSCHARSET "utf-8"
if test -f /usr/bin/src-hilite-lesspipe.sh
    set -gx LESSOPEN "| /usr/bin/src-hilite-lesspipe.sh %s"
end
set -gx LESS_TERMCAP_md (tput bold; tput setaf 4)
set -gx LESS_TERMCAP_me (tput sgr0)
set -gx LSCOLORS (echo $LSCOLORS | string replace -r '^$' 'Gxfxcxdxbxegedabagacad')
set LS_C "rs=0:di=01;38;2;3;128;252:ln=01;36:mh=00:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:mi=00:su=37;41:sg=30;43:ca=00:tw=30;42:ow=34;42:st=37;44:*.exe=00;33:ex=01;32:*.7z=01;31:*.ace=01;31:*.alz=01;31:*.apk=01;31:*.xapk=01;31:*.apk+=01;31:*.arc=01;31:*.arj=01;31:*.bz=01;31:*.bz2=01;31:*.cab=01;31:*.cpio=01;31:*.crate=01;31:*.deb=01;31:*.drpm=01;31:*.dwm=01;31:*.dz=01;31:*.ear=01;31:*.egg=01;31:*.esd=01;31:*.gz=01;31:*.jar=01;31:*.lha=01;31:*.lrz=01;31:*.lz=01;31:*.lz4=01;31:*.lzh=01;31:*.lzma=01;31:*.lzo=01;31:*.pyz=01;31:*.rar=01;31:*.rpm=01;31:*.rz=01;31:*.sar=01;31:*.swm=01;31:*.t7z=01;31:*.tar=01;31:*.taz=01;31:*.tbz=01;31:*.tbz2=01;31:*.tgz=01;31:*.tlz=01;31:*.txz=01;31:*.tz=01;31:*.tzo=01;31:*.tzst=01;31:*.udeb=01;31:*.war=01;31:*.whl=01;31:*.wim=01;31:*.xz=01;31:*.z=01;31:*.zip=01;31:*.zoo=01;31:*.zst=01;31:*.avif=01;35:*.pdf=01;35:*.jpg=01;35:*.jpeg=01;35:*.mjpg=01;35:*.mjpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.svg=01;35:*.svgz=01;35:*.mng=01;35:*.pcx=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.m2v=01;35:*.mkv=01;35:*.webm=01;35:*.webp=01;35:*.ogm=01;35:*.mp4=01;35:*.m4v=01;35:*.mp4v=01;35:*.vob=01;35:*.qt=01;35:*.nuv=01;35:*.wmv=01;35:*.asf=01;35:*.rm=01;35:*.rmvb=01;35:*.flc=01;35:*.avi=01;35:*.fli=01;35:*.flv=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.yuv=01;35:*.cgm=01;35:*.emf=01;35:*.ogv=01;35:*.ogx=01;35:*.aac=01;38;2;3;252;219:*.au=01;38;2;3;252;219:*.flac=01;38;2;3;252;219:*.m4a=01;38;2;3;252;219:*.mid=01;38;2;3;252;219:*.midi=01;38;2;3;252;219:*.mka=01;38;2;3;252;219:*.mp3=01;38;2;3;252;219:*.mpc=01;38;2;3;252;219:*.ogg=01;38;2;3;252;219:*.ra=01;38;2;3;252;219:*.wav=01;38;2;3;252;219:*.oga=01;38;2;3;252;219:*.opus=01;38;2;3;252;219:*.spx=01;38;2;3;252;219:*.xspf=01;38;2;3;252;219:*~=00;90:*#=00;90:*.bak=00;90:*.crdownload=00;90:*.dpkg-dist=00;90:*.dpkg-new=00;90:*.dpkg-old=00;90:*.dpkg-tmp=00;90:*.old=00;90:*.orig=00;90:*.part=00;90:*.rej=00;90:*.rpmnew=00;90:*.rpmorig=00;90:*.rpmsave=00;90:*.swp=00;90:*.tmp=00;90:*.ucf-dist=00;90:*.ucf-new=00;90:*.ucf-old=00;90:*.md=00;38;2;255;255;255:*.gd=00;38;2;255;255;255:*.sh=00;38;2;255;255;255:*.py=00;38;2;255;255;255:*.ini=00;38;2;255;255;255:*.conf=00;38;2;255;255;255:*.toml=00;38;2;255;255;255:*.xml=00;38;2;255;255;255:*.html=00;38;2;255;255;255:*.c=00;38;2;255;255;255:*.cpp=00;38;2;255;255;255:*.txt=00;38;2;255;255;255:*.doc=00;38;2;255;255;255:*.docx=00;38;2;255;255;255:*.odt=00;38;2;255;255;255:*.vtt=00;38;2;255;255;255:*.srt=00;38;2;255;255;255:"
set -gx LS_COLORS (echo $LS_COLORS | string replace -r '^$' $LS_C)
set GREP_C "mt=01;32:fn=01;34:ln=01;36:se=01;31:cx=00;36:sl=01;35:ms=01;31:mc=01;32:rv=01;37;41:ne=00"
set -gx GREP_COLORS (echo $GREP_COLORS | string replace -r '^$' $GREP_C)
set -e LS_C
set -e GREP_C
