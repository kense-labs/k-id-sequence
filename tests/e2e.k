import std;
import id_sequence from "..";

fn main() {
    var seq = id_sequence::Sequence { next_id: 1, max_id: 10, allocated: 0 };
    var r1 = id_sequence::IdRange { .. };
    var r2 = id_sequence::IdRange { .. };
    // 01: disjoint contiguous reservations exhausting exact max_id
    assert(id_sequence::reserve_range(seq, 6, r1) == 0 && r1.start == 1 && r1.end_incl == 6);
    assert(id_sequence::reserve_range(seq, 4, r2) == 0 && r2.start == 7 && r2.end_incl == 10 && id_sequence::available_ids(seq) == 0);

    // 02: exhausted sequence rejects cleanly
    var r3 = id_sequence::IdRange { .. };
    let rc_ex = id_sequence::reserve_range(seq, 1, r3);
    assert(rc_ex == 2 && r3.count == 0 && id_sequence::sequence_diagnostic(rc_ex) == "sequence range exhausted");

    // 03: zero batch rejected
    assert(id_sequence::reserve_range(seq, 0, r3) == 1);
    print("E2E OK");
}
