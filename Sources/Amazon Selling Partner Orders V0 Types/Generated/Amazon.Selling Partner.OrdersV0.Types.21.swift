import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("CompanyName")
        public var companyName: String?
        @Named("AddressLine1")
        public var addressLine1: String?
        @Named("AddressLine2")
        public var addressLine2: String?
        @Named("AddressLine3")
        public var addressLine3: String?
        @Named("City")
        public var city: String?
        @Named("County")
        public var county: String?
        @Named("District")
        public var district: String?
        @Named("StateOrRegion")
        public var stateOrRegion: String?
        @Named("Municipality")
        public var municipality: String?
        @Named("PostalCode")
        public var postalCode: String?
        @Named("CountryCode")
        public var countryCode: String?
        @Named("Phone")
        public var phone: String?
        @Named("ExtendedFields")
        public var extendedFields: Amazon.`Selling Partner`.OrdersV0.AddressExtendedFields?
        @Named("AddressType")
        public var addressType: Amazon.`Selling Partner`.OrdersV0.Address.AddressType?

        public init(
            name: String? = nil,
            companyName: String? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            city: String? = nil,
            county: String? = nil,
            district: String? = nil,
            stateOrRegion: String? = nil,
            municipality: String? = nil,
            postalCode: String? = nil,
            countryCode: String? = nil,
            phone: String? = nil,
            extendedFields: Amazon.`Selling Partner`.OrdersV0.AddressExtendedFields? = nil,
            addressType: Amazon.`Selling Partner`.OrdersV0.Address.AddressType? = nil
        ) {
            self.name = name
            self.companyName = companyName
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.city = city
            self.county = county
            self.district = district
            self.stateOrRegion = stateOrRegion
            self.municipality = municipality
            self.postalCode = postalCode
            self.countryCode = countryCode
            self.phone = phone
            self.extendedFields = extendedFields
            self.addressType = addressType
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Address.AddressType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Residential": .residential
            case "Commercial": .commercial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .residential: "Residential"
        case .commercial: "Commercial"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.Address {
    public enum AddressType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case residential
        case commercial
        case other(String)
    }
}
