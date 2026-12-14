// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract ValueStore {
    uint256 public value;
    event ValueChanged(address indexed updater, uint256 oldValue, uint256 newValue);
    function setValue(uint256 next) external { uint256 old=value; value=next; emit ValueChanged(msg.sender,old,next); }
}
