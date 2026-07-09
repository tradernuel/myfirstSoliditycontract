// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0 ;

contract SimpleStorage {

uint256  favoriteNumber;

uint256 [] listOfFavoriteNumbers;

struct Person{
    uint256 favNumber;
    string name;
}
Person[] public ListOfPeople;

mapping(uint256 => string) public nameToFavoriteNumber;


function store(uint256 _favoriteNumber) public {
	favoriteNumber = _favoriteNumber;

}
function retrieve () public view returns(uint256) {
return favoriteNumber;

}
function add_person(string memory _name, uint256 _favNumber) public {
    ListOfPeople.push(Person(_favNumber, _name));
    nameToFavoriteNumber[_favNumber] = _name;
}

}
