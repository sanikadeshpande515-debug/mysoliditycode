//SPDX-License-Identifier : MIT

pragma solidity 0.8.15;

contract PaymentReceived{ //stores who paid and how much
    address public from;
    uint public amount;

    constructor(address _from , uint _amount){
        from=_from;
        amount=_amount;
    }

}
contract wallet{
PaymentReceived  public payment;

function payContract()public payable{
    payment=new PaymentReceived(msg.sender, msg.value);
}

}
