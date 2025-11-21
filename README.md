# ERC20 Token Project

A professional Ethereum smart contract project for deploying and testing ERC20 tokens using [Foundry](https://book.getfoundry.sh/), a fast, modular toolkit for Ethereum application development.

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation](#installation)
- [Usage](#usage)
  - [Build Contracts](#build-contracts)
  - [Run Tests](#run-tests)
  - [Format Code](#format-code)
  - [Local Node (Anvil)](#local-node-anvil)
  - [Deploy Contracts](#deploy-contracts)
  - [Interact with Contracts (Cast)](#interact-with-contracts-cast)
- [Testing](#testing)
- [Deployment](#deployment)
- [References](#references)

---

## Overview

This project demonstrates the implementation, deployment, and testing of ERC20 tokens using Solidity and Foundry. It includes:

- A standard ERC20 token contract (`OurToken`)
- A manual ERC20-like contract (`ManualToken`)
- Deployment scripts
- Automated tests

---

## Features

- **ERC20 Token Implementation:** Based on OpenZeppelin's secure ERC20 standard.
- **Manual Token Example:** For educational purposes, a manually implemented token contract.
- **Automated Testing:** Comprehensive tests using Foundry's Forge framework.
- **Deployment Scripts:** Easily deploy contracts to local or public networks.
- **Gas Reporting:** Analyze gas usage with snapshots.
- **Formatting:** Enforce consistent code style.

---

## Project Structure

```
.
├── src/
│   ├── OurToken.sol         # ERC20 token contract
│   └── ManualToken.sol      # Manual token contract (educational)
├── script/
│   └── DeployOurToken.s.sol # Deployment script
├── test/
│   └── OurTokenTest.t.sol   # Automated tests
├── Makefile                 # Common tasks and automation
├── README.md                # Project documentation
```

---

## Getting Started

### Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation) (Forge, Cast, Anvil)
- Node.js & npm (optional, for some workflows)
- Git

### Installation

Clone the repository and install dependencies:

```bash
git clone <repo-url>
cd erc20 token
forge install
```

---

## Usage

### Build Contracts

```bash
forge build
```

### Run Tests

```bash
forge test
```

### Format Code

```bash
forge fmt
```

### Local Node (Anvil)

Start a local Ethereum node:

```bash
anvil
```

### Deploy Contracts

Deploy to local network:

```bash
forge script script/DeployOurToken.s.sol:DeployOurToken --rpc-url http://localhost:8545 --private-key <your_private_key> --broadcast
```

Deploy to Sepolia (update environment variables as needed):

```bash
forge script script/DeployOurToken.s.sol:DeployOurToken --rpc-url $SEPOLIA_RPC_URL --account $ACCOUNT --sender $SENDER --etherscan-api-key $ETHERSCAN_API_KEY --broadcast --verify
```

### Interact with Contracts (Cast)

```bash
cast <subcommand>
```

---

## Testing

Tests are located in the `test/` directory and cover:

- Token transfers
- Allowance and approval logic
- Event emission

Run all tests:

```bash
forge test
```

---

## Deployment

Deployment scripts are in the `script/` directory. Use the provided Makefile for common deployment tasks:

```bash
make deploy
```

See the Makefile for more deployment options (e.g., Sepolia, zkSync).

---

## References

- [Foundry Book](https://book.getfoundry.sh/)
- [OpenZeppelin Contracts](https://docs.openzeppelin.com/contracts/4.x/)
- [Ethereum ERC20 Standard](https://eips.ethereum.org/EIPS/eip-20)

---
