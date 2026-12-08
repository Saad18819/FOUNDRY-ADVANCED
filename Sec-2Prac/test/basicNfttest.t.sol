// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {Test} from "forge-std/Test.sol";
import {basicNft} from "../src/BasicNft.sol";
import {DeployBasicNft} from "../script/DeployBasicNft.s.sol";

contract nfttesting is Test{
 basicNft public bn;
 DeployBasicNft public dc;

 address public saad = makeAddr("SAAD");
 string public constant tUri = "ipfs://bafybeig37i6ir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";

function setUp() public{
    dc = new DeployBasicNft();
    bn = dc.run();
}

function testName() public view{
    string memory actualName ="Saad";
    string memory expectedName = bn.name();
    assertEq(keccak256(abi.encodePacked(actualName)),keccak256(abi.encodePacked(expectedName)));
}

function testUri() public{
vm.prank(saad);
bn.mint(tUri);

assert(bn.balanceOf(saad) == 1);
assert(keccak256(abi.encodePacked(tUri))== keccak256(abi.encodePacked(bn.tokenURI(0))));
}




}