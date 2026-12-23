# shellcheck shell=bash
# image_extension.sh — is_image_file <path>: true if the extension is a
# known image format (case-insensitive, requires a real dot).
# all_image kept as the historical name.
is_image_file() {
    local name="${1##*/}"
    [[ "$name" == *.* ]] || return 1
    local ext="${name##*.}"
    ext="$(printf '%s' "$ext" | tr '[:upper:]' '[:lower:]')"
    case "$ext" in
        jpg|jpeg|png|tif|tiff|bmp|gif|webp|svg|svgz|ico|cur|ani|heic|heif|\
        raw|arw|cr2|cr3|nef|orf|sr2|psd|psb|ai|eps|dng|raf|rw2|pef|srw|\
        x3f|jfif|tga|pcx|pbm|pgm|ppm|pam|hdr|exr|icns|jxl|jp2|jpx|avif|\
        apng|bpg|dib|flif|jxr|wdp|hdp|mng|jng|wbmp|xbm|xpm|xwd|qoi)
            return 0 ;;
        *)
            return 1 ;;
    esac
}
all_image() { is_image_file "$@"; }
