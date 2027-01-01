import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SKUPrepInstructions: Hashable, Sendable, JSON.Coded {
        @Named("SellerSKU")
        public var sellerSku: String?
        @Named("ASIN")
        public var asin: String?
        @Named("BarcodeInstruction")
        public var barcodeInstruction: Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions.BarcodeInstruction?
        @Named("PrepGuidance")
        public var prepGuidance: Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions.PrepGuidance?
        @Named("PrepInstructionList")
        public var prepInstructionList: [Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions.PrepInstructionList]?
        @Named("AmazonPrepFeesDetailsList")
        public var amazonPrepFeesDetailsList: [Amazon.`Selling Partner`.FulfillmentInboundV0.AmazonPrepFeesDetails]?

        public init(
            sellerSku: String? = nil,
            asin: String? = nil,
            barcodeInstruction: Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions.BarcodeInstruction? = nil,
            prepGuidance: Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions.PrepGuidance? = nil,
            prepInstructionList: [Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions.PrepInstructionList]? = nil,
            amazonPrepFeesDetailsList: [Amazon.`Selling Partner`.FulfillmentInboundV0.AmazonPrepFeesDetails]? = nil
        ) {
            self.sellerSku = sellerSku
            self.asin = asin
            self.barcodeInstruction = barcodeInstruction
            self.prepGuidance = prepGuidance
            self.prepInstructionList = prepInstructionList
            self.amazonPrepFeesDetailsList = amazonPrepFeesDetailsList
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions.BarcodeInstruction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RequiresFNSKULabel": .requiresFnskuLabel
            case "CanUseOriginalBarcode": .canUseOriginalBarcode
            case "MustProvideSellerSKU": .mustProvideSellerSku
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requiresFnskuLabel: "RequiresFNSKULabel"
        case .canUseOriginalBarcode: "CanUseOriginalBarcode"
        case .mustProvideSellerSku: "MustProvideSellerSKU"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions.PrepGuidance {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ConsultHelpDocuments": .consultHelpDocuments
            case "NoAdditionalPrepRequired": .noAdditionalPrepRequired
            case "SeePrepInstructionsList": .seePrepInstructionsList
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .consultHelpDocuments: "ConsultHelpDocuments"
        case .noAdditionalPrepRequired: "NoAdditionalPrepRequired"
        case .seePrepInstructionsList: "SeePrepInstructionsList"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions.PrepInstructionList {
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

extension Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions {
    public enum BarcodeInstruction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requiresFnskuLabel
        case canUseOriginalBarcode
        case mustProvideSellerSku
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions {
    public enum PrepGuidance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consultHelpDocuments
        case noAdditionalPrepRequired
        case seePrepInstructionsList
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.SKUPrepInstructions {
    public enum PrepInstructionList: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
