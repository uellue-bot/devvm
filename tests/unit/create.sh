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

run_tests
