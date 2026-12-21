namespace id_sequence;
import std;
import .internal.id_sequence_core;

struct IdRange {
    start:    i64 = 0,
    end_incl: i64 = 0,
    count:    i64 = 0,
}

struct Sequence {
    next_id:   i64 = 1,
    max_id:    i64 = 1000,
    allocated: i64 = 0,
}

inline fn sequence_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid batch size or sequence config"; }
    return "sequence range exhausted";
}

inline fn reserve_range(seq: Sequence&, count: i64, out: IdRange&) -> i64 {
    out = IdRange { .. };
    if count < 1 || seq.next_id < 1 || seq.max_id < 1 {
        return 1;
    }
    if seq.next_id > seq.max_id {
        return 2;
    }
    if count > seq.max_id - seq.next_id + 1 {
        return 2;
    }
    let s = seq.next_id;
    let e = s + count - 1;
    seq.next_id = e + 1;
    seq.allocated += count;
    out = IdRange { start: s, end_incl: e, count: count };
    return 0;
}

inline fn available_ids(seq: Sequence) -> i64 {
    return id_sequence_core::remaining_ids(seq.next_id, seq.max_id);
}
