public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountListing: Hashable, Sendable, JSON.Coded {
        public var accounts: [Amazon.SellingPartner.SellerWallet.BankAccount]

        public init(accounts: [Amazon.SellingPartner.SellerWallet.BankAccount]) {
            self.accounts = accounts
        }
    }
}
