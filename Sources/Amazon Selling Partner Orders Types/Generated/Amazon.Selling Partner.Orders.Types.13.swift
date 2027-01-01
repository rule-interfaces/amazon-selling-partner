import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderFulfillment: Hashable, Sendable, JSON.Coded {
        @Named("fulfillmentStatus")
        public var fulfillmentStatus: Amazon.`Selling Partner`.Orders.OrderFulfillment.FulfillmentStatus
        @Named("fulfilledBy")
        public var fulfilledBy: String?
        @Named("fulfillmentServiceLevel")
        public var fulfillmentServiceLevel: String?
        @Named("shipByWindow")
        public var shipByWindow: Amazon.`Selling Partner`.Orders.DateTimeRange?
        @Named("deliverByWindow")
        public var deliverByWindow: Amazon.`Selling Partner`.Orders.DateTimeRange?
        @Named("labelPrintingWindow")
        public var labelPrintingWindow: Amazon.`Selling Partner`.Orders.DateTimeRange?
        @Named("promiseCalculationInputs")
        public var promiseCalculationInputs: Amazon.`Selling Partner`.Orders.PromiseCalculationInputs?

        public init(
            fulfillmentStatus: Amazon.`Selling Partner`.Orders.OrderFulfillment.FulfillmentStatus,
            fulfilledBy: String? = nil,
            fulfillmentServiceLevel: String? = nil,
            shipByWindow: Amazon.`Selling Partner`.Orders.DateTimeRange? = nil,
            deliverByWindow: Amazon.`Selling Partner`.Orders.DateTimeRange? = nil,
            labelPrintingWindow: Amazon.`Selling Partner`.Orders.DateTimeRange? = nil,
            promiseCalculationInputs: Amazon.`Selling Partner`.Orders.PromiseCalculationInputs? = nil
        ) {
            self.fulfillmentStatus = fulfillmentStatus
            self.fulfilledBy = fulfilledBy
            self.fulfillmentServiceLevel = fulfillmentServiceLevel
            self.shipByWindow = shipByWindow
            self.deliverByWindow = deliverByWindow
            self.labelPrintingWindow = labelPrintingWindow
            self.promiseCalculationInputs = promiseCalculationInputs
        }
    }
}

extension Amazon.`Selling Partner`.Orders.OrderFulfillment.FulfillmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING_AVAILABILITY": .pendingAvailability
            case "PENDING": .pending
            case "UNSHIPPED": .unshipped
            case "PARTIALLY_SHIPPED": .partiallyShipped
            case "SHIPPED": .shipped
            case "CANCELLED": .cancelled
            case "UNFULFILLABLE": .unfulfillable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingAvailability: "PENDING_AVAILABILITY"
        case .pending: "PENDING"
        case .unshipped: "UNSHIPPED"
        case .partiallyShipped: "PARTIALLY_SHIPPED"
        case .shipped: "SHIPPED"
        case .cancelled: "CANCELLED"
        case .unfulfillable: "UNFULFILLABLE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Orders.OrderFulfillment {
    public enum FulfillmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingAvailability
        case pending
        case unshipped
        case partiallyShipped
        case shipped
        case cancelled
        case unfulfillable
        case other(String)
    }
}
