import { Transaction } from "@mysten/sui/transactions";
import { battlesId } from "../../configs/properties";
import * as sui from "../sui";

const module = "battles"

export async function getIsAvailable(): Promise<boolean> {
    const tx = new Transaction()
    sui.moveCall(
        tx,
        module,
        "get_is_available",
        [tx.object(battlesId)]
    )

    return await sui.get(tx, sui.parseBool)
}

export async function getFeeRate(): Promise<number> {
    const tx = new Transaction()
    sui.moveCall(
        tx,
        module,
        "get_fee_rate",
        [tx.object(battlesId)]
    )

    return await sui.get(tx, sui.parseU8)
}

export async function containsBattleById(battleId: number): Promise<boolean> {
    const tx = new Transaction()
    sui.moveCall(
        tx,
        module,
        "contains_battle_by_id",
        [tx.object(battlesId), tx.pure.u64(battleId)]
    )

    return await sui.get(tx, sui.parseBool)
}

export async function getPaginatedBattleIds(limit: number, offset: number): Promise<string[]> {
    const tx = new Transaction()
    sui.moveCall(
        tx,
        module,
        "get_paginated_battle_ids",
        [tx.object(battlesId), tx.pure.u64(limit), tx.pure.u64(offset)]
    )

    return await sui.get(tx, sui.parseVectorU64)
}

export async function getNubmerOfBattles(): Promise<string> {
    const tx = new Transaction()
    sui.moveCall(
        tx,
        module,
        "get_nubmer_of_battles",
        [tx.object(battlesId)]
    )

    return await sui.get(tx, sui.parseU64)
}

export async function getCostPerBattleById(battleId: number): Promise<string> {
    const tx = new Transaction()
    sui.moveCall(
        tx,
        module,
        "get_cost_per_battle_by_id",
        [tx.object(battlesId), tx.pure.u64(battleId)]
    )

    return await sui.get(tx, sui.parseU64)
}

export async function findFreeBattleId(costPerBattle: number): Promise<string> {
    const tx = new Transaction()
    sui.moveCall(
        tx,
        module,
        "find_free_battle_id",
        [tx.object(battlesId), tx.pure.u64(costPerBattle)]
    )

    return await sui.get(tx, sui.parseU64)
}
