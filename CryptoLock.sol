// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CryptoLock {

    mapping(address => uint256) public balances;
    mapping(address => uint256) public unlockTime;

    function deposit(uint256 lockSeconds) external payable {
        require(msg.value > 0, "Send ETH");
        balances[msg.sender] += msg.value;
        unlockTime[msg.sender] = block.timestamp + lockSeconds;
    }

    function withdraw() external {
        require(block.timestamp >= unlockTime[msg.sender], "Still locked");

        uint256 amount = balances[msg.sender];
        require(amount > 0, "No balance");

        balances[msg.sender] = 0;

        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Transfer failed");
    }

    function getRemainingTime() external view returns (uint256) {
        if (block.timestamp >= unlockTime[msg.sender]) {
            return 0;
        }
        return unlockTime[msg.sender] - block.timestamp;
    }
}