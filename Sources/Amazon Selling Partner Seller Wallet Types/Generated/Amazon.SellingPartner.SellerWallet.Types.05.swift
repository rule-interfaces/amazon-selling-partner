import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionListing: Hashable, Sendable, JSON.Coded {
        public var transactions: [Amazon.SellingPartner.SellerWallet.Transaction]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(transactions: [Amazon.SellingPartner.SellerWallet.Transaction], nextPageToken: String? = nil) {
            self.transactions = transactions
            self.nextPageToken = nextPageToken
        }
    }
}
