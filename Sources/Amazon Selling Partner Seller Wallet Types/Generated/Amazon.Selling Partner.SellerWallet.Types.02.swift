public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountListing: Hashable, Sendable, JSON.Coded {
        public var accounts: [Amazon.`Selling Partner`.SellerWallet.BankAccount]

        public init(accounts: [Amazon.`Selling Partner`.SellerWallet.BankAccount]) {
            self.accounts = accounts
        }
    }
}
