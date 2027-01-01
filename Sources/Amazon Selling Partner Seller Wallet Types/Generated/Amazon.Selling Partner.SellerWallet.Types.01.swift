public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceListing: Hashable, Sendable, JSON.Coded {
        public var balances: [Amazon.`Selling Partner`.SellerWallet.Balance]?

        public init(balances: [Amazon.`Selling Partner`.SellerWallet.Balance]? = nil) {
            self.balances = balances
        }
    }
}
