// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import "forge-std/Script.sol";
import "../src/SimpleBank.sol";

contract InteractBank is Script {
    function run() external {
        uint256 userKey = vm.envUint("PRIVATE_KEY");
        address bankAddr = vm.envAddress("BANK_ADDRESS");

        vm.startBroadcast(userKey);
        SimpleBank bank = SimpleBank(bankAddr);

        bank.deposit{value: 0.1 ether}();
        console.log("Deposited 0.1 ETH");

        bank.withdraw(0.05 ether);
        console.log("Withdrew 0.05 ETH");

        vm.stopBroadcast();
    }
}
