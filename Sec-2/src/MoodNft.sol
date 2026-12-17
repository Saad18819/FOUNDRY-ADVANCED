// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";
//base64 util allows u to transform bytes32 data into its Base64 string representation

/*

Normally, an NFT's metadata is just a JSON text snippet with quotes, brackets, spaces, and colons ({"name": "Mood NFT", ...}). 
Browsers and wallets hate when you jam raw spaces, quotes, and weird symbols directly into a URL/URI—it breaks things.
So Base64 takes that messy JSON and converts it into one clean, unbroken string made strictly of safe letters, numbers, +, /, and = (like eyJuYW1lIjoiTW9vZCBORlQi...). 
When a wallet or browser reads it, it just unzips the bag back into the original JSON.



 */



// basically the whole purpose for the moodnft is that based on the mood u can flip ur nft in to sad or happpy so we will be using 2 images sad and happy for the nft alright

/*
writing order

(function mint -> tokenURI -> flipMood -> _baseURI )

 */

contract MoodNft is ERC721{

// error
error MoodNft_CantFlipMoodIfNotOwner();

uint256 private s_tokenCounter;
string private s_sadSvgImageUri;
string private s_happySvgImageUri;


enum Mood{
    HAPPY,
    SAD
}


mapping(uint256 => Mood) private s_tokenIdToMood;

constructor(string memory sadSvgImageUri , string memory happySvgImageUri)ERC721("Mood NFT","MN"){

s_tokenCounter = 0;
s_sadSvgImageUri = sadSvgImageUri;
s_happySvgImageUri = happySvgImageUri;


}

// we will write mint function so that anyone can mint the moodnft's
function mintNft()  public{
    _safeMint(msg.sender,s_tokenCounter); // inbuilt function
    s_tokenIdToMood[s_tokenCounter] = Mood.HAPPY;
 s_tokenCounter++;  
}

// this function will give the baseUri of our metadata
function _baseURI() internal pure override returns(string memory){
    return "data:application/json;base64,";

}


function flipMood(uint256 tokenId) public{
    address owner = ownerOf(tokenId);
    // only want the NFT owner to be able to change the mood and by the way in erc721 we have in built function !_isAuthorized so go through it once
    if (!_isAuthorized(owner, msg.sender, tokenId)){
        revert MoodNft_CantFlipMoodIfNotOwner();
    }
    if(s_tokenIdToMood[tokenId]==Mood.HAPPY){
        s_tokenIdToMood[tokenId] = Mood.SAD;
    }else{
        s_tokenIdToMood[tokenId] = Mood.HAPPY;
    }
}




function tokenURI(uint256 tokenId) public view override returns(string memory){

string memory imageURI;
if(s_tokenIdToMood[tokenId] == Mood.HAPPY){
    imageURI = s_happySvgImageUri;
}else{
    imageURI = s_sadSvgImageUri;
}


/* 
string memory tokenMetadata = string.concat(
    '{"name":"',
    name(),
     '", "description": "An NFT that reflects the owners mood.", "attributes":
     [{"trait_type": "moodiness", "value":100}], "image": " ',
     imageURi,
     ' "}'
     );

*/
// the above stuff is the metadata which we have written and its same as kinda any nft which u can see on the opensea 
// but the above stuff we want that in bytes so we wont write it in the same above way okk

return string(
            abi.encodePacked(
                _baseURI(),
                Base64.encode(
                    bytes(
                        abi.encodePacked(
                            '{"name":"',
                            name(),
                            '", "description": "An NFT that reflects the owners mood.", "attributes":[{"trait_type": "moodiness", "value":100}], "image":"',
                            imageURI,
                            '"}'
                        )
                    )
                )
            )
        );

// coz of Base64.encode we will get the above metadata as giant piece of string okk as we got when we doe base64 -i image.file.name

// this is we get finally in the end as a string    data:application/json;base64,eyJuYW1lIjoiTW9vZCBORlQi...
}
}

/*
understanding the above function specifically the return part

Every NFT needs a metadata file (a JSON text card) that tells MetaMask and OpenSea:
 "Here is my name, my description, my traits, and my picture." 
 Since you aren't using IPFS, this code builds that entire metadata file directly inside Solidity and turns it into a browser-readable link.






Layer 1 (Innermost): Gluing the JSON pieces together

abi.encodePacked(
    '{"name":"',
    name(),
    '", "description": "An NFT that reflects the owners mood.", "attributes":[{"trait_type": "moodiness", "value":100}], "image":"',
    imageURI,
    '"}'
)

Why we do this: Solidity doesn't have a + sign to join strings together like JavaScript ("hello" + "world" doesn't work in Solidity).

What abi.encodePacked(...) does: It acts like superglue. It takes all 5 separate text pieces (including your NFT's name() and whichever imageURI—happy or sad—was picked earlier in the function) and glues them side-by-side into one single, valid JSON text block:

{"name":"Mood NFT", "description": "An NFT that reflects the owners mood.", "attributes":[{"trait_type": "moodiness", "value":100}], "image":"data:image/svg+xml;base64,PHN2Zy..."}






Layer 2: Turning text into raw bytes
bytes( ... )


Why we do this: The Base64.encode() tool doesn't accept a human-readable string; it only accepts raw computer data (bytes).
What bytes(...) does: It simply converts your glued-together JSON text into raw bytes so the Base64 machine can read it







Layer 3: Scrambling the JSON into a Base64 string
Base64.encode( ... )


Why we do this: Just like your SVG picture had quotes, brackets, and slashes that would break a URL, this JSON file also has {, }, ", and spaces.

What Base64.encode(...) does: Just like your comment says, this is the exact Solidity equivalent of running base64 -i metadata.json in your terminal. It scrambles the entire JSON card into one clean, unbroken Base64 text string (eyJuYW1lIjoiTW9vZCBORlQi...).









Layer 4: Adding the browser label at the front
abi.encodePacked(
    _baseURI(),
    Base64.encode(...)
)

What _baseURI() returns: "data:application/json;base64,"

What abi.encodePacked does here: It glues that label right onto the front of your scrambled JSON string:
data:application/json;base64,eyJuYW1lIjoiTW9vZCBORlQi...   but abi.encode always returns bytes memory not strin memory so u again have to do string typecasting
Why: Just like data:image/svg+xml;base64, told your browser "unscramble this into an SVG picture", data:application/json;base64, tells MetaMask and OpenSea: "Unscramble what comes next and read it as a JSON metadata file.






Layer 5 (Outermost): Converting back to a string
return string( ... );

Why we do this: Because abi.encodePacked outputs raw bytes, and your tokenURI() function promised to return a string (returns (string memory)), string(...) wraps the final result back into a normal Solidity text string and hands it to whoever called tokenURI()



















 */

/*
STEPS

1. Just import erc we have already downloaded it for basic nft thing
2. for happy.svg and sad one just go to github repo and copy the code of the image


for happy svg and sad svg we need base64 string rytt so we will go to terminal write those stuff and then save it as data and all blah blah 


HAPPY SVG

data:image/svg+xml;base64,
PHN2ZyB2aWV3Qm94PSIwIDAgMjAwIDIwMCIgd2lkdGg9IjQwMCIgIGhlaWdodD0iNDAwIiB4bWxu
cz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciPg0KICA8Y2lyY2xlIGN4PSIxMDAiIGN5PSIx
MDAiIGZpbGw9InllbGxvdyIgcj0iNzgiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMyIv
Pg0KICA8ZyBjbGFzcz0iZXllcyI+DQogICAgPGNpcmNsZSBjeD0iNzAiIGN5PSI4MiIgcj0iMTIi
Lz4NCiAgICA8Y2lyY2xlIGN4PSIxMjciIGN5PSI4MiIgcj0iMTIiLz4NCiAgPC9nPg0KICA8cGF0
aCBkPSJtMTM2LjgxIDExNi41M2MuNjkgMjYuMTctNjQuMTEgNDItODEuNTItLjczIiBzdHlsZT0i
ZmlsbDpub25lOyBzdHJva2U6IGJsYWNrOyBzdHJva2Utd2lkdGg6IDM7Ii8+DQo8L3N2Zz4=



SAD SVG



data:image/svg+xml;base64,
PHN2ZyB3aWR0aD0iMTAyNHB4IiBoZWlnaHQ9IjEwMjRweCIgdmlld0JveD0iMCAwIDEwMjQgMTAy
NCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4NCiAgPHBhdGggZmlsbD0iIzMz
MyIgZD0iTTUxMiA2NEMyNjQuNiA2NCA2NCAyNjQuNiA2NCA1MTJzMjAwLjYgNDQ4IDQ0OCA0NDgg
NDQ4LTIwMC42IDQ0OC00NDhTNzU5LjQgNjQgNTEyIDY0em0wIDgyMGMtMjA1LjQgMC0zNzItMTY2
LjYtMzcyLTM3MnMxNjYuNi0zNzIgMzcyLTM3MiAzNzIgMTY2LjYgMzcyIDM3Mi0xNjYuNiAzNzIt
MzcyIDM3MnoiLz4NCiAgPHBhdGggZmlsbD0iI0U2RTZFNiIgZD0iTTUxMiAxNDBjLTIwNS40IDAt
MzcyIDE2Ni42LTM3MiAzNzJzMTY2LjYgMzcyIDM3MiAzNzIgMzcyLTE2Ni42IDM3Mi0zNzItMTY2
LjYtMzcyLTM3Mi0zNzJ6TTI4OCA0MjFhNDguMDEgNDguMDEgMCAwIDEgOTYgMCA0OC4wMSA0OC4w
MSAwIDAgMS05NiAwem0zNzYgMjcyaC00OC4xYy00LjIgMC03LjgtMy4yLTguMS03LjRDNjA0IDYz
Ni4xIDU2Mi41IDU5NyA1MTIgNTk3cy05Mi4xIDM5LjEtOTUuOCA4OC42Yy0uMyA0LjItMy45IDcu
NC04LjEgNy40SDM2MGE4IDggMCAwIDEtOC04LjRjNC40LTg0LjMgNzQuNS0xNTEuNiAxNjAtMTUx
LjZzMTU1LjYgNjcuMyAxNjAgMTUxLjZhOCA4IDAgMCAxLTggOC40em0yNC0yMjRhNDguMDEgNDgu
MDEgMCAwIDEgMC05NiA0OC4wMSA0OC4wMSAwIDAgMSAwIDk2eiIvPg0KICA8cGF0aCBmaWxsPSIj
MzMzIiBkPSJNMjg4IDQyMWE0OCA0OCAwIDEgMCA5NiAwIDQ4IDQ4IDAgMSAwLTk2IDB6bTIyNCAx
MTJjLTg1LjUgMC0xNTUuNiA2Ny4zLTE2MCAxNTEuNmE4IDggMCAwIDAgOCA4LjRoNDguMWM0LjIg
MCA3LjgtMy4yIDguMS03LjQgMy43LTQ5LjUgNDUuMy04OC42IDk1LjgtODguNnM5MiAzOS4xIDk1
LjggODguNmMuMyA0LjIgMy45IDcuNCA4LjEgNy40SDY2NGE4IDggMCAwIDAgOC04LjRDNjY3LjYg
NjAwLjMgNTk3LjUgNTMzIDUxMiA1MzN6bTEyOC0xMTJhNDggNDggMCAxIDAgOTYgMCA0OCA0OCAw
IDEgMC05NiAweiIvPg0KPC9zdmc+



also this above string thing is not the tokenURI its the image URI okk
 */

