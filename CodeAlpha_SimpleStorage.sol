
pragma solidity ^0.8.0;

contract SimpleStorage {
    
    uint256 public storedValue;
    
    constructor() {
        storedValue = 0;
    }
    
    function increment() public {
        storedValue += 1;
    }
    
    function decrement() public {
        require(storedValue > 0, "Value cannot go below zero");
        storedValue -= 1;
    }
    
    function getValue() public view returns (uint256) {
        return storedValue;
    }
}