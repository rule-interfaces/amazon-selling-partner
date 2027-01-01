import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurbsidePickupConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("isSupported")
        public var isSupported: Bool?
        @Named("operationalConfiguration")
        public var operationalConfiguration: Amazon.`Selling Partner`.SupplySources.OperationalConfiguration?
        @Named("parkingWithAddressConfiguration")
        public var parkingWithAddressConfiguration: Amazon.`Selling Partner`.SupplySources.ParkingWithAddressConfiguration?

        public init(
            isSupported: Bool? = nil,
            operationalConfiguration: Amazon.`Selling Partner`.SupplySources.OperationalConfiguration? = nil,
            parkingWithAddressConfiguration: Amazon.`Selling Partner`.SupplySources.ParkingWithAddressConfiguration? = nil
        ) {
            self.isSupported = isSupported
            self.operationalConfiguration = operationalConfiguration
            self.parkingWithAddressConfiguration = parkingWithAddressConfiguration
        }
    }
}
