// SPDX-License-Identifier: MIT
pragma solidity ^0.8.21 ;
contract FunctionTypes {
    uint256 public number = 5;

//默认function
    function add() external {
        number = number + 1;
    }
//pure调用
    function addPure(uint256 _number) external pure returns(uint256 new_number) {
        new_number = _number + 1;
    }
//view调用
    function addView() external view returns(uint256 new_number) {
        new_number = number + 1;
    }
//internal:内部函数
    function minus() internal {
        number = number - 1;
    }
//合约内函数可以调用内部函数
    function minusCall() external {
        minus();
    }
//paynable:能给合约支付eth函数
    function minusPayable() external payable returns(uint256 balance) {
        minus();
        balance = address(this).balance;
    }
}