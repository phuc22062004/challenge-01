// SPDX-License-Identifier: MIT
pragma solidity 0.8.20; //Do not change the solidity version as it negatively impacts submission grading

import "hardhat/console.sol";
import "./ExampleExternalContract.sol";

contract Staker {
    ExampleExternalContract public exampleExternalContract;
    mapping (address user => uint256 balance) public balances;
    uint256 public constant THRESHOLD = 1 ether;
    uint256 public immutable DEADLINE;
    bool openForWithdraw;
    error StakerThresholdNotReached();
    error StakerThresholdReached();
    error StakerDeadlineNotReached();
    error StakerWithdrawFailed();
    error StakerAlreadyExecuted();
    event Stake(address indexed user, uint256 value);



    modifier canWithdraw() {
        if (!openForWithdraw) {
            revert StakerThresholdReached();
        }
        _;
    }

    modifier checkThreshold() {
        _;
        if(address(this).balance >= THRESHOLD) {
             openForWithdraw = false;
        }
        else {
            openForWithdraw = true;
        }  
    }
    
    modifier notCompleted() {
        if (exampleExternalContract.completed()) {
            revert StakerAlreadyExecuted();
        }
        _;
    }


    constructor(address exampleExternalContractAddress) {
        exampleExternalContract = ExampleExternalContract(exampleExternalContractAddress);
        DEADLINE = block.timestamp + 72 hours;
    }

    receive() external payable {
        stake();
    }



    function withdraw() public notCompleted canWithdraw {
        uint256 amount = balances[msg.sender];
        balances[msg.sender] = 0;
        (bool success, ) = msg.sender.call{value: amount}("");
       if (!success) {
            revert StakerWithdrawFailed();
        }
    }

    function timeLeft() public view returns (uint256) {
        if(block.timestamp >= DEADLINE) {
            return 0;
        }
        return DEADLINE - block.timestamp;
    }
    function stake() public payable notCompleted checkThreshold {
        require(msg.value > 0, "stake value > 0");
        balances[msg.sender] += msg.value;
        emit Stake(msg.sender, msg.value);
    }

     function execute() public notCompleted {
        if(block.timestamp < DEADLINE) {
            revert StakerDeadlineNotReached();
        }

        if(address(this).balance >= THRESHOLD) {
            openForWithdraw = false;
            exampleExternalContract.complete{value: address(this).balance}();
        } else {
            openForWithdraw = true;
        }

     }
}
