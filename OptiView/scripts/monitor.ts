import { ethers } from "ethers";
import * as dotenv from "dotenv";

dotenv.config();

const RPC_URL = process.env.CELO_RPC_URL || "https://forno.celo.org";
const REGISTRY_ADDRESS = process.env.REGISTRY_ADDRESS || "0x0000000000000000000000000000000000000000";

const ABI = [
  "function getAgentCount() view returns (uint256)",
  "function agentList(uint256) view returns (address)",
  "function getAgentByIndex(uint256) view returns (address owner, string agentType, uint256 lastHeartbeat, bool isActive)"
];

async function monitorAgents() {
  const provider = new ethers.providers.JsonRpcProvider(RPC_URL);
  const registry = new ethers.Contract(REGISTRY_ADDRESS, ABI, provider);

  const count = await registry.getAgentCount();
  console.log(`Total registered Optics agents: ${count}`);

  for (let i = 0; i < count; i++) {
    const [owner, agentType, lastHeartbeat, isActive] = await registry.getAgentByIndex(i);
    
    const timeSinceHeartbeat = Math.floor(Date.now() / 1000) - lastHeartbeat;
    const isHealthy = isActive && timeSinceHeartbeat < 3600; // 1 hour threshold

    console.log(`
Agent Address: ${owner}
  Type: ${agentType}
  Last Heartbeat: ${timeSinceHeartbeat}s ago
  Status: ${isHealthy ? 'HEALTHY' : 'UNHEALTHY'}`);
    console.log("------------------------");
  }
}

monitorAgents().catch((error) => {
  console.error("Error monitoring agents:", error);
  process.exit(1);
});
