# EIP-191 Signed Data

Verify a signed plain-text message on-chain.
Message is hashed, the EIP-191 prefix is added, then `ecrecover` gives the signer.
Changing the message makes verification fail.

Run tests:
```bash
forge test
```
