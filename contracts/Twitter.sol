// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;


contract Tweeter{

    uint16 public MAX_TWEET_LENGTH = 260;
    
    address owner;

    struct Tweet{
        uint256 id;
        address author;
        string content;
        uint256 timestamp;
        uint256 likes;
    }

    mapping (address => Tweet[]) public tweets;

    constructor(){
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "You Are Not The Owner");
        _;
    }

    function changeTweetLength (uint16 newTweetLength) public onlyOwner {
        MAX_TWEET_LENGTH = newTweetLength;
    }


    function createTweet (string memory _tweet) public {

        require( bytes(_tweet).length <= MAX_TWEET_LENGTH, "Too much character");
        
        Tweet memory newTweet = Tweet ({
            id : tweets[msg.sender].length,
            author : msg.sender,
            content : _tweet,
            timestamp : block.timestamp,
            likes : 0
        });

        tweets[msg.sender].push(newTweet);
        }


    function getTweet (uint _i) public view returns (Tweet memory) {
        return tweets[msg.sender][_i];
    }

    function getAllTweet () public view returns (Tweet[] memory) {
        return tweets[msg.sender];
    } 

    function likeTweet (address author, uint256 id) external  {
        require(tweets[author][id].id == id, "Tweet does not exits");

        tweets[author][id].likes++;
    }
    
    function unlikeTweet (address author, uint256 id) external {
        require(tweets[author][id].id == id, "Tweet does not exits");

        tweets[author][id].likes--;
    }
}