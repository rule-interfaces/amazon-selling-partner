import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressExtendedFields: Hashable, Sendable, JSON.Coded {
        @Named("StreetName")
        public var streetName: String?
        @Named("StreetNumber")
        public var streetNumber: String?
        @Named("Complement")
        public var complement: String?
        @Named("Neighborhood")
        public var neighborhood: String?
        @Named("GeoCoordinates")
        public var geoCoordinates: Amazon.`Selling Partner`.OrdersV0.GeoCoordinates?

        public init(
            streetName: String? = nil,
            streetNumber: String? = nil,
            complement: String? = nil,
            neighborhood: String? = nil,
            geoCoordinates: Amazon.`Selling Partner`.OrdersV0.GeoCoordinates? = nil
        ) {
            self.streetName = streetName
            self.streetNumber = streetNumber
            self.complement = complement
            self.neighborhood = neighborhood
            self.geoCoordinates = geoCoordinates
        }
    }
}
