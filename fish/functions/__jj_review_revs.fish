function __jj_review_revs --description "List bookmarked mutable jj changes for jjprd/jjmrd completion"
    # name() is quoted when the bookmark needs revset quoting, which is what a
    # REVSET argument wants. --ignore-working-copy keeps completion from
    # snapshotting the working copy.
    jj log --no-graph --ignore-working-copy --revision 'mutable() & bookmarks()' \
        --template 'local_bookmarks.map(|b| b.name() ++ "\t" ++ description.first_line()).join("\n") ++ "\n"' 2>/dev/null
end
