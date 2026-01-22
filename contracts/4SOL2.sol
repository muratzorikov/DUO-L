// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PiggyBank {
    address public owner;

    event Deposit(address sender, uint256 amount);
    event Withdraw(uint256 amount);

    constructor() {
        owner = msg.sender;
    }

    // Send ETH to this function to store it in the contract
    function deposit() public payable {
        emit Deposit(msg.sender, msg.value);
    }

    // Owner can withdraw all funds
    function withdrawAll() public {
        require(msg.sender == owner, "Not owner");
        uint256 balance = address(this).balance;
        payable(owner).transfer(balance);
        emit Withdraw(balance);
    }

    // Check contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}