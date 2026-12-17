// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CampusReward {
    address public immutable owner;
    uint256 public constant REWARD = 100;
    uint256 public constant MAX_CLAIMS = 3;
    uint256 public totalDistributed;

    mapping(address => uint256) public rewardBalance;
    mapping(address => uint256) public claimCount;

    event RewardClaimed(address indexed student, uint256 amount, string activity, uint256 timestamp);

    constructor() {
        owner = msg.sender;
    }

    function claimReward(string calldata activity) external {
        require(claimCount[msg.sender] < MAX_CLAIMS, "Kuota klaim habis");
        require(bytes(activity).length > 0, "Kegiatan wajib diisi");
        require(bytes(activity).length <= 100, "Kegiatan terlalu panjang");

        claimCount[msg.sender] += 1;
        rewardBalance[msg.sender] += REWARD;
        totalDistributed += REWARD;

        emit RewardClaimed(msg.sender, REWARD, activity, block.timestamp);
    }
}
