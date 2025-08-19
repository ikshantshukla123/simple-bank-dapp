// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import "forge-std/Script.sol";
import "../src/SimpleBank.sol";

contract DeployBank is Script {
    function run() external {
        // Load private key from .env
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerKey);
        SimpleBank bank = new SimpleBank();
        vm.stopBroadcast();

        console.log("Bank deployed at:", address(bank));
    }
}

