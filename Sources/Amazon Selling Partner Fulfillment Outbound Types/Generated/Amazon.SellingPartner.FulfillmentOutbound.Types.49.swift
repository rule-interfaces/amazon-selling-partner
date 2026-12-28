import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderLineItem: Hashable, Sendable, JSON.Coded {
        @Named("lineItemId")
        public var lineItemId: String
        public var product: Amazon.SellingPartner.FulfillmentOutbound.OrderProduct
        public var amount: Amazon.SellingPartner.FulfillmentOutbound.Amount
        @Named("cancelledAmount")
        public var cancelledAmount: Amazon.SellingPartner.FulfillmentOutbound.Amount?
        @Named("unfulfillableAmount")
        public var unfulfillableAmount: Amazon.SellingPartner.FulfillmentOutbound.Amount?
        @Named("fulfillmentConfiguration")
        public var fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.LineItemFulfillmentConfiguration?

        public init(
            lineItemId: String,
            product: Amazon.SellingPartner.FulfillmentOutbound.OrderProduct,
            amount: Amazon.SellingPartner.FulfillmentOutbound.Amount,
            cancelledAmount: Amazon.SellingPartner.FulfillmentOutbound.Amount? = nil,
            unfulfillableAmount: Amazon.SellingPartner.FulfillmentOutbound.Amount? = nil,
            fulfillmentConfiguration: Amazon.SellingPartner.FulfillmentOutbound.LineItemFulfillmentConfiguration? = nil
        ) {
            self.lineItemId = lineItemId
            self.product = product
            self.amount = amount
            self.cancelledAmount = cancelledAmount
            self.unfulfillableAmount = unfulfillableAmount
            self.fulfillmentConfiguration = fulfillmentConfiguration
        }
    }
}
