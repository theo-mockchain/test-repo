// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

contract Counter {
  uint public value;

  event Increment(uint by);

  function setValue(uint _value) public {
    value = _value;    
  }
}
