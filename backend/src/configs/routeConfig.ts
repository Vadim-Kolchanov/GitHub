import fastify from 'fastify';
import battleManagerRoute from "../routes/battleManagerRoute";
import battlesAdminRoute from "../routes/battlesAdminRoute";
import battlesRoute from "../routes/battlesRoute";

export const server = fastify()

const successfulStatusCodes = [200, 201, 202, 204]

export default function setup() {
  battlesRoute()
  battlesAdminRoute()
  battleManagerRoute()

  server.addHook('onSend', async (request, reply, payload: string) => {
    if (successfulStatusCodes.includes(reply.statusCode))
      return JSON.stringify({ data: JSON.parse(payload) })

    return payload
  })

  server.listen({ port: 8080 }, (err, address,) => {
    if (err) {
      console.error(err)
      process.exit(1)
    }
    console.log(`Server listening at ${address}`)
  })
}
