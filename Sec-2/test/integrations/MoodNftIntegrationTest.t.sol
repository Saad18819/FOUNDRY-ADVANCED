// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {Test,console} from "forge-std/Test.sol";
import {MoodNft} from "../../src/MoodNft.sol";
import {DeployMoodNft} from "../../script/DeployMoodNft.s.sol"; 

contract MoodNftIntegrationTest is Test{
MoodNft moodNft;

string public constant HAPPY_SVG_URI = "data:image/svg+xml;base64,PHN2ZyB2aWV3Qm94PSIwIDAgMjAwIDIwMCIgd2lkdGg9IjQwMCIgaGVpZ2h0PSI0MDAiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+PGNpcmNsZSBjeD0iMTAwIiBjeT0iMTAwIiByPSI3OCIgZmlsbD0ieWVsbG93IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjMiLz48Y2lyY2xlIGN4PSI3NSIgY3k9IjgyIiByPSIxMiIvPjxjaXJjbGUgY3g9IjEyNSIgY3k9IjgyIiByPSIxMiIvPjxwYXRoIGQ9Ik0gNjUgMTM2LjExNi41MunjkgMjYuMTctNjQuMTEgNDItODEuNTItLjczIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjMiIGZpbGw9Im5vbmUiLz48L3N2Zz4=";
string public constant SAD_SVG_IMAGE_URI = "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTAyNHB4IiBoZWlnaHQ9IjEwMjRweCIgdmlld0JveD0iMCAwIDEwMjQgMTAyNCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cGF0aCBmaWxsPSIjMzMzIiBkPSJNNTEyIDY0QzI2NC42IDY0IDY0IDI2NC42IDY0IDUxMnMyMDAuNiA0NDggNDQ4IDQ0OCA0NDgtMjAwLjYgNDQ4LTQ0OFM3NTkuNCA2NCA1MTIgNjR6bTAgODIwYy0yMDUuNCAwLTM3Mi0xNjYuNi0zNzItMzcyYzAtMjA1LjQgMTY2LjYtMzcyIDM3Mi0zNzJzMzcyIDE2Ni42IDM3MiAzNzJjMCAyMDUuNC0xNjYuNiAzNzItMzcyIDM3MnoiLz48cGF0aCBmaWxsPSIjRTZFNkU2IiBkPSJNNTEyIDE0MGMtMjA1LjQgMC0zNzIgMTY2LjYtMzcyIDM3MnMxNjYuNiAzNzIgMzcyIDM3MiAzNzItMTY2LjYgMzcyLTM3Mi0xNjYuNi0zNzItMzcyLTM3MnpNMjg4IDQyMWE0OC4wMSA0OC4wMSAwIDAgMSA5NiAwIDQ4LjAxIDQ4LjAxIDAgMCAxLTk2IDB6bTM3NiAyNzJjLTMyLjEgMC02My4zLTEyLjgtODYtMzUuNS0yMi43LTIyLjctMzUuNS01My45LTM1LjUtODYgMC00LjQgMy42LTggOC04czggMy42IDggOGMwIDE4LjcgNy4zIDM2LjMgMjAuNSA0OS41IDEzLjIgMTzLjIgMzAuOCAyMC41IDQ5LjUgMjAuNXMzNi4zLTcuMyA0OS41LTIwLjVDNjk5LjcgNjA0LjMgNzA3IDU4Ni43IDcwNyA1NjhjMC00LjQgMy42LTggOC04czggMy42IDggOGMwIDMyLjEtMTIuOCA2My4zLTM1LjUgODYtMjIuNyAyMi43LTUzLjkgMzUuNS04NiAzNS41em0yNC0yMjRhNDguMDEgNDguMDEgMCAwIDEgMC05NiA0OC4wMSA0OC4wMSAwIDAgMSAwIDk2eiIvPjxwYXRoIGZpbGw9IiMzMzMiIGQ9Ik0zMzYgNDIxYTQ4LjAxIDQ4LjAxIDAgMSAwIDk2IDAgNDguMDEgNDguMDEgMCAxIDAtOTYgMHptMzUyIDBhNDguMDEgNDguMDEgMCAxIDAgOTYgMCA0OC4wMSA0OC4wMSAwIDEgMC05NiAwem0tMjAgMTQ3Yy00LjQgMC04IDMuNi04IDggMCAxOC43LTcuMyAzNi4zLTIwLjUgNDkuNS0xMy4yIDEzLjItMzAuOCAyMC41LTQ5LjUgMjAuNXMtMzYuMy03LjMtNDkuNS0yMC41QzUyNy4zIDYwNC4zIDUyMCA1ODYuNyA1MjAgNTY4YzAtNC40LTMuNi04LTgtOHMtOCAzLjYtOCA4YzAgMzIuMSAxMi44IDYzLjMgMzUuNSA4NiAyMi43IDIyLjcgNTMuOSAzNS41IDg2IDM1LjVzNjMuMy0xMi44IDg2LTM1LjVjMjIuNy0yMi43IDM1LjUtNTMuOSAzNS41LTg2IDAtNC40LTMuNi04LTgtOHoiLz48L3N2Zz4=";

address USER = makeAddr("SAAD");

DeployMoodNft deployer;

function setUp() public{
deployer = new DeployMoodNft();
moodNft = deployer.run();


}

function testViewTokenURIIntegration() public{
    vm.prank(USER);
    moodNft.mintNft();
    console.log(moodNft.tokenURI(0)); // do forge test -vv to get the tokenUri in the terminal 
    // okayy if u actrually write this test without vm.prank then u will get the error coz this contract itself cannot receive nfts so u will get the invalidReceiver as the error
// and when u paste the toekn uri in the browser we will get the metadata and when from there we paste the image uri in the browser we get the image 
}

function testFlipTokenToSad() public{
    vm.prank(USER);
    moodNft.mintNft();

    vm.prank(USER);
    moodNft.flipMood(0);

    assert(keccak256(abi.encodePacked(moodNft.tokenURI(0))) == keccak256(abi.encodePacked(SAD_SVG_IMAGE_URI)));
}


}

//    in terminal u gotta write this 
//   "forge test --match-path test/integrations/MoodNftIntegrationTest.t.sol -vv"
// start with part 16