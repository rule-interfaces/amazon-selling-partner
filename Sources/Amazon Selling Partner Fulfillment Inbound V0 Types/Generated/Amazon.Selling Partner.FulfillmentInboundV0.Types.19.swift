import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrepDetails: Hashable, Sendable, JSON.Coded {
        @Named("PrepInstruction")
        public var prepInstruction: Amazon.`Selling Partner`.FulfillmentInboundV0.PrepDetails.PrepInstruction
        @Named("PrepOwner")
        public var prepOwner: Amazon.`Selling Partner`.FulfillmentInboundV0.PrepDetails.PrepOwner

        public init(prepInstruction: Amazon.`Selling Partner`.FulfillmentInboundV0.PrepDetails.PrepInstruction, prepOwner: Amazon.`Selling Partner`.FulfillmentInboundV0.PrepDetails.PrepOwner) {
            self.prepInstruction = prepInstruction
            self.prepOwner = prepOwner
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.PrepDetails.PrepInstruction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Polybagging": .polybagging
            case "BubbleWrapping": .bubbleWrapping
            case "Taping": .taping
            case "BlackShrinkWrapping": .blackShrinkWrapping
            case "Labeling": .labeling
            case "HangGarment": .hangGarment
            case "SetCreation": .setCreation
            case "Boxing": .boxing
            case "RemoveFromHanger": .removeFromHanger
            case "Debundle": .debundle
            case "SuffocationStickering": .suffocationStickering
            case "CapSealing": .capSealing
            case "SetStickering": .setStickering
            case "BlankStickering": .blankStickering
            case "ShipsInProductPackaging": .shipsInProductPackaging
            case "NoPrep": .noPrep
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .polybagging: "Polybagging"
        case .bubbleWrapping: "BubbleWrapping"
        case .taping: "Taping"
        case .blackShrinkWrapping: "BlackShrinkWrapping"
        case .labeling: "Labeling"
        case .hangGarment: "HangGarment"
        case .setCreation: "SetCreation"
        case .boxing: "Boxing"
        case .removeFromHanger: "RemoveFromHanger"
        case .debundle: "Debundle"
        case .suffocationStickering: "SuffocationStickering"
        case .capSealing: "CapSealing"
        case .setStickering: "SetStickering"
        case .blankStickering: "BlankStickering"
        case .shipsInProductPackaging: "ShipsInProductPackaging"
        case .noPrep: "NoPrep"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.PrepDetails.PrepOwner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMAZON": .amazon
            case "SELLER": .seller
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazon: "AMAZON"
        case .seller: "SELLER"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.PrepDetails {
    public enum PrepInstruction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case polybagging
        case bubbleWrapping
        case taping
        case blackShrinkWrapping
        case labeling
        case hangGarment
        case setCreation
        case boxing
        case removeFromHanger
        case debundle
        case suffocationStickering
        case capSealing
        case setStickering
        case blankStickering
        case shipsInProductPackaging
        case noPrep
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.PrepDetails {
    public enum PrepOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazon
        case seller
        case other(String)
    }
}
