import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DismissalReason: Hashable, Sendable, JSON.Coded {
        @Named("reasonTypes")
        public var reasonTypes: [Amazon.`Selling Partner`.ActionItems.DismissalReason.ReasonTypes]

        public init(reasonTypes: [Amazon.`Selling Partner`.ActionItems.DismissalReason.ReasonTypes]) {
            self.reasonTypes = reasonTypes
        }
    }
}

extension Amazon.`Selling Partner`.ActionItems.DismissalReason.ReasonTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_APPLICABLE": .notApplicable
            case "NOT_INTERESTED": .notInterested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notApplicable: "NOT_APPLICABLE"
        case .notInterested: "NOT_INTERESTED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ActionItems.DismissalReason {
    public enum ReasonTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notApplicable
        case notInterested
        case other(String)
    }
}
