public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPurchaseOrderResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.VendorOrders.Order?
        public var errors: [Amazon.SellingPartner.VendorOrders.Error]?

        @inline(never)
        public init(payload: Amazon.SellingPartner.VendorOrders.Order? = nil, errors: [Amazon.SellingPartner.VendorOrders.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
