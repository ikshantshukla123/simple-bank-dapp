## Foundry

**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

- **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
- **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
- **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
- **Chisel**: Fast, utilitarian, and verbose solidity REPL.

## Documentation

https://book.getfoundry.sh/

## Usage

### Build

```shell
$ forge build
```

### Test

```shell
$ forge test
```

### Format

```shell
$ forge fmt
```

### Gas Snapshots

```shell
$ forge snapshot
```

### Anvil

```shell
$ anvil
```

### Deploy

```shell
$ forge script script/Counter.s.sol:CounterScript --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### Cast

```shell
$ cast <subcommand>
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```


🏦 How your SimpleBank contract works

Deposit ETH

A user calls deposit() and sends ETH.

The ETH is stored on the blockchain inside the contract balance.

Withdraw ETH

A user calls withdraw(amount) to take their ETH back.

Only the wallet that deposited can withdraw their funds.

Transparency

All deposits and withdrawals are recorded on-chain.

Anyone can verify them using Etherscan or cast commands.

Decentralization

No centralized bank or admin.

The smart contract code = rules.

The blockchain = ledger that can’t be changed.

⚡ Why this matters (tech value)

It’s a mini decentralized banking dApp that shows how money can move without intermediaries.

Demonstrates you know:

Solidity

Foundry (testing & deployment)

Ethereum network infrastructure

This can lead to bigger projects in DeFi, like savings vaults, lending protocols, or tokenized banks.


PROJECT STRUCTURE:

Bank_Simple/
├── src/                 # Solidity contracts
│   └── SimpleBank.sol
├── script/              # Deployment & interaction scripts
│   ├── DeployBank.s.sol
│   └── IntractBank.s.sol
├── test/                # Tests
│   └── SimpleStorage.t.sol
├── foundry.toml         # Foundry config
└── .env                 # Environment variables (not committed)
