public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnItem: Hashable, Sendable, JSON.Coded {
        @Named("sellerReturnItemId")
        public var sellerReturnItemId: String
        @Named("sellerFulfillmentOrderItemId")
        public var sellerFulfillmentOrderItemId: String
        @Named("amazonShipmentId")
        public var amazonShipmentId: String
        public var status: Amazon.`Selling Partner`.FulfillmentOutboundV2020.ReturnItem.Status
        @Named("statusChangedDate")
        public var statusChangedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("sellerReturnReasonCode")
        public var sellerReturnReasonCode: String?
        @Named("returnComment")
        public var returnComment: String?
        @Named("amazonReturnReasonCode")
        public var amazonReturnReasonCode: String?
        @Named("returnAuthorizationId")
        public var returnAuthorizationId: String?
        @Named("returnReceivedCondition")
        public var returnReceivedCondition: Amazon.`Selling Partner`.FulfillmentOutboundV2020.ReturnItem.ReturnReceivedCondition?
        @Named("fulfillmentCenterId")
        public var fulfillmentCenterId: String?

        public init(
            sellerReturnItemId: String,
            sellerFulfillmentOrderItemId: String,
            amazonShipmentId: String,
            status: Amazon.`Selling Partner`.FulfillmentOutboundV2020.ReturnItem.Status,
            statusChangedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sellerReturnReasonCode: String? = nil,
            returnComment: String? = nil,
            amazonReturnReasonCode: String? = nil,
            returnAuthorizationId: String? = nil,
            returnReceivedCondition: Amazon.`Selling Partner`.FulfillmentOutboundV2020.ReturnItem.ReturnReceivedCondition? = nil,
            fulfillmentCenterId: String? = nil
        ) {
            self.sellerReturnItemId = sellerReturnItemId
            self.sellerFulfillmentOrderItemId = sellerFulfillmentOrderItemId
            self.amazonShipmentId = amazonShipmentId
            self.status = status
            self.statusChangedDate = statusChangedDate
            self.sellerReturnReasonCode = sellerReturnReasonCode
            self.returnComment = returnComment
            self.amazonReturnReasonCode = amazonReturnReasonCode
            self.returnAuthorizationId = returnAuthorizationId
            self.returnReceivedCondition = returnReceivedCondition
            self.fulfillmentCenterId = fulfillmentCenterId
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.ReturnItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "New": .new
            case "Processed": .processed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "New"
        case .processed: "Processed"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.ReturnItem.ReturnReceivedCondition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Sellable": .sellable
            case "Defective": .defective
            case "CustomerDamaged": .customerDamaged
            case "CarrierDamaged": .carrierDamaged
            case "FulfillerDamaged": .fulfillerDamaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sellable: "Sellable"
        case .defective: "Defective"
        case .customerDamaged: "CustomerDamaged"
        case .carrierDamaged: "CarrierDamaged"
        case .fulfillerDamaged: "FulfillerDamaged"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.ReturnItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case processed
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.ReturnItem {
    public enum ReturnReceivedCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sellable
        case defective
        case customerDamaged
        case carrierDamaged
        case fulfillerDamaged
        case other(String)
    }
}
