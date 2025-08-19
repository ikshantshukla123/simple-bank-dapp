//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import "forge-std/Test.sol";
import "../src/SimpleBank.sol";



contract SimpleBankTest is Test{

SimpleBank public bank;
address user1 = address(0x123);
address user2 = address(0x456);

function setUp() public {
bank = new SimpleBank();
vm.deal(user1, 10 ether);
vm.deal(user2, 5 ether);
}

function testDeposit() public {
    vm.startPrank(user1);
    bank.deposit{value: 2 ether}();
    bank.withdraw(1 ether);
  console.log("Balance after deposit: ", bank.getBalance());
    assertEq(bank.getBalance(),1 ether);
    vm.stopPrank();

}

function test_RevertWhen_UserWithdrawsWithoutFunds() public {
    vm.prank(user2);

    vm.expectRevert(); 
    bank.withdraw(1 ether);
}

function testExpectRevertOnTooMuchWithdraw() public {
    vm.startPrank(user1);
    bank.deposit{value: 1 ether}();
    vm.expectRevert("Insufficient balance");
    bank.withdraw(2 ether);
    vm.stopPrank();


}
}