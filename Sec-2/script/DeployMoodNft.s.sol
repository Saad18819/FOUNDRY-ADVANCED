// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {Script,console} from "forge-std/Script.sol";
import {MoodNft} from "../src/MoodNft.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract DeployMoodNft is Script{

function run() external returns (MoodNft){
 string memory sadSvg = vm.readFile("./img/sad.svg");
 string memory happySvg = vm.readFile("./img/happy.svg");
 console.log(sadSvg);

 /*
 
 vm.readFile(...): Normal smart contracts on Ethereum cannot read files from your laptop—they are isolated inside the EVM. vm.readFile is a Foundry cheatcode that only works during local simulation before transactions are sent on-chain.

It opens ./img/sad.svg and ./img/happy.svg (which is why you had to whitelist ./img/ under fs_permissions in foundry.toml), reads the exact raw XML text of those files, and stores them as string variables in temporary memory.

console.log(sadSvg) prints that raw SVG text to your terminal so you can verify it read the file properly.
 
 
 
  */

 vm.startBroadcast();
 MoodNft moodNft = new MoodNft(svgToImageURI(sadSvg),svgToImageURI(happySvg));
 vm.stopBroadcast();

return moodNft;
}


// this function actually gonna do what we use to do in terminal like base64 -i {image file name}
// This function converts raw SVG code (e.g., <svg viewBox="0 0 200 200"...>) into a self-contained Data URI that any browser can render as an image without needing an external server.
function svgToImageURI(string memory svg) public pure returns(string memory){
 string memory baseURL = "data:image/svg+xml;base64,";
 string memory svgBase64Encoded = Base64.encode(bytes(string(abi.encodePacked(svg))));
 return string(abi.encodePacked(baseURL,svgBase64Encoded));

}
}