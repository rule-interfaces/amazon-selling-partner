import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransportShipmentMeasurements: Hashable, Sendable, JSON.Coded {
        @Named("totalCartonCount")
        public var totalCartonCount: Int64?
        @Named("totalPalletStackable")
        public var totalPalletStackable: Int64?
        @Named("totalPalletNonStackable")
        public var totalPalletNonStackable: Int64?
        @Named("shipmentWeight")
        public var shipmentWeight: Amazon.`Selling Partner`.VendorShipments.Weight?
        @Named("shipmentVolume")
        public var shipmentVolume: Amazon.`Selling Partner`.VendorShipments.Volume?

        public init(
            totalCartonCount: Int64? = nil,
            totalPalletStackable: Int64? = nil,
            totalPalletNonStackable: Int64? = nil,
            shipmentWeight: Amazon.`Selling Partner`.VendorShipments.Weight? = nil,
            shipmentVolume: Amazon.`Selling Partner`.VendorShipments.Volume? = nil
        ) {
            self.totalCartonCount = totalCartonCount
            self.totalPalletStackable = totalPalletStackable
            self.totalPalletNonStackable = totalPalletNonStackable
            self.shipmentWeight = shipmentWeight
            self.shipmentVolume = shipmentVolume
        }
    }
}
