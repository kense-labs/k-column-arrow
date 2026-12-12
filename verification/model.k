import std;
import column_arrow from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 512 { var bytes: u8[32] = [0; 32]; for j in 8 { bytes[j * 4] = (j + 1) as u8; }
        let mask: u8[1] = [i as! u8]; var c = column_arrow::Column { .. }; let ok = column_arrow::import_array(bytes[..32 - i / 256], mask, 8, c);
        var valid = true; for j in 8 { let exists = i < 256 && (i & (1 << j)) != 0;
            valid = valid && c.present[j] == exists && c.data[j] == (if exists { j + 1 } else { 0 }); }
        law(i, i < 256, ok, valid); }
}
