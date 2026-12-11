function jjprd -a rev --description "Set the GitHub PR title and body from a jj change's description"
    set -l info (__jj_review_info $rev | string split0)
    test $pipestatus[1] -eq 0; or return 1

    # A title-only description leaves the existing PR body untouched.
    set -l body_args
    test -n "$info[3]"; and set body_args --body $info[3]

    gh pr edit $info[1] --title $info[2] $body_args
end
