# Deploying nfoughal42 Token on Ethereum Sepolia

## Overview

This guide explains how to deploy the `nfoughal42` ERC-20 token smart contract to the Ethereum Sepolia test network using Remix IDE and MetaMask.

---

# Requirements

Before deploying the contract, make sure you have the following tools installed and configured.

## 1. MetaMask Wallet

Install MetaMask browser extension:

- https://metamask.io/download/

After installation:
- Create a wallet
- Save your Secret Recovery Phrase securely
- Enable Sepolia Testnet

---

## 2. Sepolia Test ETH

You need Sepolia ETH to pay gas fees for deployment.

You can get free Sepolia ETH from these faucets:

- https://cloud.google.com/application/web3/faucet/ethereum/sepolia
- https://www.alchemy.com/faucets/ethereum-sepolia

Paste your MetaMask wallet address and request test ETH.

---

## 3. Remix IDE

Use Remix IDE to compile and deploy the smart contract.

- https://remix.ethereum.org/

---

# Smart Contract Information

| Property | Value |
|---|---|
| Token Name | nfoughal42 |
| Token Symbol | N42 |
| Standard | ERC-20 |
| Network | Ethereum Sepolia |
| Solidity Version | 0.8.20 |

---

# Deployment Steps

## Step 1 — Open Remix IDE

Go to:

https://remix.ethereum.org/

---

## Step 2 — Create Smart Contract File

Inside the `contracts` folder create a new file:

```text
nfoughal42.sol
```

Paste the smart contract code into the file.

---

## Step 3 — Compile Contract

Open the `Solidity Compiler` tab.

Select compiler version:

```text
0.8.20
```

Then click:

```text
Compile nfoughal42.sol
```

If the compilation succeeds, you will see a green checkmark.

---

## Step 4 — Connect MetaMask

Open the `Deploy & Run Transactions` tab.

For `Environment`, select:

```text
Injected Provider - MetaMask
```

MetaMask will open automatically.

Approve the connection request.

Make sure your MetaMask network is set to:

```text
Sepolia
```

---

## Step 5 — Deploy the Contract

Inside the contract selector choose:

```text
nfoughal42
```

Click the `Deploy` button.

MetaMask will show a confirmation popup with the gas fee.

Click:

```text
Confirm
```

Wait a few seconds for the transaction to be mined.

---

## Step 6 — Verify Deployment

After deployment:
- The contract will appear in the `Deployed Contracts` section in Remix
- MetaMask will show the deployment transaction
- You can interact with your token functions directly from Remix

Example available functions:
- `myBalance()`
- `mint()`
- `burn()`
- `transferTokens()`

---

# Viewing the Contract on Etherscan

Copy your deployed contract address and search it on Sepolia Etherscan:

https://sepolia.etherscan.io/

Example:

```text
https://sepolia.etherscan.io/address/YOUR_CONTRACT_ADDRESS
```

---

# Deployment Information

## Contract Address

```text
0x58A75623480B67a5409466892A9EE96fBcefCB6a 
```


# Security Notes

- Never share your Secret Recovery Phrase
- Never share your private key
- Use Sepolia test ETH only for testing
- Always verify the selected network before deployment

---

# Project Structure

```text
project/
│
├── README.md
├── code/
│   └── nfoughal42.sol
│
├── deployment/
│   └── deployment.md
│
└── documentation/
    └── project_documentation.md
```

---

# Conclusion

The `nfoughal42` token was successfully deployed on the Ethereum Sepolia test network using Remix IDE and MetaMask.

This project demonstrates:
- ERC-20 token creation
- Smart contract deployment
- Blockchain interaction
- Ethereum testnet usage
- MetaMask integration