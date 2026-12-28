import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFulfillmentOrderResult: Hashable, Sendable, JSON.Coded {
        @Named("fulfillmentOrder")
        public var fulfillmentOrder: Amazon.SellingPartner.FulfillmentOutboundV2020.FulfillmentOrder
        @Named("fulfillmentOrderItems")
        public var fulfillmentOrderItems: [Amazon.SellingPartner.FulfillmentOutboundV2020.FulfillmentOrderItem]
        @Named("returnItems")
        public var returnItems: [Amazon.SellingPartner.FulfillmentOutboundV2020.ReturnItem]
        @Named("returnAuthorizations")
        public var returnAuthorizations: [Amazon.SellingPartner.FulfillmentOutboundV2020.ReturnAuthorization]
        @Named("fulfillmentShipments")
        public var fulfillmentShipments: [Amazon.SellingPartner.FulfillmentOutboundV2020.FulfillmentShipment]?
        @Named("paymentInformation")
        public var paymentInformation: [Amazon.SellingPartner.FulfillmentOutboundV2020.PaymentInformation]?

        @inline(never)
        public init(
            fulfillmentOrder: Amazon.SellingPartner.FulfillmentOutboundV2020.FulfillmentOrder,
            fulfillmentOrderItems: [Amazon.SellingPartner.FulfillmentOutboundV2020.FulfillmentOrderItem],
            returnItems: [Amazon.SellingPartner.FulfillmentOutboundV2020.ReturnItem],
            returnAuthorizations: [Amazon.SellingPartner.FulfillmentOutboundV2020.ReturnAuthorization],
            fulfillmentShipments: [Amazon.SellingPartner.FulfillmentOutboundV2020.FulfillmentShipment]? = nil,
            paymentInformation: [Amazon.SellingPartner.FulfillmentOutboundV2020.PaymentInformation]? = nil
        ) {
            self.fulfillmentOrder = fulfillmentOrder
            self.fulfillmentOrderItems = fulfillmentOrderItems
            self.returnItems = returnItems
            self.returnAuthorizations = returnAuthorizations
            self.fulfillmentShipments = fulfillmentShipments
            self.paymentInformation = paymentInformation
        }
    }
}
