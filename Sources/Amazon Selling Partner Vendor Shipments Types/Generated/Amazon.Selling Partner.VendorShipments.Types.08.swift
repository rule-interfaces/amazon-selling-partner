import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentMeasurements: Hashable, Sendable, JSON.Coded {
        @Named("grossShipmentWeight")
        public var grossShipmentWeight: Amazon.`Selling Partner`.VendorShipments.Weight?
        @Named("shipmentVolume")
        public var shipmentVolume: Amazon.`Selling Partner`.VendorShipments.Volume?
        @Named("cartonCount")
        public var cartonCount: Int64?
        @Named("palletCount")
        public var palletCount: Int64?

        public init(
            grossShipmentWeight: Amazon.`Selling Partner`.VendorShipments.Weight? = nil,
            shipmentVolume: Amazon.`Selling Partner`.VendorShipments.Volume? = nil,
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
