import std;
import id_sequence from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for nxt in 7..12 {
        for cnt in 0..5 {
            var seq = id_sequence::Sequence { next_id: nxt, max_id: 10, allocated: 0 };
            let rem = if nxt > 10 { 0 } else { 10 - nxt + 1 };
            let want = cnt >= 1 && cnt <= rem;
            var r = id_sequence::IdRange { .. };
            let rc = id_sequence::reserve_range(seq, cnt, r);
            var ok = true;
            if want {
                if rc != 0 || r.start != nxt || r.end_incl != nxt + cnt - 1 || seq.next_id != nxt + cnt || seq.allocated != cnt { ok = false; }
            } else {
                if rc == 0 || r.count != 0 || seq.next_id != nxt || seq.allocated != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
}
