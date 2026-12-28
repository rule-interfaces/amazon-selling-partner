public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPurchaseOrdersStatusResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.VendorOrders.OrderListStatus?
        public var errors: [Amazon.SellingPartner.VendorOrders.Error]?

        public init(payload: Amazon.SellingPartner.VendorOrders.OrderListStatus? = nil, errors: [Amazon.SellingPartner.VendorOrders.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
