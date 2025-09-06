module battle_of_races::battle_manager;

use battle_of_races::battles::Battles;
use battle_of_races::errors::{e_verification_id_and_cost_failed, e_verification_result_failed};
use battle_of_races::string_utils;
use battle_of_races::verification::verify_msg;
use std::string::{String, utf8};
use sui::balance::Balance;
use sui::sui::SUI;

const UUID_SIZE: u64 = 36;

// Public functions -------------------------------------------------------------------------------

public fun add_battle(
    battles: &mut Battles,
    id_and_cost: &vector<u8>,
    id_and_cost_signature: &vector<u8>,
    user_balance: &mut Balance<SUI>,
    ctx: &TxContext,
) {
    battles.check_available();
    assert!(verify_msg(id_and_cost, id_and_cost_signature), e_verification_id_and_cost_failed());

    let (battle_id, cost_per_battle) = get_battle_id_to_cost_per_battle_by(utf8(*id_and_cost));

    if (battles.contains_battle_by_id(battle_id)) {
        battles.get_battle_by_id(battle_id).add_player_2(user_balance, ctx);
    } else {
        battles.add_battle(battle_id, cost_per_battle, user_balance, ctx);
    }
}

public fun claim_reward(
    battles: &mut Battles,
    result: &vector<u8>,
    result_signature: &vector<u8>,
    ctx: &mut TxContext,
) {
    battles.check_available();
    assert!(verify_msg(result, result_signature), e_verification_result_failed());

    let (battle_id, result) = get_battle_id_to_result_by(utf8(*result));

    let isPlayersBalanceZero = battles.get_battle_by_id(battle_id).claim_reward(result, ctx);

    if (isPlayersBalanceZero) battles.remove_battle_by_id(battle_id);
}

// Private functions --------------------------------------------------------------------------

fun get_battle_id_to_result_by(input: String): (String, u8) {
    let battle_id: String = input.substring(0, UUID_SIZE);
    let result: u8 = input.substring(UUID_SIZE, input.length()).as_bytes()[0];

    (battle_id, result)
}

fun get_battle_id_to_cost_per_battle_by(input: String): (String, u64) {
    let battle_id: String = input.substring(0, UUID_SIZE);
    let cost_per_battle: String = input.substring(UUID_SIZE, input.length());

    (battle_id, string_utils::parse_u64(cost_per_battle))
}
