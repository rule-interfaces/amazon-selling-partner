public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.Items {
    public struct Labels: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.Items {
    public var labels: Amazon.`Selling Partner`.FulfillmentInbound.Path.Items.Labels { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.Items.Labels {
    public func create(
        labelType: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create.LabelType,
        marketplaceId: String,
        mskuQuantities: [Amazon.`Selling Partner`.FulfillmentInbound.MskuQuantity],
        height: Double? = nil,
        localeCode: String? = nil,
        pageType: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create.PageType? = nil,
        width: Double? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.CreateMarketplaceItemLabelsResponse {
        try await self.contract.items.labels.create(
            AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create(
                labelType: labelType,
                marketplaceId: marketplaceId,
                mskuQuantities: mskuQuantities,
                height: height,
                localeCode: localeCode,
                pageType: pageType,
                width: width
            )
        ).body
    }

    public func createReply(
        labelType: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create.LabelType,
        marketplaceId: String,
        mskuQuantities: [Amazon.`Selling Partner`.FulfillmentInbound.MskuQuantity],
        height: Double? = nil,
        localeCode: String? = nil,
        pageType: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create.PageType? = nil,
        width: Double? = nil
    ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Reply.CreateHeaders, Amazon.`Selling Partner`.FulfillmentInbound.CreateMarketplaceItemLabelsResponse>
    {
        try await self.contract.items.labels.create(
            AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Request.Create(
                labelType: labelType,
                marketplaceId: marketplaceId,
                mskuQuantities: mskuQuantities,
                height: height,
                localeCode: localeCode,
                pageType: pageType,
                width: width
            )
        )
    }
}
