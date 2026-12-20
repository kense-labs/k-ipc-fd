import std;
import ipc_fd from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for up in 0..2 {
        for fd in -1..2 {
            for cnt in 0..5 {
                let exp = up == 1 && fd >= 0 && cnt >= 1 && cnt <= 3;
                let r = ipc_fd::transfer_handle(up == 1, fd, cnt, 3);
                let post = if exp { r.rc == 0 && r.transferred == cnt && r.first_fd == fd } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
