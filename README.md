# Smart Contracts for Sui: Battle of Races

Designed and implemented on-chain game mechanics using the Move language for the Sui blockchain. Built a module called "Battle of Races" where players can create battle and securely redeem rewards on the blockchain.

- Developed core smart contract logic with strong ownership and capability model.
- Implemented event-driven architecture for off-chain indexing and analytics.
- Integrated with a TypeScript backend for deployment, testing, and event subscriptions.
- Focused on security & scalability: explicit object ownership, deterministic coin flows, and clear upgrade path.

This project showcases my ability to bridge blockchain engineering with backend systems, combining Move smart contracts with real-world developer tooling.

## ✨ Features

- **Game logic on-chain**: race creation, player registration, finishing, rewards distribution (domain-specific).
- **Event-driven flow**: emits events for off-chain indexing & analytics.
- **Clear ownership model**: admin capabilities, explicit object transfers, predictable coin flows.
- **TypeScript integration**: scripts for deploy/calls + examples of event processing.

## 🔧 Tech Stack
- **Move (Sui)**: contracts, objects, events, capabilities
- **TypeScript/Node.js**: deployment & interaction scripts

## 🚀 Quickstart

### 1) Prerequisites
- **Sui CLI** (devnet or localnet)
- **Node.js** (LTS), **npm** or **pnpm**

### 2) Build & test Move
```bash
cd smart_contract/battle_of_races
sui move build
sui move test
```

### 3) Publish to devnet (example)
```bash
sui client switch --env devnet
sui client publish --gas-budget 100000000
```

### 4) TypeScript scripts
```bash
cd backend
npm ci
npm run build
```

## 📝License

Copyright © 2025 [Vadim Kolchanov](https://github.com/Vadim-Kolchanov).<br />
This project open-source software licensed under the [MIT license](./LICENSE).
