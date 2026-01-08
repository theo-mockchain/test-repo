// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

contract MyContract {
  string public name;
  uint256 public value;
  address public owner;

  event ValueUpdated(uint256 oldValue, uint256 newValue);
  event NameUpdated(string newName);

  constructor(string memory _name, uint256 _initialValue) {
    name = _name;
    value = _initialValue;
    owner = msg.sender;
  }

  function setName(string memory _name) public {
    require(msg.sender == owner, "Only owner can set name");
    name = _name;
    emit NameUpdated(_name);
  }

  function setValue(uint256 _value) public {
    uint256 oldValue = value;
    value = _value;
    emit ValueUpdated(oldValue, _value);
  }

  function increment() public {
    value++;
    emit ValueUpdated(value - 1, value);
  }

  function getInfo() public view returns (string memory, uint256, address) {
    return (name, value, owner);
  }
}

