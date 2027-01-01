import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrepInstruction: Hashable, Sendable, JSON.Coded {
        @Named("prepOwner")
        public var prepOwner: Amazon.`Selling Partner`.WarehousingAndDistribution.PrepInstruction.PrepOwner?
        @Named("prepType")
        public var prepType: String?

        public init(prepOwner: Amazon.`Selling Partner`.WarehousingAndDistribution.PrepInstruction.PrepOwner? = nil, prepType: String? = nil) {
            self.prepOwner = prepOwner
            self.prepType = prepType
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.PrepInstruction.PrepOwner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON": .amazon
            case "SELF": .`self`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazon: "AMAZON"
        case .`self`: "SELF"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.PrepInstruction {
    public enum PrepOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case `self`
        case other(String)
    }
}
