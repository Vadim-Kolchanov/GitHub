import { server } from "../configs/routeConfig";
import * as battlesAdminModule from "../sui/modules/battlesAdminModule";

const API_PREFIX = "/api/v1/battlesAdmin"

export default function init() {
  server.post<{
    Body: {
      secretKey: string,
      isAvailable: boolean,
    }
  }>(`${API_PREFIX}/setIsAvailable`, async (request, _) => {
    const { secretKey, isAvailable } = request.body

    await battlesAdminModule.setIsAvailable(secretKey, isAvailable)
  })

  server.post<{
    Body: {
      secretKey: string,
      feeRate: number,
    }
  }>(`${API_PREFIX}/setFeeRate`, async (request, _) => {
    const { secretKey, feeRate } = request.body

    await battlesAdminModule.setFeeRate(secretKey, feeRate)
  })

  server.post<{
    Body: {
      secretKey: string,
      battleId: number,
    }
  }>(`${API_PREFIX}/refundAllByBattleId`, async (request, _) => {
    const { secretKey, battleId } = request.body

    await battlesAdminModule.refundAllByBattleId(secretKey, battleId)
  })

  server.post<{
    Body: {
      secretKey: string,
    }
  }>(`${API_PREFIX}/refundAll`, async (request, _) => {
    const { secretKey } = request.body

    await battlesAdminModule.refundAll(secretKey)
  })
}
