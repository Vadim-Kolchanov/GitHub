module battle_of_races::string_utils;

use battle_of_races::errors::e_parse_string_to_u64_failed;
use std::string::{String, utf8};

const UTF8_ZERO: u8 = 48;
const UTF8_NINE: u8 = 57;

public fun parse_u64(str: String): u64 {
    let mut result: u64 = 0;

    let mut i = 0;
    let bytes = str.as_bytes();
    let size = bytes.length();

    loop {
        if (i >= size) break;
        let byte = *bytes.borrow(i);
        i = i + 1;
        assert!(byte >= UTF8_ZERO && byte <= UTF8_NINE, e_parse_string_to_u64_failed());
        result = result * 10 + ((byte - UTF8_ZERO) as u64);
    };

    result
}

// Tests ------------------------------------------------------------------------------------------
#[test]
fun parse_u64_test() {
    let str = utf8(b"1234567890");

    assert!(parse_u64(str) == 1234567890);
}

const EParseStringToU64FailedTest: u64 = 500_001;

#[test]
#[expected_failure(abort_code = EParseStringToU64FailedTest)]
fun parse_u64_fail_test() {
    let str = utf8(b"123d45T67890");
    parse_u64(str);
}
