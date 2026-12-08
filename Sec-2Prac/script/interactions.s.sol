// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {basicNft} from "../src/BasicNft.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";


contract interactContract is Script{

string public constant PUG = "ipfs://bafybeig37i6ir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";



function run() public{
address mostRecentDeployed = DevOpsTools.get_most_recent_deployment('basicNft',block.chainid);
MintBasicNft(mostRecentDeployed);

}

    function MintBasicNft(address deployedAdd) public{

        vm.startBroadcast();
        basicNft(deployedAdd).mint(PUG);
        vm.stopBroadcast();

    }

}