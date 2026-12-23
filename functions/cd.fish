# cd.fish — cd that also accepts an unquoted path containing spaces
# (cd my project folder). Single-argument behaviour is exactly the
# builtin, including `cd -` and `cd` with no arguments.
function cd --description 'cd, accepting unquoted paths with spaces'
    if test (count $argv) -le 1
        builtin cd $argv
        return $status
    end
    set -l target (string join ' ' -- $argv)
    if string match -q '~/*' -- "$target"
        set target "$HOME/"(string sub -s 3 -- "$target")
    end
    if builtin cd "$target" 2>/dev/null
        return 0
    end
    echo "cd: directory '$target' does not exist" >&2
    return 1
end
