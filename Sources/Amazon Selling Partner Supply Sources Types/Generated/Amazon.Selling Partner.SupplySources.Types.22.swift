import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InStorePickupConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("isSupported")
        public var isSupported: Bool?
        @Named("parkingConfiguration")
        public var parkingConfiguration: Amazon.`Selling Partner`.SupplySources.ParkingConfiguration?

        public init(isSupported: Bool? = nil, parkingConfiguration: Amazon.`Selling Partner`.SupplySources.ParkingConfiguration? = nil) {
            self.isSupported = isSupported
            self.parkingConfiguration = parkingConfiguration
        }
    }
}
