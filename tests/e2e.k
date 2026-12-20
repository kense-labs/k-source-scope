import std;
import source_scope from "..";

fn main() {
    var st = source_scope::ScopeStack { .. };
    assert(source_scope::bind(st, 0, "x", 10));
    assert(source_scope::bind(st, 1, "y", 20));
    assert(source_scope::bind(st, 2, "x", 30)); // shadows outer x

    let rx = source_scope::lookup_name(st, "x");
    assert(rx.ok && rx.sym_id == 30 && rx.depth == 2);
    let ry = source_scope::lookup_name(st, "y");
    assert(ry.ok && ry.sym_id == 20 && ry.depth == 1);

    let miss = source_scope::lookup_name(st, "z");
    assert(!miss.ok && miss.rc == 2);
    assert(source_scope::scope_diagnostic(miss.rc) == "identifier_not_in_scope");
    assert(source_scope::scope_diagnostic(99) == "unknown_error");
    let e1 = source_scope::lookup_name(st, "");
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
