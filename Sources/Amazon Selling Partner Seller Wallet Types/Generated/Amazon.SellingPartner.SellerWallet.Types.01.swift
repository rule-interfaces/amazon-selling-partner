public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceListing: Hashable, Sendable, JSON.Coded {
        public var balances: [Amazon.SellingPartner.SellerWallet.Balance]?

        public init(balances: [Amazon.SellingPartner.SellerWallet.Balance]? = nil) {
            self.balances = balances
        }
    }
}
