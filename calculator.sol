// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Calculator {

    uint public result; 
    function add(uint a, uint b) public {
        result = a + b;
    }

   
    function subtract(uint a, uint b) public {
        result = a - b;
    }

    function getResult() public view returns (uint) {
        return result;
    }
}