// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18; //solidity version

contract simplestorage {
    uint256 myFavoriteNumber; //默认为0 且为private
    
    //uint256[] listoffavorateNumbers;
    struct Person {
        uint256 favoritenumber;
        string name;
    }
    // Person public Li = Person(12, "Rachel");
    // Person public YE = Person(37, "Jeffery");
    
    Person[] public listofpeople;

    mapping(string => uint256) public nameTofavoriteNumber;
    mapping(uint256 => string) public favoriteNumberToname;

    function store(uint256 _favoriteNumber) public {
        myFavoriteNumber = _favoriteNumber;
    }

    function retrieve() public view returns(uint256){
        return myFavoriteNumber;
    }

    //calldata,memory,storage 
    //calldata不能改变变量值，storage是永久变量，memory暂时
    function addPerson(string memory _name, uint256 _favoriteNumber) public {
        listofpeople.push(Person(_favoriteNumber, _name));
        nameTofavoriteNumber[_name] = _favoriteNumber;
        favoriteNumberToname[_favoriteNumber] = _name;
    }
}