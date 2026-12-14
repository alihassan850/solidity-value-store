// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import "../src/Assignment.sol";

contract AssignmentTest is Test {
    event ValueChanged(address indexed updater,uint256 oldValue,uint256 newValue);
    function testUpdateAndEvent() public {
        ValueStore store=new ValueStore();
        assertEq(store.value(),0);
        vm.expectEmit(true,false,false,true,address(store)); emit ValueChanged(address(this),0,42);
        store.setValue(42); assertEq(store.value(),42);
    }
    function testFuzzValue(uint256 x) public { ValueStore s=new ValueStore(); s.setValue(x); assertEq(s.value(),x); }
}
