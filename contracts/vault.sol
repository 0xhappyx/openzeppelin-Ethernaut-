// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Hack
// To get the password Go to console await web3.eth.getStorageAt(contract.address, 1)
// 0x412076657279207374726f6e67207365637265742070617373776f7264203a29

// Unlock the vault to pass the level!

contract Vault {
    bool public locked; // Slot 0
    bytes32 private password; // Slot 1

    constructor(bytes32 _password) {
        locked = true;
        password = _password;
    }

    function unlock(bytes32 _password) public {
        if (password == _password) {
            locked = false;
        }
    }
}