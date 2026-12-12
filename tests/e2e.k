import std;
import column_arrow from "..";

fn main() {
    let bytes: u8[12] = [255, 255, 255, 255, 9, 0, 0, 0, 1, 0, 0, 0]; let mask: u8[1] = [5]; var c = column_arrow::Column { .. };
    assert(column_arrow::import_array(bytes, mask, 3, c) && c.data[0] == -1 && !c.present[1] && c.data[2] == 1);
    assert(column_arrow::import_array("", "", 0, c) && c.n == 0);
    print("E2E OK");
}
