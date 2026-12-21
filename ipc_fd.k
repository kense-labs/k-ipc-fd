namespace ipc_fd;

import std;
import .internal.ipc_fd_core;

struct FdTransfer {
    ok:          bool = false,
    rc:          i64  = 0,
    transferred: i64  = 0,
    first_fd:    i64  = -1,
}

inline fn fd_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "peer socket disconnected"; }
    return "invalid descriptor or ancillary fd batch limit exceeded";
}

inline fn transfer_handle(peer_up: bool, fd: i64, count: i64, max_fds: i64) -> FdTransfer {
    if !peer_up {
        return FdTransfer { ok: false, rc: 1, .. };
    }
    if !ipc_fd_core::fd_open(fd) || max_fds <= 0 {
        return FdTransfer { ok: false, rc: 2, .. };
    }
    if count <= 0 || count > max_fds {
        return FdTransfer { ok: false, rc: 2, .. };
    }
    return FdTransfer { ok: true, rc: 0, transferred: count, first_fd: fd };
}
