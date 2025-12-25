// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract StudentIDNFT is ERC721URIStorage, Ownable {

    uint256 public tokenCounter;

    mapping(address => bool) public issuers;
    mapping(address => bool) public verifiers;

    event IssuerAdded(address indexed issuer);
    event VerifierAdded(address indexed verifier);
    event StudentIDIssued(address indexed student, uint256 tokenId, string tokenURI);

    constructor() ERC721("StudentID", "SID") Ownable(msg.sender) {
        tokenCounter = 1; // Start token IDs from 1
    }

    // ----- Role Management -----
    function addIssuer(address _issuer) external onlyOwner {
        issuers[_issuer] = true;
        emit IssuerAdded(_issuer);
    }

    function addVerifier(address _verifier) external onlyOwner {
        verifiers[_verifier] = true;
        emit VerifierAdded(_verifier);
    }

    // ----- Mint NFT -----
    function issueStudentID(address student, string memory _tokenURI) external {
        require(issuers[msg.sender], "Only issuer can mint");
        uint256 newTokenId = tokenCounter;
        _safeMint(student, newTokenId);
        _setTokenURI(newTokenId, _tokenURI);
        tokenCounter += 1;
        emit StudentIDIssued(student, newTokenId, _tokenURI);
    }

    // ----- Verification Function -----
    function isVerifier(address account) external view returns (bool) {
        return verifiers[account];
    }
    function getOwner(uint256 tokenId) external view returns (address) {
    try this.ownerOf(tokenId) returns (address owner) {
        return owner;
    } catch {
        return address(0);
    }
    }

}
