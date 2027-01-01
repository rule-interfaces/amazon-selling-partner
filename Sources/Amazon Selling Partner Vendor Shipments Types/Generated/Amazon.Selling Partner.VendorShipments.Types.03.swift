public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetShipmentDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.VendorShipments.ShipmentDetails?
        public var errors: [Amazon.`Selling Partner`.VendorShipments.Error]?

        public init(payload: Amazon.`Selling Partner`.VendorShipments.ShipmentDetails? = nil, errors: [Amazon.`Selling Partner`.VendorShipments.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
