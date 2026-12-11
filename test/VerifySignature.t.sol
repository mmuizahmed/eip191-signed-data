// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/VerifySignature.sol";

contract VerifySignatureTest is Test {
    VerifySignature verifier;
    uint256 signerKey = 0xA11CE;
    address signer;

    function setUp() public {
        verifier = new VerifySignature();
        signer = vm.addr(signerKey);
    }

    function signMessage(string memory message) internal view returns (bytes memory) {
        bytes32 hash = verifier.getEthSignedMessageHash(verifier.getMessageHash(message));
        (uint8 v, bytes32 r, bytes32 s) = vm.sign(signerKey, hash);
        return abi.encodePacked(r, s, v);
    }

    function testValidSignatureVerifies() public view {
        bytes memory signature = signMessage("hello saylani");
        assertTrue(verifier.verify("hello saylani", signature, signer));
    }

    function testChangedWordFails() public view {
        bytes memory signature = signMessage("hello saylani");
        assertFalse(verifier.verify("hello ethereum", signature, signer));
        bytes32 hash = verifier.getEthSignedMessageHash(verifier.getMessageHash("hello ethereum"));
        assertTrue(verifier.recoverSigner(hash, signature) != signer);
    }

    function testWrongSignerFails() public view {
        bytes memory signature = signMessage("hello saylani");
        assertFalse(verifier.verify("hello saylani", signature, vm.addr(0xB0B)));
    }
}
