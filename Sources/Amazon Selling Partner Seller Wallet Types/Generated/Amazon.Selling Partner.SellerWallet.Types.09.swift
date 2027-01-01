import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTransactionResponse: Hashable, Sendable, JSON.Coded {
        public var transaction: Amazon.`Selling Partner`.SellerWallet.Transaction
        @Named("callBackURL")
        public var callBackUrl: String

        @inline(never)
        public init(transaction: Amazon.`Selling Partner`.SellerWallet.Transaction, callBackUrl: String) {
            self.transaction = transaction
            self.callBackUrl = callBackUrl
        }
    }
}
