## Prerequisites

Before you begin, ensure you have the following installed:

- [Node.js](https://nodejs.org/) (>= v20.18.3)
- [Yarn](https://yarnpkg.com/) (v1 or v2+)
- [Git](https://git-scm.com/)

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/challenge-decentralized-staking.git
cd challenge-decentralized-staking
```

### 2. Install Dependencies

```bash
yarn install
```

### 3. Start Local Blockchain

Open a terminal and run:

```bash
yarn chain
```

This starts a local Hardhat network on `http://127.0.0.1:8545`

### 4. Deploy Smart Contracts (Local)

Open a **new terminal** and run:

```bash
yarn deploy
```

This deploys:
- `ExampleExternalContract` - Receives funds when staking is successful
- `Staker` - Main staking contract

### 5. Start Frontend

Open a **new terminal** and run:

```bash
yarn start
```

The app will be available at `http://localhost:3000`



## Deploying to Testnet (Sepolia)

### 1. Generate Deployer Wallet

```bash
yarn generate
```

Enter a password when prompted. Save this password

### 2. Check Deployer Address

```bash
yarn account
```

Copy the deployer address shown.

### 3. Get Sepolia ETH

Get free Sepolia ETH from a faucet:
- [Google Cloud Faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia)
- [Alchemy Faucet](https://www.alchemy.com/faucets/ethereum-sepolia)
- [QuickNode Faucet](https://faucet.quicknode.com/ethereum/sepolia)

### 4. Deploy to Sepolia

```bash
yarn deploy --network sepolia
```

### 5. Verify Contract

```bash
yarn verify --network sepolia
```

## Deploying Frontend to Vercel

### 1. Update Frontend Config

Edit `packages/nextjs/scaffold.config.ts`:

```typescript
targetNetworks: [chains.sepolia],
```

### 2. Deploy to Vercel

```bash
yarn vercel
```

For production deployment:

```bash
yarn vercel --prod
```

## Smart Contract Details

### Staker.sol

| Function | Description |
|----------|-------------|
| `stake()` | Stake ETH (payable) |
| `execute()` | Execute after deadline - complete or enable withdrawals |
| `withdraw()` | Withdraw staked ETH (only if threshold not met) |
| `timeLeft()` | View time remaining until deadline |
| `balances(address)` | Check stake balance for an address |
| `threshold` | Staking threshold (1 ETH) |
| `deadline` | Staking deadline timestamp |

### Events

| Event | Parameters |
|-------|------------|
| `Stake` | `address indexed staker, uint256 amount` |

## Running Tests

```bash
yarn test
```

## Project Structure

```
challenge-decentralized-staking/
├── packages/
│   ├── hardhat/
│   │   ├── contracts/
│   │   │   ├── Staker.sol
│   │   │   └── ExampleExternalContract.sol
│   │   ├── deploy/
│   │   └── test/
│   └── nextjs/
│       ├── app/
│       │   ├── staker-ui/
│       │   ├── stakings/
│       │   └── debug/
│       └── components/
└── README.md
```

## 🔗 Links

- **Live Demo**: [https://src-01-8k2av57hy-anhphucx16-4781s-projects.vercel.app/]
- **SpeedRunEthereum**: [https://speedrunethereum.com/](https://speedrunethereum.com/)

## 📄 License

MIT License

---

Built with ❤️ using [Scaffold-ETH 2](https://scaffoldeth.io/)
