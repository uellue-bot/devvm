#!/bin/bash
# The SSH options devvm sets itself: no agent, no X11, no local command, whatever the
# user's SSH configuration says, and `devvm ssh` refuses arguments that switch them on
# (uellue-bot/devvm#4). The real `ssh -G` is used (it prints the resolved configuration
# and connects nowhere); the connection itself is a stub.
# shellcheck disable=SC1090,SC2034,SC2317  # SC2317: stubs, called indirectly
# shellcheck source=tests/lib.sh
. "$(dirname "$0")/../lib.sh"

# ssh reads ~/.ssh/config of the user database's home, not $HOME: tests give a file
# with -F, which also stands for the user's configuration
forwarding_config() {
    cat > "$TMP/ssh_config" <<EOF
Host *
    ForwardAgent yes
    ForwardX11 yes
    PermitLocalCommand yes
    LocalCommand touch $TMP/local-command-ran
EOF
}

# The connection is a stub that records its arguments; the probe of ssh -G is real
stub_connection() {
    require_vm() { :; }
    require_ip() { echo 192.0.2.1; }
    vm_ssh() { printf '[%s]' "$@" > "$TMP/connected"; echo connected; }
}

set_site() {   # LINE: appended to site.env before devvm is read
    echo "$1" >> "$HOME/.config/devvm/site.env"
}

test_the_three_options_hold_against_the_users_configuration() {
    . "$DEVVM"
    forwarding_config
    # shellcheck disable=SC2086
    out=$(ssh -F "$TMP/ssh_config" $SSH_OPTS -G x)
    assert_contains "$out" "forwardagent no"
    assert_contains "$out" "forwardx11 no"
    assert_contains "$out" "permitlocalcommand no"
}

test_the_three_options_come_first_among_the_options() {
    . "$DEVVM"
    assert_eq "${SSH_OPTS%% -o UserKnownHostsFile*}" "-o ForwardAgent=no -o ForwardX11=no -o PermitLocalCommand=no"
}

test_git_gets_the_same_options() {
    . "$DEVVM"
    mkdir "$TMP/bin"
    # shellcheck disable=SC2016  # the stub's own variable
    printf '#!/bin/sh\necho "$GIT_SSH_COMMAND"\n' > "$TMP/bin/git"
    chmod +x "$TMP/bin/git"
    require_repo() { :; }
    write_known_hosts() { :; }
    PATH=$TMP/bin:$PATH
    out=$(vm_git fetch)
    assert_eq "${out#ssh }" "$SSH_OPTS"
    assert_contains "$out" "ssh -o ForwardAgent=no -o ForwardX11=no -o PermitLocalCommand=no "
}

test_x11_is_refused() {
    . "$DEVVM"
    stub_connection
    local flag
    for flag in -X -Y -tX; do
        assert_fails cmd_ssh "$flag" true
        assert_contains "$(cat "$TMP/out")" "X11 forwarding is refused"
        [ ! -e "$TMP/connected" ] || fail "connected with $flag"
    done
}

test_a_local_command_of_the_configuration_is_switched_off() {
    . "$DEVVM"
    stub_connection
    forwarding_config
    # no flag of ssh switches PermitLocalCommand on, so the check of cmd_ssh only
    # sees it off, also against -o
    assert_eq "$(cmd_ssh -F "$TMP/ssh_config" -o PermitLocalCommand=yes true)" connected
}

test_the_users_configuration_does_not_forward_through_devvm_ssh() {
    . "$DEVVM"
    stub_connection
    forwarding_config
    assert_eq "$(cmd_ssh -F "$TMP/ssh_config" -o ForwardAgent=yes true)" connected
    assert_eq "$(cmd_ssh -F "$TMP/ssh_config" -L 8080:localhost:8080)" connected
    assert_contains "$(cat "$TMP/connected")" "[-L][8080:localhost:8080]"
}

test_dash_a_is_refused_by_default_and_the_message_says_how_to_allow_it() {
    . "$DEVVM"
    stub_connection
    local args
    for args in "-A true" "-tA true" "-F /dev/null -A"; do
        # shellcheck disable=SC2086
        assert_fails cmd_ssh $args
        out=$(cat "$TMP/out")
        assert_contains "$out" "ssh -A is refused"
        assert_contains "$out" "DEVVM_SSH_FORWARD_AGENT=1"
        assert_contains "$out" "$SITE_ENV"
        assert_contains "$out" "every process in the VM can use your keys"
        [ ! -e "$TMP/connected" ] || fail "connected with $args"
    done
}

test_dash_a_is_allowed_by_site_env_and_warns() {
    set_site DEVVM_SSH_FORWARD_AGENT=1
    . "$DEVVM"
    stub_connection
    out=$(cmd_ssh -A true 2>&1)
    assert_contains "$out" "every process in the VM can use your keys"
    assert_contains "$out" connected
    assert_eq "$(grep -c warning <<< "$out")" 1 "one line of warning"
    out=$(cmd_ssh -tA true 2>&1)
    assert_contains "$out" connected
}

test_site_env_allowing_dash_a_does_not_forward_without_it() {
    set_site DEVVM_SSH_FORWARD_AGENT=1
    . "$DEVVM"
    stub_connection
    forwarding_config
    out=$(cmd_ssh -F "$TMP/ssh_config" true 2>&1)
    assert_eq "$out" connected
    assert_not_contains "$out" warning
}

test_x11_stays_refused_where_dash_a_is_allowed() {
    set_site DEVVM_SSH_FORWARD_AGENT=1
    . "$DEVVM"
    stub_connection
    assert_fails cmd_ssh -AX true
    assert_contains "$(cat "$TMP/out")" "X11 forwarding is refused"
    [ ! -e "$TMP/connected" ] || fail "connected"
}

test_the_environment_does_not_allow_dash_a() {
    export DEVVM_SSH_FORWARD_AGENT=1
    . "$DEVVM"
    stub_connection
    assert_fails cmd_ssh -A true
    assert_contains "$(cat "$TMP/out")" "ssh -A is refused"
}

test_a_project_does_not_allow_dash_a() {
    . "$DEVVM"
    stub_connection
    mkdir -p "$PROJECT_DIR"
    echo DEVVM_SSH_FORWARD_AGENT=1 > "$PROJECT_DIR/config.env"
    # read again with the project's file in place, as a new run of devvm does
    out=$(bash -c '. "$1"; require_vm() { :; }; require_ip() { echo 192.0.2.1; }
        vm_ssh() { echo connected; }; cmd_ssh -A true' _ "$DEVVM" 2>&1) && fail "allowed: $out"
    assert_contains "$out" "ssh -A is refused"
}

test_dash_a_into_an_agent_machine_is_refused_even_where_it_is_allowed() {
    skip "waiting for d7: the mark of an agent machine (create --agent) does not exist yet; until then vm_is_agent_machine says no"
}

test_without_a_mark_vm_is_no_agent_machine() {
    . "$DEVVM"
    declare -F vm_is_agent_machine > /dev/null || fail "vm_is_agent_machine is missing"
    ! vm_is_agent_machine "$DEVVM_VM_NAME" || fail "a VM without a mark is an agent machine"
}

test_other_options_pass_unchanged() {
    . "$DEVVM"
    stub_connection
    assert_eq "$(cmd_ssh -L 8080:localhost:8080)" connected
    assert_eq "$(cat "$TMP/connected")" "[-L][8080:localhost:8080]"
}

test_a_failing_probe_refuses() {
    . "$DEVVM"
    stub_connection
    assert_fails cmd_ssh --no-such-flag
    [ ! -e "$TMP/connected" ] || fail "connected after a probe that failed"
}

run_tests
