public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItemType: Hashable, Sendable, JSON.Coded {
        public var classifications: [Amazon.SellingPartner.ActionPlans.ActionItemType.Classifications]
        public var definition: Amazon.SellingPartner.ActionPlans.ActionItemTypeDefinition

        public init(classifications: [Amazon.SellingPartner.ActionPlans.ActionItemType.Classifications], definition: Amazon.SellingPartner.ActionPlans.ActionItemTypeDefinition) {
            self.classifications = classifications
            self.definition = definition
        }
    }
}

extension Amazon.SellingPartner.ActionPlans.ActionItemType.Classifications {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ISSUE": .issue
            case "TASK": .task
            case "RECOMMENDATION": .recommendation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issue: "ISSUE"
        case .task: "TASK"
        case .recommendation: "RECOMMENDATION"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.ActionPlans.ActionItemType {
    public enum Classifications: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issue
        case task
        case recommendation
        case other(String)
    }
}
