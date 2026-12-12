# Temporarily wrap `mk` for a VHS recording.
# The next two invocations run the real executable with stdout suppressed;
# after the second invocation, the wrapper removes itself.

typeset -gi _mkdev_vhs_quiet_calls=0

mk() {
    local rc

    command mk "$@" >/dev/null
    rc=$?

    if (( ++_mkdev_vhs_quiet_calls >= 2 )); then
        unfunction mk
        unset _mkdev_vhs_quiet_calls
    fi

    return "$rc"
}
