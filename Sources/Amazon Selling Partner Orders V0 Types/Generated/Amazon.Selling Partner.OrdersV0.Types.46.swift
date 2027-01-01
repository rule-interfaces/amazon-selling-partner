import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuyerRequestedCancel: Hashable, Sendable, JSON.Coded {
        @Named("IsBuyerRequestedCancel")
        public var isBuyerRequestedCancel: String?
        @Named("BuyerCancelReason")
        public var buyerCancelReason: String?

        public init(isBuyerRequestedCancel: String? = nil, buyerCancelReason: String? = nil) {
            self.isBuyerRequestedCancel = isBuyerRequestedCancel
            self.buyerCancelReason = buyerCancelReason
        }
    }
}
