module battle_of_races::battle;

use battle_of_races::errors::{
    e_battle_is_full,
    e_unknown_result,
    e_player1_is_none,
    e_player2_is_some,
    e_battle_is_not_full,
    e_invalid_cost_per_battle,
    e_not_player_owner
};
use battle_of_races::player::{Player, create_player};
use sui::balance::Balance;
use sui::sui::SUI;

const DRAW: u8 = 48;
const WIN_PLAYER_1: u8 = 49;
const WIN_PLAYER_2: u8 = 50;

public struct Battle has store {
    player_1: Option<Player>,
    player_2: Option<Player>,
    cost: u64,
}

// Private package functions ----------------------------------------------------------------------

public(package) fun create_battle(
    user_balance: &mut Balance<SUI>,
    cost: u64,
    ctx: &TxContext,
): Battle {
    assert!(cost > 0, e_invalid_cost_per_battle());

    Battle {
        player_1: option::some(create_player(user_balance, cost, ctx)),
        player_2: option::none(),
        cost: cost,
    }
}

public(package) fun destroy(battle: Battle) {
    let Battle { player_1, player_2, cost: _ } = battle;

    destroy_player(player_1);
    destroy_player(player_2);
}

public(package) fun is_full(battle: &Battle): bool {
    battle.player_1.is_some() && battle.player_2.is_some()
}

public(package) fun add_player_2(
    battle: &mut Battle,
    user_balance: &mut Balance<SUI>,
    ctx: &TxContext,
) {
    if (battle.is_full()) abort (e_battle_is_full());
    if (battle.player_1.is_none()) abort (e_player1_is_none());
    if (battle.player_2.is_some()) abort (e_player2_is_some());

    let player = create_player(user_balance, battle.cost, ctx);

    battle.player_2.fill(player);
}

/// return true if the players' balance is zero
public(package) fun claim_reward(battle: &mut Battle, result: u8, ctx: &mut TxContext): bool {
    assert!(battle.is_full(), e_battle_is_not_full());

    let player_1 = battle.player_1.borrow_mut();
    let player_2 = battle.player_2.borrow_mut();

    match (result) {
        DRAW => draw(player_1, player_2, ctx),
        WIN_PLAYER_1 => win(player_1, player_2, ctx),
        WIN_PLAYER_2 => win(player_2, player_1, ctx),
        _ => abort (e_unknown_result()),
    };

    player_1.is_zero_balance() && player_2.is_zero_balance()
}

public(package) fun refund_all(battle: &mut Battle, ctx: &mut TxContext) {
    refund(&mut battle.player_1, ctx);
    refund(&mut battle.player_2, ctx);
}

// Private functions --------------------------------------------------------------------------

fun win(winner: &mut Player, loser: &mut Player, ctx: &mut TxContext) {
    assert!(winner.is_owner(ctx), e_not_player_owner());

    winner.refund(ctx);
    loser.transfer_all_balance_to_address(winner, ctx);
}

fun draw(player_1: &mut Player, player_2: &mut Player, ctx: &mut TxContext) {
    if (player_1.is_owner(ctx)) player_1.refund(ctx)
    else if (player_2.is_owner(ctx)) player_2.refund(ctx)
    else abort (e_not_player_owner());
}

fun refund(player: &mut Option<Player>, ctx: &mut TxContext) {
    if (player.is_some()) player.borrow_mut().refund(ctx);
}

fun destroy_player(player: Option<Player>) {
    player.destroy!(|it| { it.destroy() });
}
