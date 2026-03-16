// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract itemStock {

    struct stockData {
        
        address owner;
        string itemName;
        uint128 quantity;

    }
    uint16 constant ITEMNAME_LENGTH = 50;

    mapping (address => stockData[]) public Warehouse;

    function addItem (string memory _itemname, uint128 _quantity) public {


        require(bytes(_itemname).length <= ITEMNAME_LENGTH);

        stockData memory newItem = stockData({
            owner : msg.sender,
            itemName : _itemname,
            quantity : _quantity
        });

        Warehouse[msg.sender].push(newItem);
    } 

    function getData (uint128 _i) public view returns (stockData memory) {
        return Warehouse[msg.sender][_i];
    }

    function getAllData () public view returns (stockData[] memory) {
        return Warehouse[msg.sender];
    }


}