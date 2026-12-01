function open-repository --description "Open a repository remote in the default browser"
    if test (count $argv) -ne 0
        echo "usage: open-repository" >&2
        return 2
    end

    # Standalone jj workspaces keep their Git repository outside the work tree.
    set -l git_args
    if command -q jj
        set -l git_dir (jj --ignore-working-copy git root 2>/dev/null)
        if test -n "$git_dir"
            set git_args --git-dir="$git_dir"
        end
    end

    if not git $git_args rev-parse --git-dir >/dev/null 2>&1
        echo "open-repository: the current directory is not inside a Git or jj repository" >&2
        return 1
    end

    set -l remote origin
    set -l url (git $git_args remote get-url $remote 2>/dev/null)

    if test -z "$url"
        set -l remotes (git $git_args remote)
        set remote $remotes[1]

        if test -n "$remote"
            set url (git $git_args remote get-url $remote 2>/dev/null)
        end
    end

    if test -z "$url"
        echo "open-repository: this repository has no remotes" >&2
        return 1
    end

    # Browser URLs need HTTPS even when the Git remote uses SSH.
    set url (string replace -r '^git@([^:]+):' 'https://$1/' -- $url)
    set url (string replace -r '^ssh://git@([^/]+)/?' 'https://$1/' -- $url)
    set url (string replace -r '^git://' 'https://' -- $url)
    set url (string replace -r '\.git/?$' "" -- $url)

    xdg-open "$url" >/dev/null 2>&1 &
end
