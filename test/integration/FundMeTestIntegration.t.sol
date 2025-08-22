// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.30;

import {Test, console} from "lib/forge-std/src/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {FundMeScript} from "../../script/FundMe.s.sol";
import {FundFundMe, WithdrawFundMe} from "../../script/interactions.s.sol";


contract FundMeIntegrationTest is Test {
    FundMe public fundMe;

    address USER = makeAddr("user");

    uint256 constant SEND_VALUE = 0.1 ether;
    uint256 constant STARTING_BALANCE = 10 ether;
    uint256 constant GAS_PRICE = 1;

    function setUp() public {
        // This function is run before each test
        FundMeScript fundMeScript = new FundMeScript();
        fundMe = fundMeScript.run();
        vm.deal(USER, STARTING_BALANCE);
    }

//     function testOwnerCanWithdrawInteraction() public {
//         FundFundMe fundFundMe = new FundFundMe();
//         fundFundMe.fundFundMe(address(fundMe));

//         WithdrawFundMe withdrawFundMe = new WithdrawFundMe();
//         withdrawFundMe.withdrawFundMe(address(fundMe));

//         assert(address(fundMe).balance == 0);


// }
    function testOnlyOwnerCanWithdraw() public {
        FundFundMe fundFundMe = new FundFundMe();
        fundFundMe.fundFundMe(address(fundMe));

        vm.prank(USER);
        vm.deal(USER, STARTING_BALANCE);
        WithdrawFundMe withdrawFundMe = new WithdrawFundMe();
        withdrawFundMe.withdrawFundMe(address(fundMe));
        assert(address(fundMe).balance != 0);
        

    }
    // function testUsersCanFundInteraction() public{
    //     FundFundMe fundFundMe = new FundFundMe();
    //     fundFundMe.fundFundMe(address(fundMe));

    //     uint256 amountFunded = fundMe.getAddressToAmountFunded(USER);
    //     assertEq(amountFunded, SEND_VALUE);


    // }
}