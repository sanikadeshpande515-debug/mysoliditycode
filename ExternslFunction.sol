//SPDX-License-Identifier : MIT

pragma solidity 0.8.15;

contract sender{
    mapping(address => uint )public  addressBalance;

    function getBalance() public view returns (uint){
        return address(this).balance;
    }
    function deposit() public payable{
        addressBalance[msg.sender]+= msg.value;
    }
}
contract Receiver{
    function deposit() public payable{}

    function depositOnContractOne(address _sender) public{
        sender s1= sender(_sender);
        s1.deposit{value:10, gas:1000000}();

    }
}
