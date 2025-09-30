//SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {FundMe} from "../src/FundMe.sol";
import {MockV3Aggregator} from "@chainlink/contracts/src/v0.8/tests/MockV3Aggregator.sol";

contract DeployHelper {
    function deployFundMe(bool useMock) public returns (FundMe) {
        address priceFeed;

        if (useMock) {
            MockV3Aggregator mock = new MockV3Aggregator(8, 2000e8); // 8 decimals, $2000 price
            priceFeed = address(mock);
        } else if (block.chainid == 11155111) {
            // Use live Chainlink price feed (e.g. Sepolia)
            priceFeed = 0x694AA1769357215DE4FAC081bf1f309aDC325306; // Sepolia ETH/USD
        } else if (block.chainid == 1) {
            priceFeed = 0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419; // Mainnet ETH/USD
        } else {
            revert("Unsupported network");
        }

        return new FundMe(priceFeed);
    }

    fallback() external payable {}

    receive() external payable {}
}
