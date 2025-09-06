import { Transaction } from "@mysten/sui/transactions";
import { adminCapId, battlesId } from "../../configs/properties";
import * as sui from "../sui";

const module = "battles"

export async function setIsAvailable(secretKey: string, isAvailable: boolean) {
    const tx = new Transaction()
    sui.moveCall(
        tx,
        module,
        "set_is_available",
        [tx.object(adminCapId), tx.object(battlesId), tx.pure.bool(isAvailable)]
    )

    await sui.signAndExecuteTransaction(tx, secretKey)
}

export async function setFeeRate(secretKey: string, feeRate: number) {
    const tx = new Transaction()
    sui.moveCall(
        tx,
        module,
        "set_fee_rate",
        [tx.object(adminCapId), tx.object(battlesId), tx.pure.u8(feeRate)]
    )

    await sui.signAndExecuteTransaction(tx, secretKey)
}

export async function refundAllByBattleId(secretKey: string, battleId: number) {
    const tx = new Transaction()
    sui.moveCall(
        tx,
        module,
        "refund_all_by_battle_id",
        [tx.object(adminCapId), tx.object(battlesId), tx.pure.u64(battleId)]
    )

    await sui.signAndExecuteTransaction(tx, secretKey)
}

export async function refundAll(secretKey: string) {
    const tx = new Transaction()
    sui.moveCall(
        tx,
        module,
        "refund_all",
        [tx.object(adminCapId), tx.object(battlesId)]
    )

    await sui.signAndExecuteTransaction(tx, secretKey)
}
