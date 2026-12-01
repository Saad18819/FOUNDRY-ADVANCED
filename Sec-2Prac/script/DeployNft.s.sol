// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script} from "forge-std/src/Script.sol";
import {basicNft} from "../src/BasicNft.sol";

contract deployContract is Script{
    function run() public returns(basicNft){
        vm.startBroadcast();
        basicNft bn = new basicNft();
        vm.stopBroadcast();
        return bn;
    }
}

