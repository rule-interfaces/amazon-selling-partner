public import Amazon_Selling_Partner_Messaging_V1_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.MessagingV1.Path.Order.Messages {
    public struct ConfirmCustomizationDetails: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.SellingPartner.MessagingV1.Path.Order.Messages {
    public var confirmCustomizationDetails: Amazon.SellingPartner.MessagingV1.Path.Order.Messages.ConfirmCustomizationDetails { .init(contract: contract, amazonOrderId: amazonOrderId) }
}

extension Amazon.SellingPartner.MessagingV1.Path.Order.Messages.ConfirmCustomizationDetails {
    public func callAsFunction(
        marketplaceIds: Amazon.SellingPartner.MessagingV1.Joined<String>,
        text: String? = nil,
        attachments: [Amazon.SellingPartner.MessagingV1.Attachment]? = nil
    ) async throws(Amazon.SellingPartner.MessagingV1.Failure) -> Amazon.SellingPartner.MessagingV1.CreateConfirmCustomizationDetailsResponse {
        try await self.contract.orders.messages.confirmCustomizationDetails(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmCustomizationDetails.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmCustomizationDetails.RequestValues.CallAsFunction(text: text, attachments: attachments)
        ).body
    }

    public func reply(
        marketplaceIds: Amazon.SellingPartner.MessagingV1.Joined<String>,
        text: String? = nil,
        attachments: [Amazon.SellingPartner.MessagingV1.Attachment]? = nil
    ) async throws(Amazon.SellingPartner.MessagingV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmCustomizationDetails.Reply.CallAsFunctionHeaders,
            Amazon.SellingPartner.MessagingV1.CreateConfirmCustomizationDetailsResponse
        >
    {
        try await self.contract.orders.messages.confirmCustomizationDetails(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmCustomizationDetails.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.ConfirmCustomizationDetails.RequestValues.CallAsFunction(text: text, attachments: attachments)
        )
    }
}
