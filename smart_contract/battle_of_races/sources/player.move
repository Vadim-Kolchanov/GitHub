module battle_of_races::player;

use battle_of_races::balance_utils;
use battle_of_races::errors::{e_balance_is_zero, e_insufficient_funds};
use sui::balance::Balance;
use sui::sui::SUI;

public struct Player has store {
    addr: address,
    balance: Balance<SUI>,
}

// Public functions -------------------------------------------------------------------------------

public fun is_zero_balance(player: &Player): bool { player.get_total_balance() == 0 }

public fun get_total_balance(player: &Player): u64 { player.balance.value() }

// Private package functions ----------------------------------------------------------------------

public(package) fun create_player(
    user_balance: &mut Balance<SUI>,
    cost_per_battle: u64,
    ctx: &TxContext,
): Player {
    assert!(user_balance.value() >= cost_per_battle, e_insufficient_funds());

    Player {
        addr: ctx.sender(),
        balance: user_balance.split(cost_per_battle),
    }
}

public(package) fun destroy(player: Player) {
    let Player { addr: _, balance } = player;
    balance.destroy_zero();
}

public(package) fun is_owner(player: &Player, ctx: &TxContext): bool {
    player.addr == ctx.sender()
}

public(package) fun transfer_all_balance_to_address(
    player: &mut Player,
    recipient: &Player,
    ctx: &mut TxContext,
) {
    if (player.is_zero_balance()) abort (e_balance_is_zero());

    let total_balance = player.get_total_balance();

    balance_utils::transfer(&mut player.balance, total_balance, recipient.addr, ctx);
}

public(package) fun refund(player: &mut Player, ctx: &mut TxContext) {
    if (player.is_zero_balance()) return;

    let total_balance = player.get_total_balance();

    balance_utils::transfer(&mut player.balance, total_balance, player.addr, ctx);
}
