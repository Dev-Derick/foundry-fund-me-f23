// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script, console} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";
import {DeployHelper} from "../src/DeployHelper.sol";

contract DeployFundMe is Script {
    function run() public returns (FundMe) {
        vm.startBroadcast();

        DeployHelper helper = new DeployHelper();
        FundMe fundMe = helper.deployFundMe(true); // use real address

        vm.stopBroadcast();

        return fundMe;
    }
}
