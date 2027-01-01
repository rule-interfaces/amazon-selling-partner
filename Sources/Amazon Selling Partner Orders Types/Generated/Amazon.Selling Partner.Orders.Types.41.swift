import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressExtendedFields: Hashable, Sendable, JSON.Coded {
        @Named("streetName")
        public var streetName: String?
        @Named("streetNumber")
        public var streetNumber: String?
        public var complement: String?
        public var neighborhood: String?

        public init(streetName: String? = nil, streetNumber: String? = nil, complement: String? = nil, neighborhood: String? = nil) {
            self.streetName = streetName
            self.streetNumber = streetNumber
            self.complement = complement
            self.neighborhood = neighborhood
        }
    }
}
