import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VarianceReason: Hashable, Sendable, JSON.Coded {
        @Named("varianceType")
        public var varianceType: Amazon.`Selling Partner`.FinancesInvoices.VarianceReason.VarianceType
        @Named("defectTypes")
        public var defectTypes: [String]?

        public init(varianceType: Amazon.`Selling Partner`.FinancesInvoices.VarianceReason.VarianceType, defectTypes: [String]? = nil) {
            self.varianceType = varianceType
            self.defectTypes = defectTypes
        }
    }
}

extension Amazon.`Selling Partner`.FinancesInvoices.VarianceReason.VarianceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PQV": .pqv
            case "PPV": .ppv
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pqv: "PQV"
        case .ppv: "PPV"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FinancesInvoices.VarianceReason {
    public enum VarianceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pqv
        case ppv
        case other
        case otherValue(String)
    }
}
