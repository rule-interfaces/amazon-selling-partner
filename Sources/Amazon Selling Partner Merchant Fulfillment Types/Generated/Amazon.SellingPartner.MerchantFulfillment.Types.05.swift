public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelShipmentResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.MerchantFulfillment.Shipment?
        public var errors: [Amazon.SellingPartner.MerchantFulfillment.Error]?

        @inline(never)
        public init(payload: Amazon.SellingPartner.MerchantFulfillment.Shipment? = nil, errors: [Amazon.SellingPartner.MerchantFulfillment.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
