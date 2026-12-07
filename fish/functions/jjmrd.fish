function jjmrd -a rev --description "Set the GitLab MR title and description from a jj change's description"
    set -l info (__jj_review_info $rev | string split0)
    test $pipestatus[1] -eq 0; or return 1

    # A title-only description leaves the existing MR description untouched.
    set -l body_args
    test -n "$info[3]"; and set body_args --description $info[3]

    glab mr update $info[1] --title $info[2] $body_args
end
