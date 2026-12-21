namespace ipc_fd_core;

import std;

inline fn fd_open(fd: i64) -> bool {
    return fd >= 0;
}
