public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Impact: Hashable, Sendable, JSON.Coded {
        public var classifications: [Amazon.`Selling Partner`.ActionItems.Impact.Classifications]
        public var definition: Amazon.`Selling Partner`.ActionItems.ImpactDefinitionRef
        public var description: Amazon.`Selling Partner`.ActionItems.LocalizedText?
        public var estimates: [Amazon.`Selling Partner`.ActionItems.Estimate]?

        public init(
            classifications: [Amazon.`Selling Partner`.ActionItems.Impact.Classifications],
            definition: Amazon.`Selling Partner`.ActionItems.ImpactDefinitionRef,
            description: Amazon.`Selling Partner`.ActionItems.LocalizedText? = nil,
            estimates: [Amazon.`Selling Partner`.ActionItems.Estimate]? = nil
        ) {
            self.classifications = classifications
            self.definition = definition
            self.description = description
            self.estimates = estimates
        }
    }
}

extension Amazon.`Selling Partner`.ActionItems.Impact.Classifications {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COST": .cost
            case "BENEFIT": .benefit
            case "ENFORCEMENT": .enforcement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cost: "COST"
        case .benefit: "BENEFIT"
        case .enforcement: "ENFORCEMENT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ActionItems.Impact {
    public enum Classifications: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cost
        case benefit
        case enforcement
        case other(String)
    }
}
