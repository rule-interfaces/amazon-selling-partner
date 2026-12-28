public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPurchaseOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.VendorOrders.OrderList?
        public var errors: [Amazon.SellingPartner.VendorOrders.Error]?

        public init(payload: Amazon.SellingPartner.VendorOrders.OrderList? = nil, errors: [Amazon.SellingPartner.VendorOrders.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
