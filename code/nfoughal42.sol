// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

import "@openzeppelin/contracts/access/Ownable.sol";

contract nfoughal42 is ERC20, Ownable {

    constructor() ERC20("nfoughal42", "N42") Ownable(msg.sender)
    {
        _mint(msg.sender, 1000000 * 10 ** decimals());
    }

    function mint(address account, uint256 value) public onlyOwner
    {
        _mint(account, value);
    }

    function burn(address account, uint256 value) public onlyOwner
    {
        _burn(account, value);
    }

    function transferTokens(address to, uint256 amount) public
    {
        transfer(to, amount);
    }

    function getTotalSupply() public view returns (uint256)
    {
        return totalSupply();
    }
}