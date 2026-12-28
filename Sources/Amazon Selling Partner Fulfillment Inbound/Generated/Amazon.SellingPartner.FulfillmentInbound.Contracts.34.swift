public import Amazon_Selling_Partner_Fulfillment_Inbound_Types

extension Amazon.SellingPartner.FulfillmentInbound.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path {
    public var items: Amazon.SellingPartner.FulfillmentInbound.Path.Items { .init(contract: contract) }
}
