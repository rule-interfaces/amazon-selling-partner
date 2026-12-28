import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociatedItem: Hashable, Sendable, JSON.Coded {
        public var asin: String?
        public var title: String?
        public var quantity: Int64?
        @Named("orderId")
        public var orderId: String?
        @Named("itemStatus")
        public var itemStatus: Amazon.SellingPartner.Services.AssociatedItem.ItemStatus?
        @Named("brandName")
        public var brandName: String?
        @Named("itemDelivery")
        public var itemDelivery: Amazon.SellingPartner.Services.ItemDelivery?
        @Named("linkedAssets")
        public var linkedAssets: [Amazon.SellingPartner.Services.LinkedAsset]?

        public init(
            asin: String? = nil,
            title: String? = nil,
            quantity: Int64? = nil,
            orderId: String? = nil,
            itemStatus: Amazon.SellingPartner.Services.AssociatedItem.ItemStatus? = nil,
            brandName: String? = nil,
            itemDelivery: Amazon.SellingPartner.Services.ItemDelivery? = nil,
            linkedAssets: [Amazon.SellingPartner.Services.LinkedAsset]? = nil
        ) {
            self.asin = asin
            self.title = title
            self.quantity = quantity
            self.orderId = orderId
            self.itemStatus = itemStatus
            self.brandName = brandName
            self.itemDelivery = itemDelivery
            self.linkedAssets = linkedAssets
        }
    }
}

extension Amazon.SellingPartner.Services.AssociatedItem.ItemStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "CANCELLED": .cancelled
            case "SHIPPED": .shipped
            case "DELIVERED": .delivered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .cancelled: "CANCELLED"
        case .shipped: "SHIPPED"
        case .delivered: "DELIVERED"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Services.AssociatedItem {
    public enum ItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case cancelled
        case shipped
        case delivered
        case other(String)
    }
}
