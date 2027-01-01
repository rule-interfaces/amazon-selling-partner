import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransportationLabels: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.`Selling Partner`.VendorShipments.Pagination?
        @Named("transportLabels")
        public var transportLabels: [Amazon.`Selling Partner`.VendorShipments.TransportLabel]?

        public init(pagination: Amazon.`Selling Partner`.VendorShipments.Pagination? = nil, transportLabels: [Amazon.`Selling Partner`.VendorShipments.TransportLabel]? = nil) {
            self.pagination = pagination
            self.transportLabels = transportLabels
        }
    }
}
