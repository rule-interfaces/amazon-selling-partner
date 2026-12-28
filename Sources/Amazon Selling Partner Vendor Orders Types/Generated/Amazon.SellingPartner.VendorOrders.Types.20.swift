public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderStatus: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        @Named("purchaseOrderStatus")
        public var purchaseOrderStatus: Amazon.SellingPartner.VendorOrders.OrderStatus.PurchaseOrderStatus
        @Named("purchaseOrderDate")
        public var purchaseOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorOrders.PartyIdentification
        @Named("shipToParty")
        public var shipToParty: Amazon.SellingPartner.VendorOrders.PartyIdentification
        @Named("itemStatus")
        public var itemStatus: [Amazon.SellingPartner.VendorOrders.OrderItemStatus]
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            purchaseOrderNumber: String,
            purchaseOrderStatus: Amazon.SellingPartner.VendorOrders.OrderStatus.PurchaseOrderStatus,
            purchaseOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sellingParty: Amazon.SellingPartner.VendorOrders.PartyIdentification,
            shipToParty: Amazon.SellingPartner.VendorOrders.PartyIdentification,
            itemStatus: [Amazon.SellingPartner.VendorOrders.OrderItemStatus],
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.purchaseOrderStatus = purchaseOrderStatus
            self.purchaseOrderDate = purchaseOrderDate
            self.sellingParty = sellingParty
            self.shipToParty = shipToParty
            self.itemStatus = itemStatus
            self.lastUpdatedDate = lastUpdatedDate
        }
    }
}

extension Amazon.SellingPartner.VendorOrders.OrderStatus.PurchaseOrderStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorOrders.OrderStatus {
    public enum PurchaseOrderStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(String)
    }
}
