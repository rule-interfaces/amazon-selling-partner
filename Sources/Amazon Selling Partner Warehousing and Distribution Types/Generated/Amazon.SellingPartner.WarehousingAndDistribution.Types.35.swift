import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrepDetails: Hashable, Sendable, JSON.Coded {
        @Named("labelOwner")
        public var labelOwner: Amazon.SellingPartner.WarehousingAndDistribution.PrepDetails.LabelOwner?
        @Named("prepCategory")
        public var prepCategory: Amazon.SellingPartner.WarehousingAndDistribution.PrepDetails.PrepCategory?
        @Named("prepInstructions")
        public var prepInstructions: [Amazon.SellingPartner.WarehousingAndDistribution.PrepInstruction]?
        @Named("prepOwner")
        public var prepOwner: Amazon.SellingPartner.WarehousingAndDistribution.PrepDetails.PrepOwner?

        public init(
            labelOwner: Amazon.SellingPartner.WarehousingAndDistribution.PrepDetails.LabelOwner? = nil,
            prepCategory: Amazon.SellingPartner.WarehousingAndDistribution.PrepDetails.PrepCategory? = nil,
            prepInstructions: [Amazon.SellingPartner.WarehousingAndDistribution.PrepInstruction]? = nil,
            prepOwner: Amazon.SellingPartner.WarehousingAndDistribution.PrepDetails.PrepOwner? = nil
        ) {
            self.labelOwner = labelOwner
            self.prepCategory = prepCategory
            self.prepInstructions = prepInstructions
            self.prepOwner = prepOwner
        }
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.PrepDetails.LabelOwner {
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

extension Amazon.SellingPartner.WarehousingAndDistribution.PrepDetails.PrepCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADULT": .adult
            case "BABY": .baby
            case "FC_PROVIDED": .fcProvided
            case "FRAGILE": .fragile
            case "GRANULAR": .granular
            case "HANGER": .hanger
            case "LIQUID": .liquid
            case "PERFORATED": .perforated
            case "SET": .set
            case "SHARP": .sharp
            case "SMALL": .small
            case "TEXTILE": .textile
            case "NO_PREP": .noPrep
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adult: "ADULT"
        case .baby: "BABY"
        case .fcProvided: "FC_PROVIDED"
        case .fragile: "FRAGILE"
        case .granular: "GRANULAR"
        case .hanger: "HANGER"
        case .liquid: "LIQUID"
        case .perforated: "PERFORATED"
        case .set: "SET"
        case .sharp: "SHARP"
        case .small: "SMALL"
        case .textile: "TEXTILE"
        case .noPrep: "NO_PREP"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.PrepDetails.PrepOwner {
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

extension Amazon.SellingPartner.WarehousingAndDistribution.PrepDetails {
    public enum LabelOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case `self`
        case other(String)
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.PrepDetails {
    public enum PrepCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adult
        case baby
        case fcProvided
        case fragile
        case granular
        case hanger
        case liquid
        case perforated
        case set
        case sharp
        case small
        case textile
        case noPrep
        case unknown
        case other(String)
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.PrepDetails {
    public enum PrepOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case `self`
        case other(String)
    }
}
