import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemRelatedIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("itemRelatedIdentifierName")
        public var itemRelatedIdentifierName: Amazon.`Selling Partner`.Finances.ItemRelatedIdentifier.ItemRelatedIdentifierName?
        @Named("itemRelatedIdentifierValue")
        public var itemRelatedIdentifierValue: String?

        public init(itemRelatedIdentifierName: Amazon.`Selling Partner`.Finances.ItemRelatedIdentifier.ItemRelatedIdentifierName? = nil, itemRelatedIdentifierValue: String? = nil) {
            self.itemRelatedIdentifierName = itemRelatedIdentifierName
            self.itemRelatedIdentifierValue = itemRelatedIdentifierValue
        }
    }
}

extension Amazon.`Selling Partner`.Finances.ItemRelatedIdentifier.ItemRelatedIdentifierName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ORDER_ADJUSTMENT_ITEM_ID": .orderAdjustmentItemId
            case "COUPON_ID": .couponId
            case "REMOVAL_SHIPMENT_ITEM_ID": .removalShipmentItemId
            case "TRANSACTION_ID": .transactionId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .orderAdjustmentItemId: "ORDER_ADJUSTMENT_ITEM_ID"
        case .couponId: "COUPON_ID"
        case .removalShipmentItemId: "REMOVAL_SHIPMENT_ITEM_ID"
        case .transactionId: "TRANSACTION_ID"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Finances.ItemRelatedIdentifier {
    public enum ItemRelatedIdentifierName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orderAdjustmentItemId
        case couponId
        case removalShipmentItemId
        case transactionId
        case other(String)
    }
}
