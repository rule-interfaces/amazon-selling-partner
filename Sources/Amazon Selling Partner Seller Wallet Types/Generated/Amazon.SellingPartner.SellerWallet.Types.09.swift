import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTransactionResponse: Hashable, Sendable, JSON.Coded {
        public var transaction: Amazon.SellingPartner.SellerWallet.Transaction
        @Named("callBackURL")
        public var callBackUrl: String

        @inline(never)
        public init(transaction: Amazon.SellingPartner.SellerWallet.Transaction, callBackUrl: String) {
            self.transaction = transaction
            self.callBackUrl = callBackUrl
        }
    }
}
