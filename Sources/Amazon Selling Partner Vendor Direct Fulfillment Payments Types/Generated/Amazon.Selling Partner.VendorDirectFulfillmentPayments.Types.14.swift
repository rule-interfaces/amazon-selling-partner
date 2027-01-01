import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalPartyIdentification: Hashable, Sendable, JSON.Coded {
        @Named("identificationType")
        public var identificationType: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AdditionalPartyIdentification.IdentificationType
        @Named("identificationNumber")
        public var identificationNumber: String

        public init(identificationType: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AdditionalPartyIdentification.IdentificationType, identificationNumber: String) {
            self.identificationType = identificationType
            self.identificationNumber = identificationNumber
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AdditionalPartyIdentification.IdentificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FR_SIREN": .frSiren
            case "DE_WIDNR": .deWidnr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .frSiren: "FR_SIREN"
        case .deWidnr: "DE_WIDNR"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.AdditionalPartyIdentification {
    public enum IdentificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case frSiren
        case deWidnr
        case other(String)
    }
}
