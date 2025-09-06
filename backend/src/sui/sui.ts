import { bcs, fromHex, SerializedBcs, toHex } from "@mysten/bcs";
import { TransactionEffects } from "@mysten/sui/client";
import { Ed25519Keypair } from '@mysten/sui/keypairs/ed25519';
import { Transaction, TransactionArgument } from "@mysten/sui/transactions";
import { gameAddress, packageId } from "../configs/properties";
import { suiClient } from "../configs/suiConfig";

export const U8 = 'u8'

export const Address = bcs.bytes(32).transform({
    input: (val: string) => fromHex(val.slice(2)),
    output: (val) => `0x${toHex(val)}`,
})

export const parseBool = (bytes: Iterable<number>) => bcs.bool().parse(new Uint8Array(bytes))
export const parseU8 = (bytes: Iterable<number>) => bcs.u8().parse(new Uint8Array(bytes))
export const parseU64 = (bytes: Iterable<number>) => bcs.u64().parse(new Uint8Array(bytes))

export const parseVectorU64 = (bytes: Iterable<number>) => bcs.vector(bcs.u64()).parse(new Uint8Array(bytes))

export async function buildOnlyTransactionKind(tx: Transaction) {
    const kindBytes = await tx.build({ client: suiClient, onlyTransactionKind: true })
    return { txKindBytes: Array.from(kindBytes) };
}

export function moveCall(
    tx: Transaction,
    module: String,
    method: String,
    args?: (TransactionArgument | SerializedBcs<any>)[],
) {
    tx.moveCall({
        target: `${packageId}::${module}::${method}`,
        arguments: args,
    })
}

export async function get<Type>(
    tx: Transaction,
    parse: (bytes: Iterable<number>) => Type,
): Promise<Type> {
    const result = await devInspectTransactionBlock(tx, parse)

    if (result != null) return result
    else throw Error("Result is null!")
}

export async function signAndExecuteTransaction(tx: Transaction, secretKey: string) {
    const keypair = Ed25519Keypair.fromSecretKey(secretKey);

    const res = await suiClient.signAndExecuteTransaction({
        transaction: tx,
        signer: keypair,
        options: {
            showBalanceChanges: true,
            showEffects: true,
        },
    })

    console.log(res)
}

export async function devInspectTransactionBlock<Type>(
    tx: Transaction,
    parse: (bytes: Iterable<number>) => Type,
): Promise<Type | null> {
    const res = await suiClient.devInspectTransactionBlock({
        sender: gameAddress,
        transactionBlock: tx,
    })

    checkStatus("devInspectTransactionBlock", res.effects)

    const bytes = res.results?.[0].returnValues?.[0]?.[0]

    if (bytes) return parse(bytes)
    else return null
}

export async function sign(secretKey: string, msg: string) {
    const keypair = Ed25519Keypair.fromSecretKey(secretKey)
    const msgInBytes = new TextEncoder().encode(msg)

    return keypair.sign(msgInBytes)
}

function checkStatus(method: string, effects: TransactionEffects | null | undefined) {
    if (effects == null || effects == undefined) return

    const { status, error } = effects.status

    if (status == "failure") {
        console.error(`${method} error! Msg: ${error}`)
        throw Error(error)
    }
}
