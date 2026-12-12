namespace column_arrow;

import std;

struct Column { data: i32[256] = [0; 256], present: bool[256] = [false; 256], n: i64 = 0 }
fn little(bytes: const u8[:], p: i64) -> i32 {
    var n: u32 = 0; for i in 4 { n |= (bytes[p + i] as u32) << (8 * i); } return n as! i32;
}

fn import_array(bytes: const u8[:], mask: const u8[:], n: i64, out: Column&) -> bool {
    if n < 0 || n > 256 || bytes.len < n * 4 || (mask.len > 0 && mask.len < (n + 7) / 8) { return false; }
    var tmp = Column { .. }; tmp.n = n; for j in n {
        tmp.present[j] = mask.len == 0 || ((mask[j / 8] >> (j % 8)) & 1) != 0;
        if tmp.present[j] { tmp.data[j] = little(bytes, 4 * j); } }
    out = tmp; return true;
}
