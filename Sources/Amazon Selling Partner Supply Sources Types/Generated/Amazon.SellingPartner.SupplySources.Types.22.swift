import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InStorePickupConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("isSupported")
        public var isSupported: Bool?
        @Named("parkingConfiguration")
        public var parkingConfiguration: Amazon.SellingPartner.SupplySources.ParkingConfiguration?

        public init(isSupported: Bool? = nil, parkingConfiguration: Amazon.SellingPartner.SupplySources.ParkingConfiguration? = nil) {
            self.isSupported = isSupported
            self.parkingConfiguration = parkingConfiguration
        }
    }
}
