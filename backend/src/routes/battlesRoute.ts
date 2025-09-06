import { server } from "../configs/routeConfig";
import * as battlesModule from "../sui/modules/battlesModule";

const API_PREFIX = "/api/v1/battles"

export default function init() {
  server.get(`${API_PREFIX}/getIsAvailable`, async (_, reply) => {
    reply.send(await battlesModule.getIsAvailable());
  })

  server.get(`${API_PREFIX}/getFeeRate`, async (_, reply) => {
    reply.send(await battlesModule.getFeeRate());
  })

  server.get<{
    Querystring: { battleId: number }
  }>(`${API_PREFIX}/containsBattleById`, async (request, reply) => {
    const { battleId } = request.query

    reply.send(await battlesModule.containsBattleById(battleId));
  })

  server.get<{
    Querystring: { limit: number, offset: number }
  }>(`${API_PREFIX}/getPaginatedBattleIds`, async (request, reply) => {
    const { limit, offset } = request.query

    reply.send(await battlesModule.getPaginatedBattleIds(limit, offset));
  })

  server.get(`${API_PREFIX}/getNubmerOfBattles`, async (_, reply) => {
    reply.send(await battlesModule.getNubmerOfBattles());
  })
  
  server.get<{
    Querystring: { battleId: number }
  }>(`${API_PREFIX}/getCostPerBattleById`, async (request, reply) => {
    const { battleId } = request.query

    reply.send(await battlesModule.getCostPerBattleById(battleId));
  })

  server.get<{
    Querystring: { costPerBattle: number }
  }>(`${API_PREFIX}/findFreeBattleId`, async (request, reply) => {
    const { costPerBattle } = request.query

    reply.send(await battlesModule.findFreeBattleId(costPerBattle));
  })
}
