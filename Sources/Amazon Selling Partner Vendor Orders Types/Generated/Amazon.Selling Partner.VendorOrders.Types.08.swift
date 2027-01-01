import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("purchaseOrderState")
        public var purchaseOrderState: Amazon.`Selling Partner`.VendorOrders.Order.PurchaseOrderState?
        @Named("orderDetails")
        public var orderDetails: Amazon.`Selling Partner`.VendorOrders.OrderDetails?

        @inline(never)
        public init(
            purchaseOrderNumber: String,
            purchaseOrderState: Amazon.`Selling Partner`.VendorOrders.Order.PurchaseOrderState? = nil,
            orderDetails: Amazon.`Selling Partner`.VendorOrders.OrderDetails? = nil
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.purchaseOrderState = purchaseOrderState
            self.orderDetails = orderDetails
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.Order.PurchaseOrderState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "New": .new
            case "Acknowledged": .acknowledged
            case "Closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "New"
        case .acknowledged: "Acknowledged"
        case .closed: "Closed"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.Order {
    public enum PurchaseOrderState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case acknowledged
        case closed
        case other(String)
    }
}
