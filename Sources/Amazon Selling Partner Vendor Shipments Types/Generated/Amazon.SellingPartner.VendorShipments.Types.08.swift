import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentMeasurements: Hashable, Sendable, JSON.Coded {
        @Named("grossShipmentWeight")
        public var grossShipmentWeight: Amazon.SellingPartner.VendorShipments.Weight?
        @Named("shipmentVolume")
        public var shipmentVolume: Amazon.SellingPartner.VendorShipments.Volume?
        @Named("cartonCount")
        public var cartonCount: Int64?
        @Named("palletCount")
        public var palletCount: Int64?

        public init(
            grossShipmentWeight: Amazon.SellingPartner.VendorShipments.Weight? = nil,
            shipmentVolume: Amazon.SellingPartner.VendorShipments.Volume? = nil,
            cartonCount: Int64? = nil,
            palletCount: Int64? = nil
        ) {
            self.grossShipmentWeight = grossShipmentWeight
            self.shipmentVolume = shipmentVolume
            self.cartonCount = cartonCount
            self.palletCount = palletCount
        }
    }
}
