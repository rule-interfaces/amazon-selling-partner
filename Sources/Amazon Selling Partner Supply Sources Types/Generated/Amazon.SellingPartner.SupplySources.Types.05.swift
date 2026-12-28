import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupplySource: Hashable, Sendable, JSON.Coded {
        @Named("supplySourceId")
        public var supplySourceId: String?
        @Named("supplySourceCode")
        public var supplySourceCode: String?
        public var alias: String?
        public var status: Amazon.SellingPartner.SupplySources.SupplySource.Status?
        public var address: Amazon.SellingPartner.SupplySources.Address?
        public var configuration: Amazon.SellingPartner.SupplySources.SupplySourceConfiguration?
        public var capabilities: Amazon.SellingPartner.SupplySources.SupplySourceCapabilities?
        @Named("createdAt")
        public var createdAt: String?
        @Named("updatedAt")
        public var updatedAt: String?

        @inline(never)
        public init(
            supplySourceId: String? = nil,
            supplySourceCode: String? = nil,
            alias: String? = nil,
            status: Amazon.SellingPartner.SupplySources.SupplySource.Status? = nil,
            address: Amazon.SellingPartner.SupplySources.Address? = nil,
            configuration: Amazon.SellingPartner.SupplySources.SupplySourceConfiguration? = nil,
            capabilities: Amazon.SellingPartner.SupplySources.SupplySourceCapabilities? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil
        ) {
            self.supplySourceId = supplySourceId
            self.supplySourceCode = supplySourceCode
            self.alias = alias
            self.status = status
            self.address = address
            self.configuration = configuration
            self.capabilities = capabilities
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Amazon.SellingPartner.SupplySources.SupplySource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Inactive": .inactive
            case "Archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .inactive: "Inactive"
        case .archived: "Archived"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.SupplySources.SupplySource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case archived
        case other(String)
    }
}
