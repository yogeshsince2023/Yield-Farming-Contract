;; Yield Farming Contract
;; A staking pool implementation with time-based reward distribution
;; Users can stake tokens and earn rewards over time

;; Define the reward token
(define-fungible-token yield-token)

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-insufficient-balance (err u101))
(define-constant err-invalid-amount (err u102))
(define-constant err-no-stake (err u103))
(define-constant err-insufficient-rewards (err u104))

;; Contract configuration
(define-data-var reward-rate uint u100) ;; Rewards per block per STX staked
(define-data-var total-staked uint u0)
(define-data-var reward-pool uint u1000000) ;; Initial reward pool

;; Staking data structure
(define-map stakes 
    principal 
    {
        amount: uint,
        start-block: uint,
        last-claim-block: uint
    }
)

;; Track total stakes for reward calculation
(define-map user-stakes principal uint)

;; Initialize reward pool (only owner)
(define-public (initialize-rewards (initial-rewards uint))
    (begin
        (asserts! (is-eq tx-sender contract-owner) err-owner-only)
        (asserts! (> initial-rewards u0) err-invalid-amount)
        (try! (ft-mint? yield-token initial-rewards tx-sender))
        (var-set reward-pool initial-rewards)
        (ok true)
    )
)

;; Function 1: Stake STX tokens
(define-public (stake-tokens (amount uint))
    (begin
        (asserts! (> amount u0) err-invalid-amount)
        
        ;; Transfer STX from user to contract
        (try! (stx-transfer? amount tx-sender (as-contract tx-sender)))
        
        ;; Get existing stake or create new one
        (let ((existing-stake (default-to 
                {amount: u0, start-block: stacks-block-height, last-claim-block: stacks-block-height}
                (map-get? stakes tx-sender)))
              (current-block stacks-block-height))
            
            ;; Update stake record
            (map-set stakes tx-sender {
                amount: (+ (get amount existing-stake) amount),
                start-block: (if (is-eq (get amount existing-stake) u0) 
                             current-block 
                             (get start-block existing-stake)),
                last-claim-block: current-block
            })
            
            ;; Update total staked
            (var-set total-staked (+ (var-get total-staked) amount))
            
            ;; Update user stakes tracking
            (map-set user-stakes tx-sender 
                (+ (default-to u0 (map-get? user-stakes tx-sender)) amount))
        )
        
        (print {action: "stake", user: tx-sender, amount: amount, block: stacks-block-height})
        (ok true)
    )
)

;; Function 2: Claim rewards based on staking time
(define-public (claim-rewards)
    (let ((user-stake (unwrap! (map-get? stakes tx-sender) err-no-stake))
          (current-block stacks-block-height)
          (staked-amount (get amount user-stake))
          (last-claim (get last-claim-block user-stake))
          (blocks-staked (- current-block last-claim)))
        
        (asserts! (> staked-amount u0) err-no-stake)
        (asserts! (> blocks-staked u0) err-invalid-amount)
        
        ;; Calculate rewards: (staked-amount * reward-rate * blocks-staked) / 1000000
        (let ((reward-amount (/ (* (* staked-amount (var-get reward-rate)) blocks-staked) u1000000)))
            
            (asserts! (> reward-amount u0) err-invalid-amount)
            (asserts! (<= reward-amount (var-get reward-pool)) err-insufficient-rewards)
            
            ;; Update last claim block
            (map-set stakes tx-sender (merge user-stake {last-claim-block: current-block}))
            
            ;; Transfer rewards to user
            (try! (as-contract (ft-transfer? yield-token reward-amount tx-sender tx-sender)))
            
            ;; Update reward pool
            (var-set reward-pool (- (var-get reward-pool) reward-amount))
            
            (print {
                action: "claim", 
                user: tx-sender, 
                reward: reward-amount, 
                blocks-staked: blocks-staked,
                block: current-block
            })
            
            (ok reward-amount)
        )
    )
)

;; Read-only functions for getting stake information
(define-read-only (get-stake-info (user principal))
    (map-get? stakes user)
)

(define-read-only (get-total-staked)
    (var-get total-staked)
)

(define-read-only (get-reward-pool)
    (var-get reward-pool)
)

(define-read-only (get-reward-rate)
    (var-get reward-rate)
)

;; Calculate pending rewards without claiming
(define-read-only (get-pending-rewards (user principal))
    (match (map-get? stakes user)
        user-stake
        (let ((current-block stacks-block-height)
              (staked-amount (get amount user-stake))
              (last-claim (get last-claim-block user-stake))
              (blocks-staked (- current-block last-claim)))
            (if (> blocks-staked u0)
                (ok (/ (* (* staked-amount (var-get reward-rate)) blocks-staked) u1000000))
                (ok u0)))
        (ok u0)
    )
)