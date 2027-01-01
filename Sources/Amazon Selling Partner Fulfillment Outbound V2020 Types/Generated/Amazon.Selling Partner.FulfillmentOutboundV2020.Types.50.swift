public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentShipment: Hashable, Sendable, JSON.Coded {
        @Named("amazonShipmentId")
        public var amazonShipmentId: String
        @Named("fulfillmentCenterId")
        public var fulfillmentCenterId: String
        @Named("fulfillmentShipmentStatus")
        public var fulfillmentShipmentStatus: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentShipment.FulfillmentShipmentStatus
        @Named("fulfillmentShipmentItem")
        public var fulfillmentShipmentItem: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentShipmentItem]
        @Named("shippingDate")
        public var shippingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("estimatedArrivalDate")
        public var estimatedArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shippingNotes")
        public var shippingNotes: [String]?
        @Named("fulfillmentShipmentPackage")
        public var fulfillmentShipmentPackage: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentShipmentPackage]?

        public init(
            amazonShipmentId: String,
            fulfillmentCenterId: String,
            fulfillmentShipmentStatus: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentShipment.FulfillmentShipmentStatus,
            fulfillmentShipmentItem: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentShipmentItem],
            shippingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            estimatedArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shippingNotes: [String]? = nil,
            fulfillmentShipmentPackage: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentShipmentPackage]? = nil
        ) {
            self.amazonShipmentId = amazonShipmentId
            self.fulfillmentCenterId = fulfillmentCenterId
            self.fulfillmentShipmentStatus = fulfillmentShipmentStatus
            self.fulfillmentShipmentItem = fulfillmentShipmentItem
            self.shippingDate = shippingDate
            self.estimatedArrivalDate = estimatedArrivalDate
            self.shippingNotes = shippingNotes
            self.fulfillmentShipmentPackage = fulfillmentShipmentPackage
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentShipment.FulfillmentShipmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SHIPPED": .shipped
            case "CANCELLED_BY_FULFILLER": .cancelledByFulfiller
            case "CANCELLED_BY_SELLER": .cancelledBySeller
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .shipped: "SHIPPED"
        case .cancelledByFulfiller: "CANCELLED_BY_FULFILLER"
        case .cancelledBySeller: "CANCELLED_BY_SELLER"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentShipment {
    public enum FulfillmentShipmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case shipped
        case cancelledByFulfiller
        case cancelledBySeller
        case other(String)
    }
}
