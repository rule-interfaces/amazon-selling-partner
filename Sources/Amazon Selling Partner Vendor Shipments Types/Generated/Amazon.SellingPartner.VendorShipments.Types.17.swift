import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransportShipmentMeasurements: Hashable, Sendable, JSON.Coded {
        @Named("totalCartonCount")
        public var totalCartonCount: Int64?
        @Named("totalPalletStackable")
        public var totalPalletStackable: Int64?
        @Named("totalPalletNonStackable")
        public var totalPalletNonStackable: Int64?
        @Named("shipmentWeight")
        public var shipmentWeight: Amazon.SellingPartner.VendorShipments.Weight?
        @Named("shipmentVolume")
        public var shipmentVolume: Amazon.SellingPartner.VendorShipments.Volume?

        public init(
            totalCartonCount: Int64? = nil,
            totalPalletStackable: Int64? = nil,
            totalPalletNonStackable: Int64? = nil,
            shipmentWeight: Amazon.SellingPartner.VendorShipments.Weight? = nil,
            shipmentVolume: Amazon.SellingPartner.VendorShipments.Volume? = nil
        ) {
            self.totalCartonCount = totalCartonCount
            self.totalPalletStackable = totalPalletStackable
            self.totalPalletNonStackable = totalPalletNonStackable
            self.shipmentWeight = shipmentWeight
            self.shipmentVolume = shipmentVolume
        }
    }
}
