import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItem: Hashable, Sendable, JSON.Coded {
        @Named("orderItemId")
        public var orderItemId: String
        @Named("quantityOrdered")
        public var quantityOrdered: Int64
        public var product: Amazon.`Selling Partner`.Orders.ItemProduct
        public var measurement: Amazon.`Selling Partner`.Orders.Measurement?
        @Named("associatedOrderItems")
        public var associatedOrderItems: [Amazon.`Selling Partner`.Orders.AssociatedOrderItem]?
        public var programs: [String]?
        public var proceeds: Amazon.`Selling Partner`.Orders.ItemProceeds?
        public var expense: Amazon.`Selling Partner`.Orders.ItemExpense?
        public var promotion: Amazon.`Selling Partner`.Orders.ItemPromotion?
        public var cancellation: Amazon.`Selling Partner`.Orders.ItemCancellation?
        public var fulfillment: Amazon.`Selling Partner`.Orders.ItemFulfillment?
        public var tax: Amazon.`Selling Partner`.Orders.ItemTax?
        @Named("tradeIns")
        public var tradeIns: [Amazon.`Selling Partner`.Orders.TradeIn]?
        @Named("paymentApplication")
        public var paymentApplication: Amazon.`Selling Partner`.Orders.PaymentApplication?

        @inline(never)
        public init(
            orderItemId: String,
            quantityOrdered: Int64,
            product: Amazon.`Selling Partner`.Orders.ItemProduct,
            measurement: Amazon.`Selling Partner`.Orders.Measurement? = nil,
            associatedOrderItems: [Amazon.`Selling Partner`.Orders.AssociatedOrderItem]? = nil,
            programs: [String]? = nil,
            proceeds: Amazon.`Selling Partner`.Orders.ItemProceeds? = nil,
            expense: Amazon.`Selling Partner`.Orders.ItemExpense? = nil,
            promotion: Amazon.`Selling Partner`.Orders.ItemPromotion? = nil,
            cancellation: Amazon.`Selling Partner`.Orders.ItemCancellation? = nil,
            fulfillment: Amazon.`Selling Partner`.Orders.ItemFulfillment? = nil,
            tax: Amazon.`Selling Partner`.Orders.ItemTax? = nil,
            tradeIns: [Amazon.`Selling Partner`.Orders.TradeIn]? = nil,
            paymentApplication: Amazon.`Selling Partner`.Orders.PaymentApplication? = nil
        ) {
            self.orderItemId = orderItemId
            self.quantityOrdered = quantityOrdered
            self.product = product
            self.measurement = measurement
            self.associatedOrderItems = associatedOrderItems
            self.programs = programs
            self.proceeds = proceeds
            self.expense = expense
            self.promotion = promotion
            self.cancellation = cancellation
            self.fulfillment = fulfillment
            self.tax = tax
            self.tradeIns = tradeIns
            self.paymentApplication = paymentApplication
        }
    }
}
