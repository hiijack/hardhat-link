// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MessageBoard {
    struct Message {
        address author;
        string content;
        uint256 timestamp;
        uint16 channel;
    }

    Message[] public messages;

    event NewMessage(address indexed author, string content, uint256 timestamp, uint16 channel);

    function postMessage(string calldata content, uint16 channel) external {
        messages.push(Message(msg.sender, content, block.timestamp, channel));
        emit NewMessage(msg.sender, content, block.timestamp, channel);
    }

    function getMessages() external view returns (Message[] memory) {
        return messages;
    }
}
