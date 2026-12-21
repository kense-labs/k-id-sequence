namespace id_sequence_core;
import std;

inline fn remaining_ids(next_id: i64, max_id: i64) -> i64 {
    if next_id > max_id { return 0; }
    return max_id - next_id + 1;
}
