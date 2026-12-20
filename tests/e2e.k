import std;
import ipc_fd from "..";

fn main() {
    let r = ipc_fd::transfer_handle(true, 4, 2, 4);
    assert(r.ok && r.transferred == 2 && r.first_fd == 4);

    let down = ipc_fd::transfer_handle(false, 4, 1, 4);
    assert(!down.ok && down.rc == 1);
    assert(ipc_fd::fd_diagnostic(down.rc) == "peer socket disconnected");

    assert(!ipc_fd::transfer_handle(true, 4, 5, 4).ok);
    print("E2E OK");
}
