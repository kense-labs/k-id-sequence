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
                if !id_sequence::range_contains(r, nxt) || id_sequence::range_contains(r, nxt + cnt) { ok = false; }
            } else {
                if rc == 0 || r.count != 0 || seq.next_id != nxt || seq.allocated != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
    var seq2 = id_sequence::Sequence { next_id: 1, max_id: 2, allocated: 0 };
    var id1: i64 = 0;
    let rc1 = id_sequence::next_one(seq2, id1);
    let post1 = rc1 == 0 && id1 == 1 && id_sequence::peek_next(seq2) == 2 && !id_sequence::is_exhausted(seq2)
        && id_sequence::reset_sequence(seq2, 5, 5) == 0 && id_sequence::next_one(seq2, id1) == 0 && id1 == 5 && id_sequence::is_exhausted(seq2);
    law(k, true, rc1 == 0, post1);
}
