public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundShipmentInfo: Hashable, Sendable, JSON.Coded {
        @Named("ShipFromAddress")
        public var shipFromAddress: Amazon.`Selling Partner`.FulfillmentInboundV0.Address
        @Named("ShipmentId")
        public var shipmentId: String?
        @Named("ShipmentName")
        public var shipmentName: String?
        @Named("DestinationFulfillmentCenterId")
        public var destinationFulfillmentCenterId: String?
        @Named("ShipmentStatus")
        public var shipmentStatus: Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentInfo.ShipmentStatus?
        @Named("LabelPrepType")
        public var labelPrepType: Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentInfo.LabelPrepType?
        @Named("AreCasesRequired")
        public var areCasesRequired: Bool?
        @Named("ConfirmedNeedByDate")
        public var confirmedNeedByDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("BoxContentsSource")
        public var boxContentsSource: Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentInfo.BoxContentsSource?
        @Named("EstimatedBoxContentsFee")
        public var estimatedBoxContentsFee: Amazon.`Selling Partner`.FulfillmentInboundV0.BoxContentsFeeDetails?

        public init(
            shipFromAddress: Amazon.`Selling Partner`.FulfillmentInboundV0.Address,
            shipmentId: String? = nil,
            shipmentName: String? = nil,
            destinationFulfillmentCenterId: String? = nil,
            shipmentStatus: Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentInfo.ShipmentStatus? = nil,
            labelPrepType: Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentInfo.LabelPrepType? = nil,
            areCasesRequired: Bool? = nil,
            confirmedNeedByDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            boxContentsSource: Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentInfo.BoxContentsSource? = nil,
            estimatedBoxContentsFee: Amazon.`Selling Partner`.FulfillmentInboundV0.BoxContentsFeeDetails? = nil
        ) {
            self.shipFromAddress = shipFromAddress
            self.shipmentId = shipmentId
            self.shipmentName = shipmentName
            self.destinationFulfillmentCenterId = destinationFulfillmentCenterId
            self.shipmentStatus = shipmentStatus
            self.labelPrepType = labelPrepType
            self.areCasesRequired = areCasesRequired
            self.confirmedNeedByDate = confirmedNeedByDate
            self.boxContentsSource = boxContentsSource
            self.estimatedBoxContentsFee = estimatedBoxContentsFee
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentInfo.ShipmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WORKING": .working
            case "SHIPPED": .shipped
            case "RECEIVING": .receiving
            case "CANCELLED": .cancelled
            case "DELETED": .deleted
            case "CLOSED": .closed
            case "ERROR": .error
            case "IN_TRANSIT": .inTransit
            case "DELIVERED": .delivered
            case "CHECKED_IN": .checkedIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .working: "WORKING"
        case .shipped: "SHIPPED"
        case .receiving: "RECEIVING"
        case .cancelled: "CANCELLED"
        case .deleted: "DELETED"
        case .closed: "CLOSED"
        case .error: "ERROR"
        case .inTransit: "IN_TRANSIT"
        case .delivered: "DELIVERED"
        case .checkedIn: "CHECKED_IN"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentInfo.LabelPrepType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_LABEL": .noLabel
            case "SELLER_LABEL": .sellerLabel
            case "AMAZON_LABEL": .amazonLabel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noLabel: "NO_LABEL"
        case .sellerLabel: "SELLER_LABEL"
        case .amazonLabel: "AMAZON_LABEL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentInfo.BoxContentsSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "FEED": .feed
            case "2D_BARCODE": ._2DBarcode
            case "INTERACTIVE": .interactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .feed: "FEED"
        case ._2DBarcode: "2D_BARCODE"
        case .interactive: "INTERACTIVE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentInfo {
    public enum ShipmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case working
        case shipped
        case receiving
        case cancelled
        case deleted
        case closed
        case error
        case inTransit
        case delivered
        case checkedIn
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentInfo {
    public enum LabelPrepType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noLabel
        case sellerLabel
        case amazonLabel
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FulfillmentInboundV0.InboundShipmentInfo {
    public enum BoxContentsSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case feed
        case _2DBarcode
        case interactive
        case other(String)
    }
}
