public import Amazon_Selling_Partner_Fulfillment_Inbound_Types

extension Amazon.`Selling Partner`.FulfillmentInbound.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path {
    public var items: Amazon.`Selling Partner`.FulfillmentInbound.Path.Items { .init(contract: contract) }
}
