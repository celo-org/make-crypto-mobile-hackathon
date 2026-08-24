# OptiView

## Name
OptiView: Optics Block Explorer & Agent Health Dashboard

## Description
OptiView is a comprehensive cross-chain tooling suite built for the Celo ecosystem. As Optics enables radically cheaper and trust-minimized communication between chains, maintaining the health of its decentralized infrastructure (watchers, relayers, processors) is critical. OptiView provides a public-facing dashboard to monitor agent heartbeats and cross-chain message throughput, alongside a lightweight block explorer specifically for Optics messages. This ensures reliability and transparency for the cross-chain world.

## Team members & roles
- Lead Smart Contract Engineer (Solidity, Optics architecture)
- Full-Stack Developer (React, TypeScript, Ethers.js)
- DevOps & Infrastructure Engineer (Agent deployment, indexing)

## Hackathon track
Interoperability Track

## Features
1. **Agent Health Dashboard**: Real-time visualization of Optics watchers and relayers. Shows uptime, last heartbeat, and message relay success rates.
2. **Optics Message Explorer**: A block explorer specifically designed to trace cross-chain messages from origin chain dispatch to destination chain processing.
3. **On-Chain Registry**: A lightweight smart contract on Celo for agents to register and send gas-efficient heartbeats, enabling decentralized monitoring.

## Technical Stack
- **Smart Contracts**: Solidity ^0.8.17
- **Frontend**: React, TailwindCSS, Wagmi
- **Backend/Indexer**: The Graph subgraphs for indexing Optics events
- **Integration**: Optics Monorepo, ContractKit