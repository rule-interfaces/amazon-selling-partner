public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentDetails: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.SellingPartner.VendorShipments.Pagination?
        public var shipments: [Amazon.SellingPartner.VendorShipments.Shipment]?

        public init(pagination: Amazon.SellingPartner.VendorShipments.Pagination? = nil, shipments: [Amazon.SellingPartner.VendorShipments.Shipment]? = nil) {
            self.pagination = pagination
            self.shipments = shipments
        }
    }
}
