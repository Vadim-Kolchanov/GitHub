module battle_of_races::errors;

const EBattleIsFull: u64 = 400_001;
const EPlayer1IsNone: u64 = 400_002;
const EPlayer2IsSome: u64 = 400_003;
const EInvalidCostPerBattle: u64 = 400_004;
const EBattleIsNotFull: u64 = 400_005;
const EBattleAlreadyExists: u64 = 400_006;
const EBalanceIsZero: u64 = 400_007;
const EUnknownResult: u64 = 400_008;
const EInsufficientFunds: u64 = 400_009;

const EVerificationIdAndCostFailed: u64 = 403_001;
const EVerificationResultFailed: u64 = 403_002;
const ENotPlayerOwner: u64 = 403_003;
const EBattlesIsNotAvailable: u64 = 403_004;

const EBattleNotFound: u64 = 404_001;

const EParseStringToU64Failed: u64 = 500_001;

// Getters ----------------------------------------------------------------------------------------

// 400
public fun e_battle_is_full(): u64 { EBattleIsFull }

public fun e_player1_is_none(): u64 { EPlayer1IsNone }

public fun e_player2_is_some(): u64 { EPlayer2IsSome }

public fun e_invalid_cost_per_battle(): u64 { EInvalidCostPerBattle }

public fun e_battle_is_not_full(): u64 { EBattleIsNotFull }

public fun e_battle_already_exists(): u64 { EBattleAlreadyExists }

public fun e_balance_is_zero(): u64 { EBalanceIsZero }

public fun e_unknown_result(): u64 { EUnknownResult }

public fun e_insufficient_funds(): u64 { EInsufficientFunds }

// 403
public fun e_verification_id_and_cost_failed(): u64 { EVerificationIdAndCostFailed }

public fun e_verification_result_failed(): u64 { EVerificationResultFailed }

public fun e_not_player_owner(): u64 { ENotPlayerOwner }

public fun e_battles_is_not_available(): u64 { EBattlesIsNotAvailable }

// 404
public fun e_battle_not_found(): u64 { EBattleNotFound }

// 500
public fun e_parse_string_to_u64_failed(): u64 { EParseStringToU64Failed }
