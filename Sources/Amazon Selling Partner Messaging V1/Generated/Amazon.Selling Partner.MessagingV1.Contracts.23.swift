public import Amazon_Selling_Partner_Messaging_V1_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages {
    public struct Warranty: Sendable {
        package let contract: AmazonSellingPartnerMessagingV1Contracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages {
    public var warranty: Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages.Warranty { .init(contract: contract, amazonOrderId: amazonOrderId) }
}

extension Amazon.`Selling Partner`.MessagingV1.Path.Order.Messages.Warranty {
    public func callAsFunction(
        marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>,
        attachments: [Amazon.`Selling Partner`.MessagingV1.Attachment]? = nil,
        coverageStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        coverageEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure) -> Amazon.`Selling Partner`.MessagingV1.CreateWarrantyResponse {
        try await self.contract.orders.messages.warranty(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.RequestValues.CallAsFunction(
                attachments: attachments,
                coverageStartDate: coverageStartDate,
                coverageEndDate: coverageEndDate
            )
        ).body
    }

    public func reply(
        marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>,
        attachments: [Amazon.`Selling Partner`.MessagingV1.Attachment]? = nil,
        coverageStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        coverageEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.Reply.CallAsFunctionHeaders, Amazon.`Selling Partner`.MessagingV1.CreateWarrantyResponse>
    {
        try await self.contract.orders.messages.warranty(
            amazonOrderId: self.amazonOrderId,
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.RequestValues.CallAsFunctionQuery(marketplaceIds: marketplaceIds),
            AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.RequestValues.CallAsFunction(
                attachments: attachments,
                coverageStartDate: coverageStartDate,
                coverageEndDate: coverageEndDate
            )
        )
    }
}
