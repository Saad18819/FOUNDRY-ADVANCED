// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";

// basically the whole purpose for the moodnft is that based on the mood u can flip ur nft in to sad or happpy so we will be using 2 images sad and happy for the nft alright

contract MoodNft is ERC721{

uint256 private s_tokenCounter;
string private s_sadSvg;
string private s_happySvg;

constructor(string memory sadSvg , string memory happySvg)ERC721("Mood NFT","MN"){

s_tokenCounter = 0;
s_sadSvg = sadSvg;
s_happySvg = happySvg;


}

// we will write mint function so that anyone can mint the moodnft's
function mintNft()  public{
    _safeMint(msg.sender,s_tokenCounter);
 s_tokenCounter++;  
}


function tokenURI(uint256 tokenId) public view override returns(string memory){}
}



/*
STEPS

1. Just import erc we have already downloaded it for basic nft thing
2. for happy.svg and sad one just go to github repo and copy the code of the image





 */