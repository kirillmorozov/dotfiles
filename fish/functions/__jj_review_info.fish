function __jj_review_info -a rev --description "Print a jj change's bookmark, title and body, NUL-separated"
    # Usage: set -l info (__jj_review_info [REVSET] | string split0)
    # Quote a revset that contains spaces: it is one argument.
    # Without REVSET, use the nearest bookmarked mutable change at or below @,
    # so an empty working-copy change on top of the bookmark is skipped.
    # The body may span lines, so the fields are NUL-separated: split them with
    # `string split0`. The body field may be empty; the bookmark and title
    # never are.
    # Errors name the change as the user gave it, not the default revset.
    set -l label $rev
    if test -z "$rev"
        set rev 'heads(::@ & mutable() & bookmarks())'
        set label 'the nearest bookmarked change at or below @'
    end

    # Resolve the revset to exactly one commit, so title, body and bookmark all
    # come from it.
    set -l commits (
        jj log --no-graph --revision $rev --template 'commit_id ++ "\n"'
    )
    or return 1
    if test (count $commits) -ne 1
        echo "$label resolves to "(count $commits)" commits, expected exactly one" >&2
        return 1
    end
    set -l commit $commits[1]

    # Each line is the raw name (stringify) and the revset-quoted name (name()),
    # tab-separated, so REVSET can match either spelling.
    set -l entries (
        jj log \
            --no-graph \
            --revision $commit \
            --template 'local_bookmarks.map(|b| stringify(b.name()) ++ "\t" ++ b.name()).join("\n")'
    )
    or return 1

    set -l bookmarks
    set -l named
    for entry in $entries
        set -l pair (string split --max 1 \t -- $entry)
        set -a bookmarks $pair[1]
        # REVSET that is itself one of the bookmarks picks that bookmark.
        contains -- $rev $pair; and set named $pair[1]
    end
    test -n "$named"; and set bookmarks $named

    switch (count $bookmarks)
        case 0
            echo "no local bookmark on $label" >&2
            return 1
        case 1
        case '*'
            echo "several local bookmarks on $label: "(string join ', ' -- $bookmarks)"; pass one of them" >&2
            return 1
    end

    set -l lines (jj log --no-graph --revision $commit --template description)
    or return 1
    # The title is the first non-blank line.
    while set -q lines[1]; and test -z "$(string trim -- $lines[1])"
        set -e lines[1]
    end
    if not set -q lines[1]
        echo "no description on $label" >&2
        return 1
    end
    set -l body (string join \n -- $lines[2..] | string collect --allow-empty)
    # Trim only blank lines, so indentation of the first body line survives.
    set body (string trim --chars \n -- "$body" | string collect --allow-empty)
    # A body of only whitespace counts as no body.
    test -z "$(string trim -- $body)"; and set body ''

    printf '%s\0' $bookmarks[1] "$lines[1]" "$body"
end
