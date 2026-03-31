// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import {Test, console2 as console, Vm} from "forge-std/Test.sol";

import {GameFactory} from "src/GameFactory.sol";
import {Player} from "src/interfaces/IGame.sol";
import {Point} from "src/secret-engine/Verifiers.sol";

contract GameFactoryTest is Test {
    Vm.Wallet public alice;
    Vm.Wallet public bob;

    GameFactory public factory;

    address revealVerifier = address(0x983C335F5937c9bc01Dc45eE170559eae659cD7A);
    address shuffleVerifier = address(0x940f8B2A9637A85117129BCa0C91C6Ee18472839);

    function setUp() public virtual {
        alice = vm.createWallet("alice");
        bob = vm.createWallet("bob");

        factory = new GameFactory();
    }

    function test_GameFactory() public {
        Player memory alicePlayer = Player({addr: alice.addr, publicKey: Point({x: 0, y: 0})});

        bytes32 salt = bytes32(0);

        address game = factory.createGame(salt, revealVerifier, shuffleVerifier, alicePlayer);
        console.log("Game Address: ", game);
    }
}
