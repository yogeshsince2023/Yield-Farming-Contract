Yield Farming Contract
Project Description

This project is an on-chain yield farming protocol designed for the Stacks blockchain, implemented in Clarity. At its core, it provides a minimal yet extensible framework for staking pools with time-based reward distribution. Unlike traditional DeFi contracts that expose multiple, sometimes redundant, entry points, this contract keeps its external interface distilled to just two public functions, balancing flexibility with auditability.

The protocol revolves around per-block emissions, where rewards accumulate block by block, and a cumulative reward-per-share accounting model, which ensures precise and fair distribution of rewards among all pool participants. Rewards are paid out in STX, and the system is designed with fixed-point math to prevent rounding errors that could otherwise dilute fairness or open up attack vectors.

Two simple but powerful public functions drive the entire protocol:

admin-fund-and-configure: The contract owner (or admin) creates new pools or updates existing ones. This function allows the admin to set or change the reward rate for a pool and optionally deposit STX rewards into the contract for future distribution.

interact: Users use this single function for all pool actions — depositing tokens, withdrawing tokens, or harvesting accumulated rewards. By consolidating interactions into one function, complexity is removed from the user’s perspective while still ensuring accuracy in reward calculations.

The result is a clean, compact yield farming engine that can support a wide range of use cases without being bloated.

Project Vision

The vision behind this contract is to establish a reliable, composable, and transparent yield farming core for the Stacks ecosystem.

Compactness with clarity: The design emphasizes minimalism at the surface level, exposing only the essentials while leaving room for extensions under the hood. This makes the contract easier to audit and integrate into larger DeFi systems.

Safety over complexity: By using a cumulative reward-per-share mechanism and careful accounting, the contract prioritizes correctness and predictable behavior over experimental features that might compromise user funds.

Integration-first: With only two functions to understand, wallets, frontends, and automated strategies can integrate quickly. Developers can build more complex strategies and products on top without worrying about inconsistencies in core reward distribution logic.

A foundation for growth: While minimal now, the contract is designed to evolve. It can later support tokenized pool shares, DAO-driven governance, or even dynamic reward emissions, providing a base layer of reliability for more sophisticated farming products.

This contract is not just a tool for distributing rewards — it’s intended as a building block for the next wave of decentralized finance on Stacks.

Future Scope

The current implementation is intentionally lean, but the roadmap for expansion is broad and ambitious:

SIP-010 Token Support: Allow staking or rewards to be distributed in fungible tokens (instead of just STX), enabling dual-token farming or incentive programs backed by project tokens.

Advanced Pool Mechanics: Introduce features like pool start and end blocks, halving schedules for emissions, or vesting mechanics with cliffs to encourage long-term participation.

Fee Models and Treasury Growth: Implement performance fees, protocol fees, or automatic treasury accruals to sustain development or community governance.

Governance Integration: Transition control of admin functions from a single owner to a DAO, giving the community the power to set parameters and fund pools.

Analytics and Transparency: Add view functions that allow anyone to query APR, pending rewards per user, pool summaries, and historical statistics without relying on off-chain tools.

Gamification Layers: Optional NFT-based reward multipliers, user tiers, or loyalty programs that incentivize deeper engagement and differentiate farming experiences.

By expanding along these dimensions, the protocol can grow from a minimal farming engine into a modular ecosystem of DeFi primitives on Stacks.

Contract Address Details

Deployed Contract:
ST2EN3084DG6HDRD9DKVGDR6H8VCHE35MM6ZQFNHX.YieldFarmingContract
![alt text](image.png)

