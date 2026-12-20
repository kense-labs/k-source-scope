namespace source_scope_core;

import std;

fn valid_sym(s: const u8[:]) -> bool {
    return s.len > 0 && s.len <= 31;
}
