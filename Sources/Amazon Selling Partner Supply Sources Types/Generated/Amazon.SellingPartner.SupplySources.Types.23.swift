import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurbsidePickupConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("isSupported")
        public var isSupported: Bool?
        @Named("operationalConfiguration")
        public var operationalConfiguration: Amazon.SellingPartner.SupplySources.OperationalConfiguration?
        @Named("parkingWithAddressConfiguration")
        public var parkingWithAddressConfiguration: Amazon.SellingPartner.SupplySources.ParkingWithAddressConfiguration?

        public init(
            isSupported: Bool? = nil,
            operationalConfiguration: Amazon.SellingPartner.SupplySources.OperationalConfiguration? = nil,
            parkingWithAddressConfiguration: Amazon.SellingPartner.SupplySources.ParkingWithAddressConfiguration? = nil
        ) {
            self.isSupported = isSupported
            self.operationalConfiguration = operationalConfiguration
            self.parkingWithAddressConfiguration = parkingWithAddressConfiguration
        }
    }
}
