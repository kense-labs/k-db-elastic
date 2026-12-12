import std;
import db_elastic from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { var text = str("{\"hits\":{\"hits\":["); for j in i % 8 { if j > 0 { text.push(44); } text.append("{\"_id\":\"x\"}"); } text.append("]}}");
        var out: u8[>..] = []; let ok = db_elastic::ids(text, i / 8, out); law(i, i % 8 <= i / 8, ok, if ok { out.len == 2 * (i % 8) } else { out.len == 0 }); }
}
