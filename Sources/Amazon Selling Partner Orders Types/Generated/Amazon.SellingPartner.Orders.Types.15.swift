import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItem: Hashable, Sendable, JSON.Coded {
        @Named("orderItemId")
        public var orderItemId: String
        @Named("quantityOrdered")
        public var quantityOrdered: Int64
        public var product: Amazon.SellingPartner.Orders.ItemProduct
        public var measurement: Amazon.SellingPartner.Orders.Measurement?
        @Named("associatedOrderItems")
        public var associatedOrderItems: [Amazon.SellingPartner.Orders.AssociatedOrderItem]?
        public var programs: [String]?
        public var proceeds: Amazon.SellingPartner.Orders.ItemProceeds?
        public var expense: Amazon.SellingPartner.Orders.ItemExpense?
        public var promotion: Amazon.SellingPartner.Orders.ItemPromotion?
        public var cancellation: Amazon.SellingPartner.Orders.ItemCancellation?
        public var fulfillment: Amazon.SellingPartner.Orders.ItemFulfillment?
        public var tax: Amazon.SellingPartner.Orders.ItemTax?
        @Named("tradeIns")
        public var tradeIns: [Amazon.SellingPartner.Orders.TradeIn]?
        @Named("paymentApplication")
        public var paymentApplication: Amazon.SellingPartner.Orders.PaymentApplication?

        @inline(never)
        public init(
            orderItemId: String,
            quantityOrdered: Int64,
            product: Amazon.SellingPartner.Orders.ItemProduct,
            measurement: Amazon.SellingPartner.Orders.Measurement? = nil,
            associatedOrderItems: [Amazon.SellingPartner.Orders.AssociatedOrderItem]? = nil,
            programs: [String]? = nil,
            proceeds: Amazon.SellingPartner.Orders.ItemProceeds? = nil,
            expense: Amazon.SellingPartner.Orders.ItemExpense? = nil,
            promotion: Amazon.SellingPartner.Orders.ItemPromotion? = nil,
            cancellation: Amazon.SellingPartner.Orders.ItemCancellation? = nil,
            fulfillment: Amazon.SellingPartner.Orders.ItemFulfillment? = nil,
            tax: Amazon.SellingPartner.Orders.ItemTax? = nil,
            tradeIns: [Amazon.SellingPartner.Orders.TradeIn]? = nil,
            paymentApplication: Amazon.SellingPartner.Orders.PaymentApplication? = nil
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
