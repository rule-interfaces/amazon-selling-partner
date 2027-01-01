import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderPreFulfillment: Hashable, Sendable, JSON.Coded {
        @Named("preFulfillmentStatus")
        public var preFulfillmentStatus: Amazon.`Selling Partner`.Orders.OrderPreFulfillment.PreFulfillmentStatus

        public init(preFulfillmentStatus: Amazon.`Selling Partner`.Orders.OrderPreFulfillment.PreFulfillmentStatus) {
            self.preFulfillmentStatus = preFulfillmentStatus
        }
    }
}

extension Amazon.`Selling Partner`.Orders.OrderPreFulfillment.PreFulfillmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "AWAITING_SELLER_ACTION": .awaitingSellerAction
            case "ACKNOWLEDGED": .acknowledged
            case "MODIFICATION_LOCKED": .modificationLocked
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .awaitingSellerAction: "AWAITING_SELLER_ACTION"
        case .acknowledged: "ACKNOWLEDGED"
        case .modificationLocked: "MODIFICATION_LOCKED"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Orders.OrderPreFulfillment {
    public enum PreFulfillmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case awaitingSellerAction
        case acknowledged
        case modificationLocked
        case rejected
        case other(String)
    }
}
