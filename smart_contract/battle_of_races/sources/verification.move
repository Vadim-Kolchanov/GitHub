module battle_of_races::verification;

use sui::address::to_bytes;
use sui::ed25519::ed25519_verify;

public fun verify_msg(msg: &vector<u8>, signature: &vector<u8>): bool {
    let public_key: &vector<u8> = &@verification_key.to_bytes();

    ed25519_verify(signature, public_key, msg)
}
