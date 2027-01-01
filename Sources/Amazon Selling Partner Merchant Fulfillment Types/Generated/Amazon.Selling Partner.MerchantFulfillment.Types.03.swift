public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEligibleShipmentServicesResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.MerchantFulfillment.GetEligibleShipmentServicesResult?
        public var errors: [Amazon.`Selling Partner`.MerchantFulfillment.Error]?

        public init(payload: Amazon.`Selling Partner`.MerchantFulfillment.GetEligibleShipmentServicesResult? = nil, errors: [Amazon.`Selling Partner`.MerchantFulfillment.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
