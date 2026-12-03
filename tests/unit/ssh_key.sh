#!/bin/bash
# Which private key ssh offers: the one beside DEVVM_SSH_PUBKEY_FILE, also when it is not
# in ~/.ssh and no agent holds it. ssh is replaced by a stub that prints its arguments.
# shellcheck disable=SC1090,SC2034,SC2317  # SC2317: stubs, called indirectly
# shellcheck source=tests/lib.sh
. "$(dirname "$0")/../lib.sh"

stub_ssh() {
    require_ip() { echo 192.0.2.1; }
    ssh() { printf '%s\n' "$*"; }
    mkdir -p "$DEVVM_POOL_DIR"
    : > "$KNOWN_HOSTS"
}

test_ssh_is_given_the_private_key_beside_the_public_one() {
    . "$DEVVM"
    stub_ssh
    assert_contains "$(vm_ssh true)" "-i $TMP/key "
    assert_contains "$SSH_OPTS" "-i $TMP/key"   # vm_git passes them to git's ssh
}

test_ssh_without_a_private_key_beside_the_public_one_names_the_cause() {
    rm "$TMP/key"
    . "$DEVVM"
    stub_ssh
    assert_not_contains "$(vm_ssh true)" " -i "
    vm_ssh() { echo "devvm@192.0.2.1: Permission denied (publickey)." >&2; return 255; }
    sleep() { :; }
    out=$(probe_ssh 1 2>&1)
    assert_contains "$out" "$TMP/key"
    assert_contains "$out" "/.ssh"
    assert_contains "$out" "ssh-agent"
}

run_tests
