public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("salesChannel")
        public var salesChannel: Amazon.`Selling Partner`.Orders.SalesChannel
        @Named("orderItems")
        public var orderItems: [Amazon.`Selling Partner`.Orders.OrderItem]
        @Named("orderAliases")
        public var orderAliases: [Amazon.`Selling Partner`.Orders.Alias]?
        public var programs: [String]?
        @Named("associatedOrders")
        public var associatedOrders: [Amazon.`Selling Partner`.Orders.AssociatedOrder]?
        public var buyer: Amazon.`Selling Partner`.Orders.Buyer?
        public var recipient: Amazon.`Selling Partner`.Orders.Recipient?
        public var proceeds: Amazon.`Selling Partner`.Orders.OrderProceeds?
        public var payment: Amazon.`Selling Partner`.Orders.OrderPayment?
        public var tax: Amazon.`Selling Partner`.Orders.OrderTax?
        public var fulfillment: Amazon.`Selling Partner`.Orders.OrderFulfillment?
        @Named("preFulfillment")
        public var preFulfillment: Amazon.`Selling Partner`.Orders.OrderPreFulfillment?
        public var packages: [Amazon.`Selling Partner`.Orders.OrderPackage]?
        @Named("fulfillmentOrders")
        public var fulfillmentOrders: [Amazon.`Selling Partner`.Orders.FulfillmentOrder]?

        @inline(never)
        public init(
            orderId: String,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdatedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            salesChannel: Amazon.`Selling Partner`.Orders.SalesChannel,
            orderItems: [Amazon.`Selling Partner`.Orders.OrderItem],
            orderAliases: [Amazon.`Selling Partner`.Orders.Alias]? = nil,
            programs: [String]? = nil,
            associatedOrders: [Amazon.`Selling Partner`.Orders.AssociatedOrder]? = nil,
            buyer: Amazon.`Selling Partner`.Orders.Buyer? = nil,
            recipient: Amazon.`Selling Partner`.Orders.Recipient? = nil,
            proceeds: Amazon.`Selling Partner`.Orders.OrderProceeds? = nil,
            payment: Amazon.`Selling Partner`.Orders.OrderPayment? = nil,
            tax: Amazon.`Selling Partner`.Orders.OrderTax? = nil,
            fulfillment: Amazon.`Selling Partner`.Orders.OrderFulfillment? = nil,
            preFulfillment: Amazon.`Selling Partner`.Orders.OrderPreFulfillment? = nil,
            packages: [Amazon.`Selling Partner`.Orders.OrderPackage]? = nil,
            fulfillmentOrders: [Amazon.`Selling Partner`.Orders.FulfillmentOrder]? = nil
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
