public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path {
    public struct FulfillmentOrders: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path {
    public var fulfillmentOrders: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.FulfillmentOrders { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.FulfillmentOrders {
    public func list(
        queryStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.ListAllFulfillmentOrdersResponse {
        try await self.contract.fulfillmentOrders.list(
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.ListQuery(queryStartDate: queryStartDate, nextToken: nextToken)
        ).body
    }

    public func create(
        sellerFulfillmentOrderId: String,
        displayableOrderId: String,
        displayableOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        displayableOrderComment: String,
        shippingSpeedCategory: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.ShippingSpeedCategory,
        destinationAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address,
        items: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentOrderItem],
        marketplaceId: String? = nil,
        deliveryWindow: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryWindow? = nil,
        deliveryPreferences: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryPreferences? = nil,
        fulfillmentAction: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.FulfillmentAction? = nil,
        fulfillmentPolicy: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.FulfillmentPolicy? = nil,
        codSettings: Amazon.`Selling Partner`.FulfillmentOutboundV2020.CODSettings? = nil,
        shipFromCountryCode: String? = nil,
        notificationEmails: [String]? = nil,
        featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]? = nil,
        paymentInformation: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.PaymentInformation]? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure) -> Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentOrderResponse {
        try await self.contract.fulfillmentOrders.create(
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create(
                sellerFulfillmentOrderId: sellerFulfillmentOrderId,
                displayableOrderId: displayableOrderId,
                displayableOrderDate: displayableOrderDate,
                displayableOrderComment: displayableOrderComment,
                shippingSpeedCategory: shippingSpeedCategory,
                destinationAddress: destinationAddress,
                items: items,
                marketplaceId: marketplaceId,
                deliveryWindow: deliveryWindow,
                deliveryPreferences: deliveryPreferences,
                fulfillmentAction: fulfillmentAction,
                fulfillmentPolicy: fulfillmentPolicy,
                codSettings: codSettings,
                shipFromCountryCode: shipFromCountryCode,
                notificationEmails: notificationEmails,
                featureConstraints: featureConstraints,
                paymentInformation: paymentInformation
            )
        ).body
    }

    public func listReply(
        queryStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.ListHeaders,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.ListAllFulfillmentOrdersResponse
        >
    {
        try await self.contract.fulfillmentOrders.list(
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.ListQuery(queryStartDate: queryStartDate, nextToken: nextToken)
        )
    }

    public func createReply(
        sellerFulfillmentOrderId: String,
        displayableOrderId: String,
        displayableOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        displayableOrderComment: String,
        shippingSpeedCategory: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.ShippingSpeedCategory,
        destinationAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address,
        items: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentOrderItem],
        marketplaceId: String? = nil,
        deliveryWindow: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryWindow? = nil,
        deliveryPreferences: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryPreferences? = nil,
        fulfillmentAction: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.FulfillmentAction? = nil,
        fulfillmentPolicy: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create.FulfillmentPolicy? = nil,
        codSettings: Amazon.`Selling Partner`.FulfillmentOutboundV2020.CODSettings? = nil,
        shipFromCountryCode: String? = nil,
        notificationEmails: [String]? = nil,
        featureConstraints: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings]? = nil,
        paymentInformation: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.PaymentInformation]? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentOutboundV2020.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Reply.CreateHeaders,
            Amazon.`Selling Partner`.FulfillmentOutboundV2020.CreateFulfillmentOrderResponse
        >
    {
        try await self.contract.fulfillmentOrders.create(
            AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API.FulfillmentOrders.Request.Create(
                sellerFulfillmentOrderId: sellerFulfillmentOrderId,
                displayableOrderId: displayableOrderId,
                displayableOrderDate: displayableOrderDate,
                displayableOrderComment: displayableOrderComment,
                shippingSpeedCategory: shippingSpeedCategory,
                destinationAddress: destinationAddress,
                items: items,
                marketplaceId: marketplaceId,
                deliveryWindow: deliveryWindow,
                deliveryPreferences: deliveryPreferences,
                fulfillmentAction: fulfillmentAction,
                fulfillmentPolicy: fulfillmentPolicy,
                codSettings: codSettings,
                shipFromCountryCode: shipFromCountryCode,
                notificationEmails: notificationEmails,
                featureConstraints: featureConstraints,
                paymentInformation: paymentInformation
            )
        )
    }
}
