//SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";
import {DeployHelper} from "../../src/DeployHelper.sol";
import {FundFundMe, WithdrawFundMe} from "../../script/Interactions.s.sol";

contract InteractionsTest is Test {
    FundMe fundMe;
    DeployFundMe deployFundMe;

    address USER = makeAddr("user");

    uint256 constant SEND_VALUE = 0.1 ether;
    uint256 constant STARTING_BALANCE = 10 ether;

    function setUp() external {
        deployFundMe = new DeployFundMe();

        fundMe = deployFundMe.run();

        vm.deal(USER, STARTING_BALANCE); // USER = makeAddr("user")
    }

    function testUserCanFundInteractions() public {
        vm.prank(USER);
        fundMe.fund{value: SEND_VALUE}();

        // Verify the contract received the ETH
        assertEq(address(fundMe).balance, SEND_VALUE);

        // OWNER withdraws the funds
        address owner = fundMe.getOwner();
        uint256 ownerBalanceBefore = owner.balance;

        vm.prank(owner);
        fundMe.withdraw();

        // Verify the contract is emptied
        assertEq(address(fundMe).balance, 0);

        // Verify owner received the funds
        assertEq(owner.balance, ownerBalanceBefore + SEND_VALUE);
    }
}
