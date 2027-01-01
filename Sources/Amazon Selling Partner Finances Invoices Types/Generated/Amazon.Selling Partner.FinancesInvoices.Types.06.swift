import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartnerMetadata: Hashable, Sendable, JSON.Coded {
        @Named("partnerId")
        public var partnerId: String
        @Named("partnerType")
        public var partnerType: Amazon.`Selling Partner`.FinancesInvoices.PartnerMetadata.PartnerType
        @Named("partnerEntities")
        public var partnerEntities: [String]?
        @Named("partnerName")
        public var partnerName: String?
        @Named("partnerAddress")
        public var partnerAddress: String?
        @Named("taxRegistrationNumber")
        public var taxRegistrationNumber: String?

        public init(
            partnerId: String,
            partnerType: Amazon.`Selling Partner`.FinancesInvoices.PartnerMetadata.PartnerType,
            partnerEntities: [String]? = nil,
            partnerName: String? = nil,
            partnerAddress: String? = nil,
            taxRegistrationNumber: String? = nil
        ) {
            self.partnerId = partnerId
            self.partnerType = partnerType
            self.partnerEntities = partnerEntities
            self.partnerName = partnerName
            self.partnerAddress = partnerAddress
            self.taxRegistrationNumber = taxRegistrationNumber
        }
    }
}

extension Amazon.`Selling Partner`.FinancesInvoices.PartnerMetadata.PartnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SELLER": .seller
            case "VENDOR": .vendor
            case "AMAZON": .amazon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .seller: "SELLER"
        case .vendor: "VENDOR"
        case .amazon: "AMAZON"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FinancesInvoices.PartnerMetadata {
    public enum PartnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case seller
        case vendor
        case amazon
        case other(String)
    }
}
