import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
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
        @Named("PostalCode")
        public var postalCode: String?
        @Named("CountryCode")
        public var countryCode: String?
        @Named("Phone")
        public var phone: String?
        @Named("AddressType")
        public var addressType: Amazon.`Selling Partner`.ShipmentInvoicing.Address.AddressType?

        public init(
            name: String? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            city: String? = nil,
            county: String? = nil,
            district: String? = nil,
            stateOrRegion: String? = nil,
            postalCode: String? = nil,
            countryCode: String? = nil,
            phone: String? = nil,
            addressType: Amazon.`Selling Partner`.ShipmentInvoicing.Address.AddressType? = nil
        ) {
            self.name = name
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.city = city
            self.county = county
            self.district = district
            self.stateOrRegion = stateOrRegion
            self.postalCode = postalCode
            self.countryCode = countryCode
            self.phone = phone
            self.addressType = addressType
        }
    }
}

extension Amazon.`Selling Partner`.ShipmentInvoicing.Address.AddressType {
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

extension Amazon.`Selling Partner`.ShipmentInvoicing.Address {
    public enum AddressType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case residential
        case commercial
        case other(String)
    }
}
