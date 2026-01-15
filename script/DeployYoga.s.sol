// SPDX-License-Identifier: MIT
pragma solidity ^0.8.25;

import {Script, console} from "@forge-std/Script.sol";
import {FlexPositionManager} from "../src/Yoga.sol";
import {IPoolManager} from "@uniswapv4/interfaces/IPoolManager.sol";

contract DeployFlexPositionManager is Script {
    function run() public returns (FlexPositionManager flexPositionManager) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        
        console.log("Deploying Flex Position Manager...");
        console.log("Deployer address:", vm.addr(deployerPrivateKey));
        
        vm.startBroadcast(deployerPrivateKey);

        // Deploy FlexPositionManager contract
        // Note: The POOL_MANAGER address is hardcoded in the contract as:
        // IPoolManager public constant POOL_MANAGER = IPoolManager(0x1F98400000000000000000000000000000000004);
        // 
        // IMPORTANT: If Mantle uses a different PoolManager address, you must:
        // 1. Update the POOL_MANAGER constant in the FlexPositionManager contract before deployment, OR
        // 2. Deploy Uniswap V4 PoolManager on Mantle first (if not already deployed)
        flexPositionManager = new FlexPositionManager();

        vm.stopBroadcast();

        console.log("===========================================");
        console.log("Flex Position Manager deployed!");
        console.log("Contract address:", address(flexPositionManager));
        console.log("Pool Manager address:", address(flexPositionManager.POOL_MANAGER()));
        console.log("Chain ID:", block.chainid);
        console.log("===========================================");
        
        // Verify the deployment
        require(address(flexPositionManager) != address(0), "Deployment failed");
        require(address(flexPositionManager.POOL_MANAGER()) != address(0), "Invalid PoolManager address");
    }
}
