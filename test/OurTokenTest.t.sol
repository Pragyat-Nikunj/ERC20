// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.18;
import {Test} from "forge-std/Test.sol";
import {OurToken} from "src/OurToken.sol";
import {DeployOurToken} from "script/DeployOurToken.s.sol";

contract OurTokenTest is Test {
    OurToken public ourToken;
    DeployOurToken public deployer;

    address bob = makeAddr("bob");
    address alice = makeAddr("alice");
    
     event Transfer(address indexed from, address indexed to, uint256 value);

    uint256 public constant STARTING_BALANCE = 100 ether;

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run();

        vm.prank(msg.sender);
        ourToken.transfer(bob, STARTING_BALANCE);
    }

    function testBobBalance() public {
        assertEq(STARTING_BALANCE, ourToken.balanceOf(bob));
    }

    function testAllowances() public {
        uint256 initialAllowance = 1000;

        // Bob approves Alice to spend tokens on his behalf
        vm.prank(bob);
        ourToken.approve(alice, initialAllowance);

        uint256 transferAmount = 500;

        vm.prank(alice);
        ourToken.transferFrom(bob, alice, transferAmount);

        assertEq(ourToken.balanceOf(alice), transferAmount);
        assertEq(ourToken.balanceOf(bob), STARTING_BALANCE - transferAmount);
    }
    
     function testTransferFromWithAllowance() public {
        uint256 amt = 250;
        uint256 initial = ourToken.balanceOf(msg.sender);
        // approve bob to spend amt
        vm.prank(msg.sender);
        ourToken.approve(bob, amt);

        // act as bob and transferFrom to alice
        vm.prank(bob);
        vm.expectEmit(true, true, true, true);
        emit Transfer(msg.sender, alice, amt);

        ourToken.transferFrom(msg.sender, alice, amt);

        assertEq(ourToken.balanceOf(alice), amt);
        assertEq(ourToken.allowance(msg.sender, bob), 0); // allowance consumed
        assertEq(ourToken.balanceOf(msg.sender), initial - amt);
    }
}