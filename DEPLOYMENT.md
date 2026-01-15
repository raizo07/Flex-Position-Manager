# Deployment Guide for Mantle Network

## Prerequisites

1. Install Foundry: https://book.getfoundry.sh/getting-started/installation
2. Set up your environment variables (see below)
3. Ensure you have sufficient MNT (Mantle's native token) for gas fees

## Environment Setup

Create a `.env` file in the root directory:

```bash
# Private key for deployment (without 0x prefix)
PRIVATE_KEY=your_private_key_here

# Mantle Network RPC URLs
MANTLE_RPC_URL=https://rpc.mantle.xyz
MANTLE_TESTNET_RPC_URL=https://rpc.testnet.mantle.xyz

# Optional: Etherscan API key for verification
MANTLE_ETHERSCAN_API_KEY=your_etherscan_api_key_here
```

## Important: PoolManager Address

**CRITICAL**: The FlexPositionManager contract has a hardcoded PoolManager address:
```solidity
IPoolManager public constant POOL_MANAGER = IPoolManager(0x1F98400000000000000000000000000000000004);
```

Before deploying to Mantle:
1. Verify if Uniswap V4 PoolManager is deployed on Mantle
2. If the address differs, update the FlexPositionManager contract with the correct Mantle PoolManager address
3. If Uniswap V4 is not deployed on Mantle, you'll need to deploy it first

## Deployment Steps

### 1. Build the contracts

```bash
forge build
```

### 2. Deploy to Mantle Mainnet

```bash
forge script script/DeployFlexPositionManager.s.sol:DeployFlexPositionManager \
    --rpc-url $MANTLE_RPC_URL \
    --broadcast \
    --verify \
    --etherscan-api-key $MANTLE_ETHERSCAN_API_KEY \
    -vvvv
```

### 3. Deploy to Mantle Testnet (Recommended for testing)

```bash
forge script script/DeployFlexPositionManager.s.sol:DeployFlexPositionManager \
    --rpc-url $MANTLE_TESTNET_RPC_URL \
    --broadcast \
    --verify \
    --etherscan-api-key $MANTLE_ETHERSCAN_API_KEY \
    -vvvv
```

### 4. Alternative: Use Foundry profiles

```bash
# For Mantle Mainnet
forge script script/DeployFlexPositionManager.s.sol:DeployFlexPositionManager \
    --profile mantle \
    --broadcast \
    --verify \
    -vvvv

# For Mantle Testnet
forge script script/DeployFlexPositionManager.s.sol:DeployFlexPositionManager \
    --profile mantle_testnet \
    --broadcast \
    --verify \
    -vvvv
```

## Network Information

- **Mantle Mainnet**
  - Chain ID: 5000
  - RPC URL: https://rpc.mantle.xyz
  - Explorer: https://explorer.mantle.xyz

- **Mantle Testnet**
  - Chain ID: 5001
  - RPC URL: https://rpc.testnet.mantle.xyz
  - Explorer: https://explorer.testnet.mantle.xyz

## Post-Deployment

After successful deployment:

1. Save the deployed contract address
2. Update frontend configuration files:
   - `ui/src/providers/UniswapProvider.tsx` - Update `YOGA_POSITION_MANAGER_ADDRESS`
   - `ui/src/config/wagmi.ts` - Add Mantle network configuration

3. Verify the contract on Mantle Explorer
4. Test the contract with a small transaction first

## Troubleshooting

### "Insufficient funds"
- Ensure you have enough MNT in your deployment wallet

### "PoolManager address mismatch"
- Verify the PoolManager address on Mantle
- Update the FlexPositionManager contract if needed and redeploy

### "Verification failed"
- Check your Etherscan API key
- Ensure the contract is verified manually if automatic verification fails
