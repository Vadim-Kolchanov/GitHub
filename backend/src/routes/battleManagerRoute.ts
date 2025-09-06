import { server } from "../configs/routeConfig";
import * as battleManagerModule from "../sui/modules/battleManagerModule";

const API_PREFIX = "/api/v1/battleManager"

export default function init() {
    server.post<{
        Body: {
            verificationSecretKey: string,
            battleId: number,
            costPerBattle: number,
        }
    }>(`${API_PREFIX}/addBattle`, async (request, reply) => {
        const { verificationSecretKey, battleId, costPerBattle } = request.body

        reply.send(await battleManagerModule.addBattle(verificationSecretKey, battleId, costPerBattle))
    })

    server.post<{
        Body: {
            verificationSecretKey: string,
            battleId: number,
            result: number,
        }
    }>(`${API_PREFIX}/claimReward`, async (request, reply) => {
        const { verificationSecretKey, battleId, result } = request.body

        reply.send(await battleManagerModule.claimReward(verificationSecretKey, battleId, result))
    })

    server.post<{
        Body: {
            battleId: number,
        }
    }>(`${API_PREFIX}/cancelBattle`, async (request, reply) => {
        const { battleId } = request.body

        reply.send(await battleManagerModule.cancelBattle(battleId))
    })
}