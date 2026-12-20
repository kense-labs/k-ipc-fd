import std;
import ipc_fd from "..";

fn main() {
    let r = ipc_fd::transfer_handle(true, 4, 2, 4);
    assert(r.ok && r.transferred == 2 && r.first_fd == 4);

    let down = ipc_fd::transfer_handle(false, 4, 1, 4);
    assert(!down.ok && down.rc == 1);
    assert(ipc_fd::fd_diagnostic(down.rc) == "peer socket disconnected");

    assert(!ipc_fd::transfer_handle(true, 4, 5, 4).ok);
    assert(ipc_fd::fd_diagnostic(99) == "invalid descriptor or ancillary fd batch limit exceeded");
    let e_fd = ipc_fd::transfer_handle(true, -1, 1, 4);
    assert(!e_fd.ok && e_fd.rc == 2);
    print("E2E OK");
}
