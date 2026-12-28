public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("salesChannel")
        public var salesChannel: Amazon.SellingPartner.Orders.SalesChannel
        @Named("orderItems")
        public var orderItems: [Amazon.SellingPartner.Orders.OrderItem]
        @Named("orderAliases")
        public var orderAliases: [Amazon.SellingPartner.Orders.Alias]?
        public var programs: [String]?
        @Named("associatedOrders")
        public var associatedOrders: [Amazon.SellingPartner.Orders.AssociatedOrder]?
        public var buyer: Amazon.SellingPartner.Orders.Buyer?
        public var recipient: Amazon.SellingPartner.Orders.Recipient?
        public var proceeds: Amazon.SellingPartner.Orders.OrderProceeds?
        public var payment: Amazon.SellingPartner.Orders.OrderPayment?
        public var tax: Amazon.SellingPartner.Orders.OrderTax?
        public var fulfillment: Amazon.SellingPartner.Orders.OrderFulfillment?
        @Named("preFulfillment")
        public var preFulfillment: Amazon.SellingPartner.Orders.OrderPreFulfillment?
        public var packages: [Amazon.SellingPartner.Orders.OrderPackage]?
        @Named("fulfillmentOrders")
        public var fulfillmentOrders: [Amazon.SellingPartner.Orders.FulfillmentOrder]?

        @inline(never)
        public init(
            orderId: String,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            salesChannel: Amazon.SellingPartner.Orders.SalesChannel,
            orderItems: [Amazon.SellingPartner.Orders.OrderItem],
            orderAliases: [Amazon.SellingPartner.Orders.Alias]? = nil,
            programs: [String]? = nil,
            associatedOrders: [Amazon.SellingPartner.Orders.AssociatedOrder]? = nil,
            buyer: Amazon.SellingPartner.Orders.Buyer? = nil,
            recipient: Amazon.SellingPartner.Orders.Recipient? = nil,
            proceeds: Amazon.SellingPartner.Orders.OrderProceeds? = nil,
            payment: Amazon.SellingPartner.Orders.OrderPayment? = nil,
            tax: Amazon.SellingPartner.Orders.OrderTax? = nil,
            fulfillment: Amazon.SellingPartner.Orders.OrderFulfillment? = nil,
            preFulfillment: Amazon.SellingPartner.Orders.OrderPreFulfillment? = nil,
            packages: [Amazon.SellingPartner.Orders.OrderPackage]? = nil,
            fulfillmentOrders: [Amazon.SellingPartner.Orders.FulfillmentOrder]? = nil
        ) {
            self.orderId = orderId
            self.createdTime = createdTime
            self.lastUpdatedTime = lastUpdatedTime
            self.salesChannel = salesChannel
            self.orderItems = orderItems
            self.orderAliases = orderAliases
            self.programs = programs
            self.associatedOrders = associatedOrders
            self.buyer = buyer
            self.recipient = recipient
            self.proceeds = proceeds
            self.payment = payment
            self.tax = tax
            self.fulfillment = fulfillment
            self.preFulfillment = preFulfillment
            self.packages = packages
            self.fulfillmentOrders = fulfillmentOrders
        }
    }
}
