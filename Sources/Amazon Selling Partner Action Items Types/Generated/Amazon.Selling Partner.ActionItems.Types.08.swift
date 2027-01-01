public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItemType: Hashable, Sendable, JSON.Coded {
        public var classifications: [Amazon.`Selling Partner`.ActionItems.ActionItemType.Classifications]
        public var definition: Amazon.`Selling Partner`.ActionItems.ActionItemTypeDefinition

        public init(classifications: [Amazon.`Selling Partner`.ActionItems.ActionItemType.Classifications], definition: Amazon.`Selling Partner`.ActionItems.ActionItemTypeDefinition) {
            self.classifications = classifications
            self.definition = definition
        }
    }
}

extension Amazon.`Selling Partner`.ActionItems.ActionItemType.Classifications {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ISSUE": .issue
            case "RECOMMENDATION": .recommendation
            case "TASK": .task
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issue: "ISSUE"
        case .recommendation: "RECOMMENDATION"
        case .task: "TASK"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ActionItems.ActionItemType {
    public enum Classifications: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issue
        case recommendation
        case task
        case other(String)
    }
}
