import { Transaction } from "@mysten/sui/transactions";
import { battlesId } from "../../configs/properties";
import * as sui from "../sui";

const module = "battle_manager"

export async function addBattle(verificationSecretKey: string, battleId: number, costPerBattle: number) {
    const tx = new Transaction()
    const signatureInBytes = await sui.sign(verificationSecretKey, `${battleId}${costPerBattle}`)
    const userCoin = tx.splitCoins(tx.gas, [costPerBattle]);

    sui.moveCall(
        tx,
        module,
        "add_battle",
        [tx.object(battlesId), tx.pure.u64(battleId), tx.pure.u64(costPerBattle), tx.pure.vector(sui.U8, signatureInBytes), tx.object(userCoin)]
    )

    return sui.buildOnlyTransactionKind(tx)
}

export async function claimReward(verificationSecretKey: string, battleId: number, result: number) {
    const tx = new Transaction()
    const signatureInBytes = await sui.sign(verificationSecretKey, `${battleId}${result}`)

    sui.moveCall(
        tx,
        module,
        "claim_reward",
        [tx.object(battlesId), tx.pure.u64(battleId), tx.pure.u8(result), tx.pure.vector(sui.U8, signatureInBytes)]
    )

    return sui.buildOnlyTransactionKind(tx)
}

export async function cancelBattle(battleId: number) {
    const tx = new Transaction()

    sui.moveCall(
        tx,
        module,
        "cancel_battle",
        [tx.object(battlesId), tx.pure.u64(battleId)]
    )

    return sui.buildOnlyTransactionKind(tx)
}
