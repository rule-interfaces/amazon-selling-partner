public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.OrderList?
        public var errors: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Error]?

        public init(payload: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.OrderList? = nil, errors: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
