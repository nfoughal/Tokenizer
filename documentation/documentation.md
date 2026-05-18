# nfoughal42 Token - Technical Documentation

## Table of Contents

1. [Project Overview](#project-overview)
2. [Smart Contract Architecture](#smart-contract-architecture)
3. [Token Information](#token-information)
4. [Functions Reference](#functions-reference)
5. [Deployment Guide](#deployment-guide)
6. [Usage Guide](#usage-guide)
7. [Developer Integration](#developer-integration)
8. [Security Considerations](#security-considerations)
9. [Project Structure](#project-structure)
10. [Resources](#resources)

---

# Project Overview

`nfoughal42` is an ERC-20 token deployed on the Ethereum Sepolia test network for educational and blockchain learning purposes.

The project demonstrates:
- ERC-20 token creation
- Smart contract deployment
- Ownership management
- Minting and burning mechanisms
- Ethereum blockchain interaction
- MetaMask integration
- Remix deployment workflow

This token was developed using Solidity and OpenZeppelin smart contract libraries.

---

# Smart Contract Architecture

```text
nfoughal42
├── ERC20 (OpenZeppelin)
│   ├── Token balances
│   ├── Transfers
│   ├── Total supply
│   ├── Allowances
│   └── Approval system
│
└── Ownable (OpenZeppelin)
    ├── Owner permissions
    ├── Access control
    └── Restricted functions
```

The contract inherits functionality from:
- ERC20 token standard
- Ownable access control system

---

# Token Information

| Property | Value |
|---|---|
| Token Name | nfoughal42 |
| Token Symbol | N42 |
| Blockchain | Ethereum |
| Network | Sepolia Testnet |
| Standard | ERC-20 |
| Solidity Version | 0.8.20 |
| Initial Supply | 1,000,000 N42 |
| Decimals | 18 |
| Mintable | Yes |
| Burnable | Yes |
| Owner Restricted Functions | Yes |

---

# Smart Contract Source Code

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract nfoughal42 is ERC20, Ownable {

    constructor() ERC20("nfoughal42", "N42") Ownable(msg.sender)
    {
        _mint(msg.sender, 1000000 * 10 ** decimals());
    }

    function mint(address account, uint256 value) public onlyOwner
    {
        _mint(account, value);
    }

    function burn(address account, uint256 value) public onlyOwner
    {
        _burn(account, value);
    }

    function transferTokens(address to, uint256 amount) public
    {
        transfer(to, amount);
    }

    function getTotalSupply() public view returns (uint256)
    {
        return totalSupply();
    }
}
```

---

# Functions Reference

## Read Functions (No Gas Required)

---

## `name() → string`

Returns the token name.

```solidity
name()
// Returns: "nfoughal42"
```

---

## `symbol() → string`

Returns the token symbol.

```solidity
symbol()
// Returns: "N42"
```

---

## `decimals() → uint8`

Returns the number of decimals used by the token.

```solidity
decimals()
// Returns: 18
```

---

## `totalSupply() → uint256`

Returns total token supply.

```solidity
totalSupply()
```

---

## `balanceOf(address account) → uint256`

Returns token balance of an address.

```solidity
balanceOf(0x123...)
```

---

## `myBalance() → uint256`

Returns caller wallet balance.

```solidity
myBalance()
```

---

## `owner() → address`

Returns current contract owner.

```solidity
owner()
```

---

# Write Functions (Require Gas)

---

## `transfer(address to, uint256 amount)`

Transfers tokens to another address.

```solidity
transfer(0xRecipient, amount)
```

Requirements:
- Sender must own enough tokens
- Recipient address must be valid

---

## `approve(address spender, uint256 amount)`

Allows another address to spend tokens.

```solidity
approve(0xSpender, amount)
```

---

## `transferFrom(address from, address to, uint256 amount)`

Transfers approved tokens from another address.

```solidity
transferFrom(from, to, amount)
```

---

## `mint(address account, uint256 value)`

Creates new tokens.

```solidity
mint(0xAddress, amount)
```

Requirements:
- Only owner can call this function

Effects:
- Increases total supply
- Adds tokens to target address

---

## `burn(address account, uint256 value)`

Destroys tokens permanently.

```solidity
burn(0xAddress, amount)
```

Requirements:
- Only owner can call

Effects:
- Reduces total supply
- Removes tokens from account

---

## `transferTokens(address to, uint256 amount)`

Helper function for token transfer.

```solidity
transferTokens(0xRecipient, amount)
```

---

## `getTotalSupply()`

Returns total supply of the token.

```solidity
getTotalSupply()
```

---

# Deployment Guide

## Requirements

Before deployment:
- Install MetaMask
- Connect MetaMask to Sepolia
- Get Sepolia ETH
- Open Remix IDE

---

## Tools Used

| Tool | Purpose |
|---|---|
| MetaMask | Ethereum wallet |
| Remix IDE | Smart contract deployment |
| SepoliaETH | Testnet gas fees |
| Etherscan | Blockchain explorer |
| OpenZeppelin | Smart contract library |

---

## Deployment Steps

### 1. Open Remix IDE

https://remix.ethereum.org/

---

### 2. Create Smart Contract File

Create:

```text
nfoughal42.sol
```

Paste the contract code.

---

### 3. Compile Contract

Use Solidity compiler:

```text
0.8.20
```

Compile:
```text
Compile nfoughal42.sol
```

---

### 4. Connect MetaMask

Inside:
```text
Deploy & Run Transactions
```

Choose:
```text
Injected Provider - MetaMask
```

Approve wallet connection.

---

### 5. Deploy Contract

Select:
```text
nfoughal42
```

Click:
```text
Deploy
```

Approve MetaMask transaction.

---

### 6. Contract Deployment

After successful deployment:
- Contract appears in Remix
- Transaction appears in MetaMask
- Contract address becomes available

---

# Usage Guide

## Add Token To MetaMask

1. Open MetaMask
2. Switch to Sepolia
3. Click:
   ```text
   Import Tokens
   ```
4. Paste contract address
5. Confirm import

---

## Transfer Tokens

### Using MetaMask

1. Select N42 token
2. Click Send
3. Enter recipient address
4. Enter amount
5. Confirm transaction

---

## Check Balance

Using Remix:
- `myBalance()`
- `balanceOf(address)`

Using MetaMask:
- token list

---

## Mint Tokens

Owner only:

```solidity
mint(0xAddress, amount)
```

---

## Burn Tokens

Owner only:

```solidity
burn(0xAddress, amount)
```

---

# Developer Integration

## Example Using ethers.js

```javascript
const contract = new ethers.Contract(
    contractAddress,
    abi,
    signer
);

const balance = await contract.balanceOf(userAddress);

const tx = await contract.transfer(
    recipient,
    amount
);

await tx.wait();
```

---

## Example Using web3.js

```javascript
const contract = new web3.eth.Contract(
    abi,
    contractAddress
);

const balance = await contract.methods
    .balanceOf(userAddress)
    .call();
```

---

# Token Units

The token uses 18 decimals.

Example:

```text
1 N42
=
1000000000000000000
```

Helper examples:

```javascript
ethers.parseUnits("100", 18)
ethers.formatUnits(value, 18)
```

---

# Security Considerations

## Security Features

- Uses audited OpenZeppelin contracts
- Owner-restricted mint and burn
- Standard ERC-20 implementation
- Access control protection

---

## Important Warnings

- Never share private keys
- Never share Secret Recovery Phrase
- This project is for educational purposes
- SepoliaETH has no monetary value
- Smart contracts should be audited before production use

---

# Project Structure

```text
project/
│
├── README.md
│
├── code/
│   └── nfoughal42.sol
│
├── deployment/
│   └── deployment.md
│
└── documentation/
    └── documentation.md
```

---

# Resources

## Ethereum

https://ethereum.org/

---

## Sepolia Etherscan

https://sepolia.etherscan.io/

---

## Remix IDE

https://remix.ethereum.org/

---

## OpenZeppelin

https://openzeppelin.com/contracts/

---

## MetaMask

https://metamask.io/

---

# Conclusion

The `nfoughal42` project successfully demonstrates the complete lifecycle of an ERC-20 token:
- smart contract development
- compilation
- deployment
- blockchain interaction
- wallet integration
- token management

The project was deployed on Ethereum Sepolia testnet using Solidity, Remix IDE, MetaMask, and OpenZeppelin libraries.

---

# Version Information

| Version | Description |
|---|---|
| v1.0 | Initial deployment and ERC-20 implementation |