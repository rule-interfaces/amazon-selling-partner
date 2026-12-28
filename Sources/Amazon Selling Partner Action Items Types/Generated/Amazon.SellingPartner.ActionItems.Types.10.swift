public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Impact: Hashable, Sendable, JSON.Coded {
        public var classifications: [Amazon.SellingPartner.ActionItems.Impact.Classifications]
        public var definition: Amazon.SellingPartner.ActionItems.ImpactDefinitionRef
        public var description: Amazon.SellingPartner.ActionItems.LocalizedText?
        public var estimates: [Amazon.SellingPartner.ActionItems.Estimate]?

        public init(
            classifications: [Amazon.SellingPartner.ActionItems.Impact.Classifications],
            definition: Amazon.SellingPartner.ActionItems.ImpactDefinitionRef,
            description: Amazon.SellingPartner.ActionItems.LocalizedText? = nil,
            estimates: [Amazon.SellingPartner.ActionItems.Estimate]? = nil
        ) {
            self.classifications = classifications
            self.definition = definition
            self.description = description
            self.estimates = estimates
        }
    }
}

extension Amazon.SellingPartner.ActionItems.Impact.Classifications {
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

extension Amazon.SellingPartner.ActionItems.Impact {
    public enum Classifications: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cost
        case benefit
        case enforcement
        case other(String)
    }
}
