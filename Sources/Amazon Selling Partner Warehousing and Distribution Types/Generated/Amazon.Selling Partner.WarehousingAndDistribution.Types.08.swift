import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentLabelPageTypes: Hashable, Sendable, JSON.Coded {
        @Named("labelStatus")
        public var labelStatus: Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabelPageTypes.LabelStatus
        @Named("pageTypes")
        public var pageTypes: [Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabelPageTypes.PageTypes]?

        public init(
            labelStatus: Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabelPageTypes.LabelStatus,
            pageTypes: [Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabelPageTypes.PageTypes]? = nil
        ) {
            self.labelStatus = labelStatus
            self.pageTypes = pageTypes
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabelPageTypes.LabelStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GENERATING": .generating
            case "GENERATED": .generated
            case "GENERATION_FAILED": .generationFailed
            case "NOT_READY": .notReady
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generating: "GENERATING"
        case .generated: "GENERATED"
        case .generationFailed: "GENERATION_FAILED"
        case .notReady: "NOT_READY"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabelPageTypes.PageTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PLAIN_PAPER": .plainPaper
            case "LETTER_PCP_FULFILLMENTLABEL": .letterPcpFulfillmentlabel
            case "LETTER_2_HORIZONTAL": .letter2Horizontal
            case "LETTER_2": .letter2
            case "THERMAL_NO_CARRIER_ROTATION": .thermalNoCarrierRotation
            case "THERMAL": .thermal
            case "A4_PAPER": .a4Paper
            case "A4_2_HORIZONTAL": .a42Horizontal
            case "THERMAL_SQUARE_10CM": .thermalSquare10Cm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plainPaper: "PLAIN_PAPER"
        case .letterPcpFulfillmentlabel: "LETTER_PCP_FULFILLMENTLABEL"
        case .letter2Horizontal: "LETTER_2_HORIZONTAL"
        case .letter2: "LETTER_2"
        case .thermalNoCarrierRotation: "THERMAL_NO_CARRIER_ROTATION"
        case .thermal: "THERMAL"
        case .a4Paper: "A4_PAPER"
        case .a42Horizontal: "A4_2_HORIZONTAL"
        case .thermalSquare10Cm: "THERMAL_SQUARE_10CM"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabelPageTypes {
    public enum LabelStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generating
        case generated
        case generationFailed
        case notReady
        case other(String)
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabelPageTypes {
    public enum PageTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plainPaper
        case letterPcpFulfillmentlabel
        case letter2Horizontal
        case letter2
        case thermalNoCarrierRotation
        case thermal
        case a4Paper
        case a42Horizontal
        case thermalSquare10Cm
        case other(String)
    }
}
