// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {Test} from "forge-std/Test.sol";
import {basicNft} from "../src/BasicNft.sol";
import {deployContract} from "../script/DeployNft.s.sol";

contract nfttesting is Test{
 basicNft public bn;
 deployContract public dc;

function setUp() public{
    dc = new deployContract();
    bn = dc.run();
}

function testName() public{
    string memory actualName ="Saad";
    string memory expectedName = bn.name();

    assertEq(keccak256(abi.encodePacked(actualName)),keccak256(abi.encodePacked(expectedName)));
}





}