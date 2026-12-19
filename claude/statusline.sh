#!/bin/bash
#
# Claude Code status line: model, effort, context and rate limits left,
# workspace directory and, inside a jj repo, the current change title.
# Reads the session JSON from STDIN and prints a single line to STDOUT.

#######################################
# Print the first line of the jj change description in a directory.
# Arguments:
#   Directory to look up, a path.
# Outputs:
#   Change title to STDOUT; nothing outside a jj repo.
#######################################
jj_change_title() {
  # --ignore-working-copy: no snapshot or lock on every status refresh.
  cd "$1" 2> /dev/null \
    && jj log --ignore-working-copy --no-graph -r @ \
      -T 'description.first_line()' 2> /dev/null
}

main() {
  local input
  input="$(cat)"

  local dir
  dir="$(jq -r '.workspace.current_dir' <<< "${input}")"

  local title
  title="$(jj_change_title "${dir}")"

  jq -r --arg title "${title}" '
    [
      .model.display_name + (.effort.level // ""
        | if . != "" then " (\(.))" else . end),
      (.context_window.remaining_percentage // empty
        | "ctx \(.)% left"),
      (.rate_limits.five_hour.used_percentage // empty
        | "5h \(100 - . | floor)% left"),
      (.rate_limits.seven_day.used_percentage // empty
        | "7d \(100 - . | floor)% left"),
      (.workspace.current_dir | split("/") | last),
      ($title | select(. != ""))
    ] | join(" | ")
  ' <<< "${input}"
}

main "$@"
