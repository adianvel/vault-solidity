// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MiniVault {
    mapping(address => uint256) private balance;

    function deposit() external payable {
        balance[msg.sender] += msg.value;
    }

    function withdrawAll() external {
        uint256 amount = balance[msg.sender];
        require(amount > 0,"nothing to withdraw");

        balance[msg.sender] = 0;

        (bool ok, ) = msg.sender.call{value: amount}("");
        require (ok, "send failed");
    }

    function withdraw(uint256 amount) external {
        require(amount > 0, "zero");
        require(balance[msg.sender] >= amount, "insufficient balance");

        balance[msg.sender] -= amount;

        (bool ok, ) = msg.sender.call{value: amount}("");
        require (ok, "send failed");

    }
}