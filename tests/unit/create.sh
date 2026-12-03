#!/bin/bash
# create: what it checks before it makes anything, what it leaves behind when it fails,
# and the hints it prints. libvirt, virt-install and the image tools are replaced by stubs.
# shellcheck disable=SC1090,SC2034,SC2317  # SC2317: stubs, called indirectly
# shellcheck source=tests/lib.sh
. "$(dirname "$0")/../lib.sh"

# Stubs for a create that gets as far as virt-install. NET_START_ERROR: libvirt's text
# when the network cannot be started; it is inactive, and not started, until then.
stub_create() {
    DEVVM_SHARE_WORKSPACE=0
    mkdir -p "$BASE_DIR"
    : > "$BASE_DIR/$IMAGE_FILE"
    NET_STATE=no
    virsh() {
        case "$1" in
            dominfo) return 1 ;;
            net-info) echo "Active:         $NET_STATE" ;;
            net-start)
                if [ -n "${NET_START_ERROR:-}" ]; then echo "$NET_START_ERROR" >&2; return 1; fi
                NET_STATE=yes ;;
        esac
    }
    qemu-img() { : > "$DISK"; }
    virt-install() { :; }
    require_ip() { echo 192.0.2.1; }
}

test_create_with_a_network_that_cannot_start_leaves_no_disk() {
    . "$DEVVM"
    stub_create
    NET_START_ERROR="error: Failed to start network default
error: internal error: Network is already in use by interface eth0"
    assert_fails cmd_create --no-wait
    assert_contains "$(cat "$TMP/out")" "Network is already in use by interface eth0"
    assert_contains "$(cat "$TMP/out")" "subnet"
    [ ! -e "$DISK" ] || fail "disk $DISK was made"
}

# create --no-wait as the script runs it, with errexit on (assert_fails would switch it
# off); it must fail, its output is in $TMP/out
create_fails() {
    local rc
    set +e
    (set -e; cmd_create --no-wait) > "$TMP/out" 2>&1
    rc=$?
    set -e
    [ "$rc" -ne 0 ] || fail "expected create to fail (output: $(cat "$TMP/out"))"
}

test_failed_create_leaves_no_disk_and_can_be_repeated() {
    . "$DEVVM"
    stub_create
    virt-install() { echo "ERROR    Network not found"; return 1; }
    create_fails
    assert_contains "$(cat "$TMP/out")" "Network not found"
    [ ! -e "$DISK" ] || fail "disk $DISK is left after the failed create"
    create_fails
    assert_not_contains "$(cat "$TMP/out")" "destroy"
    # A create that went through keeps its disk, also when what follows fails
    virt-install() { :; }
    require_ip() { echo "No IP address" >&2; exit 1; }
    create_fails
    [ -e "$DISK" ] || fail "disk $DISK of a VM that was made is gone"
}

# The commands a hint names address the VM the user addressed: with -n or from the
# environment they say -n NAME, as the VM of this checkout would not be the one
test_create_hint_names_the_vm_given_with_n() {
    . "$DEVVM" -n other
    stub_create
    out=$(cmd_create --no-wait 2>&1)
    assert_contains "$out" "Next: $PROG -n other wait && $PROG -n other snapshot"
}

test_hints_leave_out_n_for_the_vm_of_the_checkout() {
    . "$DEVVM"
    stub_create
    out=$(cmd_create --no-wait 2>&1)
    assert_contains "$out" "Next: $PROG wait && $PROG snapshot"
}

test_next_steps_name_the_vm_given_in_the_environment() {
    export DEVVM_VM_NAME=other
    . "$DEVVM"
    out=$(next_steps)
    assert_contains "$out" "$PROG -n other setup-dev"
    assert_contains "$out" "$PROG -n other ssh"
    assert_contains "$out" "$PROG -n other snapshot dev"
    assert_contains "$out" "$PROG -n other test"
    assert_not_contains "$out" "$PROG setup-dev"
}

test_setup_dev_hint_names_the_vm_given_with_n() {
    . "$DEVVM" -n other
    vm_run() { :; }
    out=$(cmd_setup_dev)
    assert_contains "$out" "Next: $PROG -n other ssh"
    assert_contains "$out" "$PROG -n other snapshot dev, and later $PROG -n other reset dev"
}

run_tests
