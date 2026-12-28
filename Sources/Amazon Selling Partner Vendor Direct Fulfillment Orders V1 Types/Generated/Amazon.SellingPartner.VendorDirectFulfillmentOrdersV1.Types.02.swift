public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Order?
        public var errors: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Error]?

        @inline(never)
        public init(payload: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Order? = nil, errors: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
