public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderDetails: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderDate")
        public var purchaseOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("purchaseOrderChangedDate")
        public var purchaseOrderChangedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("purchaseOrderStateChangedDate")
        public var purchaseOrderStateChangedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("purchaseOrderType")
        public var purchaseOrderType: Amazon.`Selling Partner`.VendorOrders.OrderDetails.PurchaseOrderType?
        @Named("importDetails")
        public var importDetails: Amazon.`Selling Partner`.VendorOrders.ImportDetails?
        @Named("dealCode")
        public var dealCode: String?
        @Named("paymentMethod")
        public var paymentMethod: Amazon.`Selling Partner`.VendorOrders.OrderDetails.PaymentMethod?
        @Named("buyingParty")
        public var buyingParty: Amazon.`Selling Partner`.VendorOrders.PartyIdentification?
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorOrders.PartyIdentification?
        @Named("shipToParty")
        public var shipToParty: Amazon.`Selling Partner`.VendorOrders.PartyIdentification?
        @Named("billToParty")
        public var billToParty: Amazon.`Selling Partner`.VendorOrders.PartyIdentification?
        @Named("shipWindow")
        public var shipWindow: String?
        @Named("deliveryWindow")
        public var deliveryWindow: String?
        public var items: [Amazon.`Selling Partner`.VendorOrders.OrderItem]?

        @inline(never)
        public init(
            purchaseOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            purchaseOrderChangedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            purchaseOrderStateChangedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            purchaseOrderType: Amazon.`Selling Partner`.VendorOrders.OrderDetails.PurchaseOrderType? = nil,
            importDetails: Amazon.`Selling Partner`.VendorOrders.ImportDetails? = nil,
            dealCode: String? = nil,
            paymentMethod: Amazon.`Selling Partner`.VendorOrders.OrderDetails.PaymentMethod? = nil,
            buyingParty: Amazon.`Selling Partner`.VendorOrders.PartyIdentification? = nil,
            sellingParty: Amazon.`Selling Partner`.VendorOrders.PartyIdentification? = nil,
            shipToParty: Amazon.`Selling Partner`.VendorOrders.PartyIdentification? = nil,
            billToParty: Amazon.`Selling Partner`.VendorOrders.PartyIdentification? = nil,
            shipWindow: String? = nil,
            deliveryWindow: String? = nil,
            items: [Amazon.`Selling Partner`.VendorOrders.OrderItem]? = nil
        ) {
            self.purchaseOrderDate = purchaseOrderDate
            self.purchaseOrderChangedDate = purchaseOrderChangedDate
            self.purchaseOrderStateChangedDate = purchaseOrderStateChangedDate
            self.purchaseOrderType = purchaseOrderType
            self.importDetails = importDetails
            self.dealCode = dealCode
            self.paymentMethod = paymentMethod
            self.buyingParty = buyingParty
            self.sellingParty = sellingParty
            self.shipToParty = shipToParty
            self.billToParty = billToParty
            self.shipWindow = shipWindow
            self.deliveryWindow = deliveryWindow
            self.items = items
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderDetails.PurchaseOrderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RegularOrder": .regularOrder
            case "ConsignedOrder": .consignedOrder
            case "NewProductIntroduction": .newProductIntroduction
            case "RushOrder": .rushOrder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regularOrder: "RegularOrder"
        case .consignedOrder: "ConsignedOrder"
        case .newProductIntroduction: "NewProductIntroduction"
        case .rushOrder: "RushOrder"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderDetails.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Invoice": .invoice
            case "Consignment": .consignment
            case "CreditCard": .creditCard
            case "Prepaid": .prepaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoice: "Invoice"
        case .consignment: "Consignment"
        case .creditCard: "CreditCard"
        case .prepaid: "Prepaid"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderDetails {
    public enum PurchaseOrderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regularOrder
        case consignedOrder
        case newProductIntroduction
        case rushOrder
        case other(String)
    }
}

extension Amazon.`Selling Partner`.VendorOrders.OrderDetails {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoice
        case consignment
        case creditCard
        case prepaid
        case other(String)
    }
}
