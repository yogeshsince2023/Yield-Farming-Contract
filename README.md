### Yield Farming Contract

## Project Description
An advanced, minimal-yet-powerful yield farming protocol on Stacks written in Clarity. It supports multiple staking pools with time-based reward distribution in STX using per-block emissions and precise cumulative accounting. The on-chain interface is distilled to only two public functions for reliability and simplicity:

- admin-fund-and-configure: Owner creates/updates a pool's reward rate and optionally funds STX rewards into the contract.
- interact: Users deposit, withdraw, and harvest rewards in a single call.

## Project Vision
- Deliver a compact, auditable core for staking with clear economic parameters.
- Favor correctness and safety via cumulative reward-per-share accounting and fixed-point math.
- Keep the public API minimal so wallets and dApps can integrate easily.
- Build a foundation that can later support fee models, tokenized shares, and complex emission schedules.

## Future Scope
- Add SIP-010 token support for staking or rewards beyond STX (e.g., dual-token rewards).
- Introduce pool start/end heights, halving schedules, and cliff/vesting mechanics.
- Implement performance fees, protocol fees, and treasury modules.
- Add admin role management and DAO-controlled parameters.
- View functions for richer analytics (APR, user pending rewards, pool summaries).
- Optional NFT boosts and tiered multipliers per user.

## Contract Address Details
ST2EN3084DG6HDRD9DKVGDR6H8VCHE35MM6ZQFNHX.YieldFarmingContractST2EN3084DG6HDRD9DKVGDR6H8VCHE35MM6ZQFNHX.YieldFarmingContract
![alt text](image.png)
