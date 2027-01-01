import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerIdentification: Hashable, Sendable, JSON.Coded {
        @Named("containerIdentificationType")
        public var containerIdentificationType: Amazon.`Selling Partner`.VendorShipments.ContainerIdentification.ContainerIdentificationType
        @Named("containerIdentificationNumber")
        public var containerIdentificationNumber: String

        public init(containerIdentificationType: Amazon.`Selling Partner`.VendorShipments.ContainerIdentification.ContainerIdentificationType, containerIdentificationNumber: String) {
            self.containerIdentificationType = containerIdentificationType
            self.containerIdentificationNumber = containerIdentificationNumber
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.ContainerIdentification.ContainerIdentificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SSCC": .sscc
            case "AMZNCC": .amzncc
            case "GTIN": .gtin
            case "BPS": .bps
            case "CID": .cid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sscc: "SSCC"
        case .amzncc: "AMZNCC"
        case .gtin: "GTIN"
        case .bps: "BPS"
        case .cid: "CID"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorShipments.ContainerIdentification {
    public enum ContainerIdentificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sscc
        case amzncc
        case gtin
        case bps
        case cid
        case other(String)
    }
}
