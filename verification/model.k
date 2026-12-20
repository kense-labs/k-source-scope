import std;
import source_scope from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for shadow in 0..2 {
        for qi in 0..4 {
            for outer_a in 0..2 {
                var st = source_scope::ScopeStack { .. };
                if outer_a == 1 { assert(source_scope::bind(st, 0, "a", 1)); }
                assert(source_scope::bind(st, 1, "b", 2));
                if shadow == 1 { assert(source_scope::bind(st, 2, "a", 3)); }
                let q = if qi == 0 { "a" } else if qi == 1 { "b" } else if qi == 2 { "c" } else { "" };
                let exp = (qi == 0 && (outer_a == 1 || shadow == 1)) || qi == 1;
                let want_id = if qi == 0 { if shadow == 1 { 3 } else { 1 } } else if qi == 1 { 2 } else { 0 };
                let r = source_scope::lookup_name(st, q);
                let post = if exp { r.rc == 0 && r.sym_id == want_id } else { r.rc > 0 && r.sym_id == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
