// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract basicNft is ERC721{

    uint256 private tokenCounter;

    constructor()ERC721("Saad","SK"){
        tokenCounter = 0;
    }

    mapping(uint256 tokenId => string tokenURI) private idToUri;



function mint(string memory tokenUri) public{
idToUri[tokenCounter] = tokenUri;
_safeMint(msg.sender,tokenCounter);
tokenCounter++;
}

function tokenURI(uint256 tokenId) public view override returns (string memory){
string memory uri = idToUri[tokenId];
return uri;
}





}