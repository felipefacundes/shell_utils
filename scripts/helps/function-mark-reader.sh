# shellcheck shell=bash
markdown_reader() {
	cat <<-EOF
	# An enhanced markdown reader combining clean formatting with optional syntax highlighting
	EOF
    clear
	~/.shell_utils/scripts/markdown-reader "$@"
}
