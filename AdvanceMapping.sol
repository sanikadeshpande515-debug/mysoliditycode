//SPDX-License-Identifier : MIT

pragma solidity 0.8.15;

contract AdvanceMApping{
    mapping (address => uint) public  balanceReceived;
    function SendMoney()public payable {
        balanceReceived[msg.sender]+=msg.value;
    }
    function getbalance() public view returns (uint){
        return address(this).balance;
    }

    function withdrawAll(address payable _to) public {
        uint balanceToSendout=balanceReceived[msg.sender];
        balanceReceived[msg.sender]==0;
        _to.transfer(balanceToSendout);

    }
}
