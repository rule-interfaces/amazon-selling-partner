public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentDetails: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.`Selling Partner`.VendorShipments.Pagination?
        public var shipments: [Amazon.`Selling Partner`.VendorShipments.Shipment]?

        public init(pagination: Amazon.`Selling Partner`.VendorShipments.Pagination? = nil, shipments: [Amazon.`Selling Partner`.VendorShipments.Shipment]? = nil) {
            self.pagination = pagination
            self.shipments = shipments
        }
    }
}
