public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetShipmentLabels: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.VendorShipments.TransportationLabels?
        public var errors: [Amazon.SellingPartner.VendorShipments.Error]?

        public init(payload: Amazon.SellingPartner.VendorShipments.TransportationLabels? = nil, errors: [Amazon.SellingPartner.VendorShipments.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
