public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderDetails: Hashable, Sendable, JSON.Coded {
        @Named("customerOrderNumber")
        public var customerOrderNumber: String
        @Named("orderDate")
        public var orderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("shipmentDetails")
        public var shipmentDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrders.ShipmentDetails
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentOrders.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentOrders.PartyIdentification
        @Named("shipToParty")
        public var shipToParty: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Address
        @Named("billToParty")
        public var billToParty: Amazon.SellingPartner.VendorDirectFulfillmentOrders.PartyIdentification
        public var items: [Amazon.SellingPartner.VendorDirectFulfillmentOrders.OrderItem]
        @Named("orderStatus")
        public var orderStatus: Amazon.SellingPartner.VendorDirectFulfillmentOrders.OrderDetails.OrderStatus?
        @Named("taxTotal")
        public var taxTotal: Amazon.SellingPartner.VendorDirectFulfillmentOrders.TaxItemDetails?
        @Named("hasCustomizableItems")
        public var hasCustomizableItems: Bool?

        @inline(never)
        public init(
            customerOrderNumber: String,
            orderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            shipmentDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrders.ShipmentDetails,
            sellingParty: Amazon.SellingPartner.VendorDirectFulfillmentOrders.PartyIdentification,
            shipFromParty: Amazon.SellingPartner.VendorDirectFulfillmentOrders.PartyIdentification,
            shipToParty: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Address,
            billToParty: Amazon.SellingPartner.VendorDirectFulfillmentOrders.PartyIdentification,
            items: [Amazon.SellingPartner.VendorDirectFulfillmentOrders.OrderItem],
            orderStatus: Amazon.SellingPartner.VendorDirectFulfillmentOrders.OrderDetails.OrderStatus? = nil,
            taxTotal: Amazon.SellingPartner.VendorDirectFulfillmentOrders.TaxItemDetails? = nil,
            hasCustomizableItems: Bool? = nil
        ) {
            self.customerOrderNumber = customerOrderNumber
            self.orderDate = orderDate
            self.shipmentDetails = shipmentDetails
            self.sellingParty = sellingParty
            self.shipFromParty = shipFromParty
            self.shipToParty = shipToParty
            self.billToParty = billToParty
            self.items = items
            self.orderStatus = orderStatus
            self.taxTotal = taxTotal
            self.hasCustomizableItems = hasCustomizableItems
        }
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders.OrderDetails.OrderStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NEW": .new
            case "SHIPPED": .shipped
            case "ACCEPTED": .accepted
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "NEW"
        case .shipped: "SHIPPED"
        case .accepted: "ACCEPTED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders.OrderDetails {
    public enum OrderStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case shipped
        case accepted
        case cancelled
        case other(String)
    }
}
