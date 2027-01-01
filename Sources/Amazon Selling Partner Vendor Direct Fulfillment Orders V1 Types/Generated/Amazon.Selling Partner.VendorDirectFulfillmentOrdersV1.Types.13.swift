public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderDetails: Hashable, Sendable, JSON.Coded {
        @Named("customerOrderNumber")
        public var customerOrderNumber: String
        @Named("orderDate")
        public var orderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("shipmentDetails")
        public var shipmentDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.ShipmentDetails
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.PartyIdentification
        @Named("shipFromParty")
        public var shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.PartyIdentification
        @Named("shipToParty")
        public var shipToParty: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Address
        @Named("billToParty")
        public var billToParty: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.PartyIdentification
        public var items: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderItem]
        @Named("orderStatus")
        public var orderStatus: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderDetails.OrderStatus?
        @Named("taxTotal")
        public var taxTotal: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderDetails.TaxTotal?

        @inline(never)
        public init(
            customerOrderNumber: String,
            orderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            shipmentDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.ShipmentDetails,
            sellingParty: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.PartyIdentification,
            shipFromParty: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.PartyIdentification,
            shipToParty: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Address,
            billToParty: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.PartyIdentification,
            items: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderItem],
            orderStatus: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderDetails.OrderStatus? = nil,
            taxTotal: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderDetails.TaxTotal? = nil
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
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderDetails.OrderStatus {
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

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderDetails {
    public enum OrderStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case shipped
        case accepted
        case cancelled
        case other(String)
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxTotal: Hashable, Sendable, JSON.Coded {
        @Named("taxLineItem")
        public var taxLineItem: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.TaxDetails]?

        public init(taxLineItem: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.TaxDetails]? = nil) {
            self.taxLineItem = taxLineItem
        }
    }
}
