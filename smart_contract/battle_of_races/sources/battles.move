module battle_of_races::battles;

use battle_of_races::admin_cap::AdminCap;
use battle_of_races::battle::{Battle, create_battle};
use battle_of_races::errors::{
    e_battle_not_found,
    e_battles_is_not_available,
    e_battle_already_exists
};
use std::string::String;
use sui::balance::Balance;
use sui::sui::SUI;
use sui::table::{Self, Table};

public struct Battles has key, store {
    id: UID,
    battle_by_id: Table<String, Battle>,
    is_available: bool,
}

fun init(ctx: &mut TxContext) {
    let battles = Battles {
        id: object::new(ctx),
        battle_by_id: table::new<String, Battle>(ctx),
        is_available: true,
    };

    transfer::share_object(battles);
}

// Public admin functions -------------------------------------------------------------------------

public fun set_is_available(_: &AdminCap, battles: &mut Battles, is_available: bool) {
    battles.is_available = is_available;
}

public fun refund_all_by_battle_id(
    _: &AdminCap,
    battles: &mut Battles,
    battle_id: String,
    ctx: &mut TxContext,
) {
    battles.get_battle_by_id(battle_id).refund_all(ctx);

    battles.remove_battle_by_id(battle_id);
}

// Public functions -------------------------------------------------------------------------------

public fun get_is_available(battles: &Battles): bool { battles.is_available }

public fun contains_battle_by_id(battles: &Battles, battle_id: String): bool {
    battles.battle_by_id.contains(battle_id)
}

// Private package functions ----------------------------------------------------------------------

public(package) fun check_available(battles: &Battles) {
    assert!(battles.get_is_available(), e_battles_is_not_available())
}

public(package) fun get_battle_by_id(battles: &mut Battles, battle_id: String): &mut Battle {
    assert!(battles.contains_battle_by_id(battle_id), e_battle_not_found());

    &mut battles.battle_by_id[battle_id]
}

public(package) fun add_battle(
    battles: &mut Battles,
    battle_id: String,
    cost_per_battle: u64,
    user_balance: &mut Balance<SUI>,
    ctx: &TxContext,
) {
    if (battles.contains_battle_by_id(battle_id)) abort (e_battle_already_exists());

    let battle = create_battle(user_balance, cost_per_battle, ctx);

    battles.battle_by_id.add(battle_id, battle);
}

public(package) fun remove_battle_by_id(battles: &mut Battles, battle_id: String) {
    battles.battle_by_id.remove(battle_id).destroy();
}
