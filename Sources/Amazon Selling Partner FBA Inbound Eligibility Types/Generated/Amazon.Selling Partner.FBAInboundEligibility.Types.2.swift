import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FBAInboundEligibility {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemEligibilityPreview: Hashable, Sendable, JSON.Coded {
        public var asin: String
        public var program: Amazon.`Selling Partner`.FBAInboundEligibility.ItemEligibilityPreview.Program
        @Named("isEligibleForProgram")
        public var isEligibleForProgram: Bool
        @Named("marketplaceId")
        public var marketplaceId: String?
        @Named("ineligibilityReasonList")
        public var ineligibilityReasonList: [Amazon.`Selling Partner`.FBAInboundEligibility.ItemEligibilityPreview.IneligibilityReasonList]?

        public init(
            asin: String,
            program: Amazon.`Selling Partner`.FBAInboundEligibility.ItemEligibilityPreview.Program,
            isEligibleForProgram: Bool,
            marketplaceId: String? = nil,
            ineligibilityReasonList: [Amazon.`Selling Partner`.FBAInboundEligibility.ItemEligibilityPreview.IneligibilityReasonList]? = nil
        ) {
            self.asin = asin
            self.program = program
            self.isEligibleForProgram = isEligibleForProgram
            self.marketplaceId = marketplaceId
            self.ineligibilityReasonList = ineligibilityReasonList
        }
    }
}

extension Amazon.`Selling Partner`.FBAInboundEligibility.ItemEligibilityPreview.Program {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INBOUND": .inbound
            case "COMMINGLING": .commingling
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbound: "INBOUND"
        case .commingling: "COMMINGLING"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FBAInboundEligibility.ItemEligibilityPreview.IneligibilityReasonList {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FBA_INB_0004": .fbaInb0004
            case "FBA_INB_0006": .fbaInb0006
            case "FBA_INB_0007": .fbaInb0007
            case "FBA_INB_0008": .fbaInb0008
            case "FBA_INB_0009": .fbaInb0009
            case "FBA_INB_0010": .fbaInb0010
            case "FBA_INB_0011": .fbaInb0011
            case "FBA_INB_0012": .fbaInb0012
            case "FBA_INB_0013": .fbaInb0013
            case "FBA_INB_0014": .fbaInb0014
            case "FBA_INB_0015": .fbaInb0015
            case "FBA_INB_0016": .fbaInb0016
            case "FBA_INB_0017": .fbaInb0017
            case "FBA_INB_0018": .fbaInb0018
            case "FBA_INB_0019": .fbaInb0019
            case "FBA_INB_0034": .fbaInb0034
            case "FBA_INB_0035": .fbaInb0035
            case "FBA_INB_0036": .fbaInb0036
            case "FBA_INB_0037": .fbaInb0037
            case "FBA_INB_0038": .fbaInb0038
            case "FBA_INB_0050": .fbaInb0050
            case "FBA_INB_0051": .fbaInb0051
            case "FBA_INB_0053": .fbaInb0053
            case "FBA_INB_0055": .fbaInb0055
            case "FBA_INB_0056": .fbaInb0056
            case "FBA_INB_0059": .fbaInb0059
            case "FBA_INB_0065": .fbaInb0065
            case "FBA_INB_0066": .fbaInb0066
            case "FBA_INB_0067": .fbaInb0067
            case "FBA_INB_0068": .fbaInb0068
            case "FBA_INB_0095": .fbaInb0095
            case "FBA_INB_0097": .fbaInb0097
            case "FBA_INB_0098": .fbaInb0098
            case "FBA_INB_0099": .fbaInb0099
            case "FBA_INB_0100": .fbaInb0100
            case "FBA_INB_0103": .fbaInb0103
            case "FBA_INB_0104": .fbaInb0104
            case "FBA_INB_0197": .fbaInb0197
            case "FBA_INB_0342": .fbaInb0342
            case "FBA_INB_0465": .fbaInb0465
            case "UNKNOWN_INB_ERROR_CODE": .unknownInbErrorCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fbaInb0004: "FBA_INB_0004"
        case .fbaInb0006: "FBA_INB_0006"
        case .fbaInb0007: "FBA_INB_0007"
        case .fbaInb0008: "FBA_INB_0008"
        case .fbaInb0009: "FBA_INB_0009"
        case .fbaInb0010: "FBA_INB_0010"
        case .fbaInb0011: "FBA_INB_0011"
        case .fbaInb0012: "FBA_INB_0012"
        case .fbaInb0013: "FBA_INB_0013"
        case .fbaInb0014: "FBA_INB_0014"
        case .fbaInb0015: "FBA_INB_0015"
        case .fbaInb0016: "FBA_INB_0016"
        case .fbaInb0017: "FBA_INB_0017"
        case .fbaInb0018: "FBA_INB_0018"
        case .fbaInb0019: "FBA_INB_0019"
        case .fbaInb0034: "FBA_INB_0034"
        case .fbaInb0035: "FBA_INB_0035"
        case .fbaInb0036: "FBA_INB_0036"
        case .fbaInb0037: "FBA_INB_0037"
        case .fbaInb0038: "FBA_INB_0038"
        case .fbaInb0050: "FBA_INB_0050"
        case .fbaInb0051: "FBA_INB_0051"
        case .fbaInb0053: "FBA_INB_0053"
        case .fbaInb0055: "FBA_INB_0055"
        case .fbaInb0056: "FBA_INB_0056"
        case .fbaInb0059: "FBA_INB_0059"
        case .fbaInb0065: "FBA_INB_0065"
        case .fbaInb0066: "FBA_INB_0066"
        case .fbaInb0067: "FBA_INB_0067"
        case .fbaInb0068: "FBA_INB_0068"
        case .fbaInb0095: "FBA_INB_0095"
        case .fbaInb0097: "FBA_INB_0097"
        case .fbaInb0098: "FBA_INB_0098"
        case .fbaInb0099: "FBA_INB_0099"
        case .fbaInb0100: "FBA_INB_0100"
        case .fbaInb0103: "FBA_INB_0103"
        case .fbaInb0104: "FBA_INB_0104"
        case .fbaInb0197: "FBA_INB_0197"
        case .fbaInb0342: "FBA_INB_0342"
        case .fbaInb0465: "FBA_INB_0465"
        case .unknownInbErrorCode: "UNKNOWN_INB_ERROR_CODE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FBAInboundEligibility.ItemEligibilityPreview {
    public enum Program: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case commingling
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FBAInboundEligibility.ItemEligibilityPreview {
    public enum IneligibilityReasonList: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fbaInb0004
        case fbaInb0006
        case fbaInb0007
        case fbaInb0008
        case fbaInb0009
        case fbaInb0010
        case fbaInb0011
        case fbaInb0012
        case fbaInb0013
        case fbaInb0014
        case fbaInb0015
        case fbaInb0016
        case fbaInb0017
        case fbaInb0018
        case fbaInb0019
        case fbaInb0034
        case fbaInb0035
        case fbaInb0036
        case fbaInb0037
        case fbaInb0038
        case fbaInb0050
        case fbaInb0051
        case fbaInb0053
        case fbaInb0055
        case fbaInb0056
        case fbaInb0059
        case fbaInb0065
        case fbaInb0066
        case fbaInb0067
        case fbaInb0068
        case fbaInb0095
        case fbaInb0097
        case fbaInb0098
        case fbaInb0099
        case fbaInb0100
        case fbaInb0103
        case fbaInb0104
        case fbaInb0197
        case fbaInb0342
        case fbaInb0465
        case unknownInbErrorCode
        case other(String)
    }
}
