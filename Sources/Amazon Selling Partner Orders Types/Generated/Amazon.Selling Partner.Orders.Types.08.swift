import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Buyer: Hashable, Sendable, JSON.Coded {
        @Named("buyerName")
        public var buyerName: String?
        @Named("buyerEmail")
        public var buyerEmail: String?
        @Named("buyerCompanyName")
        public var buyerCompanyName: String?
        @Named("buyerPurchaseOrderNumber")
        public var buyerPurchaseOrderNumber: String?

        public init(buyerName: String? = nil, buyerEmail: String? = nil, buyerCompanyName: String? = nil, buyerPurchaseOrderNumber: String? = nil) {
            self.buyerName = buyerName
            self.buyerEmail = buyerEmail
            self.buyerCompanyName = buyerCompanyName
            self.buyerPurchaseOrderNumber = buyerPurchaseOrderNumber
        }
    }
}
