import { getFullnodeUrl, SuiClient } from "@mysten/sui/client";
import { suiNetwork } from "./properties";

export const suiClient = new SuiClient({ url: getFullnodeUrl(suiNetwork) })
