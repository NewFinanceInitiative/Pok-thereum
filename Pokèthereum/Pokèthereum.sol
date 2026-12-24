// SPDX-License-Identifier: GPL-3.0

// 01001110 01100101 01110111 01000110 01101001
// 01101110 01100001 01101110 01100011 01100101
// 01001001 01101110 01101001 01110100 01101001
// 01100001 01110100 01101001 01110110 01100101 

// This baby is going to keep your life so private, so protected and so professional.

pragma solidity ^0.8.0;

contract PokèthereumLive {

	struct trainerProfile {
		address trainerWallet;
		address[] transactions;
		uint256 trainerID;
		uint256 trainerPoints;
		uint256 trainerLevel;
		uint256 transactionGotEms;
		uint256 transactionCapsules;
		bool trainerActive;
		bool trainerGotEmAll;
	}

	trainerProfile[] public trainersActive;

	mapping (address => mapping (address => Pokèthereum[])) public transactionGotEm;

	constructor () {

	}

	function returnActiveTrainers() public view returns (uint256) {
		return (trainersActive.length);
	}

	function getTrainer(uint256 _trainerID) public view returns (address, uint256, uint256, uint256, bool, bool) {
		return (trainersActive[_trainerID].trainerWallet,
			    trainersActive[_trainerID].trainerID,
			    trainersActive[_trainerID].trainerPoints,
			    trainersActive[_trainerID].trainerLevel,
			    trainersActive[_trainerID].trainersActive,
			    trainersActive[_trainerID].trainerGotEmAll);
	}
	
}
