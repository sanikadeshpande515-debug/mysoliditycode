// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Array {
    uint256[5] public myArray = [1,2,3,0,0];

    function getArray() public view returns (uint256[5] memory) {
        return myArray;
    }

    function getLength() public view returns (uint256) {
        return myArray.length;
    }
}