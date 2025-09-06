module battle_of_races::balance_utils;

use sui::balance::Balance;
use sui::coin;

public fun transfer<T>(
    balance: &mut Balance<T>,
    value: u64,
    recipient: address,
    ctx: &mut TxContext,
) {
    let coin = coin::take(balance, value, ctx);

    transfer::public_transfer(coin, recipient);
}
