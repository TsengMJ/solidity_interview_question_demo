// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract ConstDemo {
    uint256 public constant FEE = 3000;
    address public constant OWNER = address(0xBEEF);

    function readFee() external pure returns (uint256) {
        return FEE;
    }

    function readOwner() external pure returns (address) {
        return OWNER;
    }
}

contract ImmutableDemo {
    uint256 public immutable fee;
    address public immutable owner;

    constructor(uint256 _fee, address _owner) {
        fee = _fee;
        owner = _owner;
    }

    function readFee() external view returns (uint256) {
        return fee;
    }

    function readOwner() external view returns (address) {
        return owner;
    }
}

contract StorageDemo {
    uint256 public fee;
    address public owner;

    constructor(uint256 _fee, address _owner) {
        fee = _fee;
        owner = _owner;
    }

    function readFee() external view returns (uint256) {
        return fee;
    }

    function readOwner() external view returns (address) {
        return owner;
    }
}
