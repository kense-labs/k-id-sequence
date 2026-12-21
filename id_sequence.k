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

inline fn next_one(seq: Sequence&, id_out: i64&) -> i64 {
    id_out = 0;
    if seq.next_id < 1 || seq.max_id < 1 { return 1; }
    if seq.next_id > seq.max_id { return 2; }
    id_out = seq.next_id;
    seq.next_id += 1;
    seq.allocated += 1;
    return 0;
}

inline fn available_ids(seq: Sequence) -> i64 {
    return id_sequence_core::remaining_ids(seq.next_id, seq.max_id);
}

inline fn is_exhausted(seq: Sequence) -> bool {
    return seq.next_id > seq.max_id;
}

inline fn peek_next(seq: Sequence) -> i64 {
    if seq.next_id < 1 || seq.next_id > seq.max_id { return 0; }
    return seq.next_id;
}

inline fn reset_sequence(seq: Sequence&, start_id: i64, max_id: i64) -> i64 {
    if start_id < 1 || max_id < start_id { return 1; }
    seq = Sequence { next_id: start_id, max_id: max_id, allocated: 0 };
    return 0;
}

inline fn range_contains(r: IdRange, id: i64) -> bool {
    return r.count > 0 && id >= r.start && id <= r.end_incl;
}
