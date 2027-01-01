public import Amazon_Selling_Partner_Fulfillment_Inbound_Types

extension Amazon.`Selling Partner`.FulfillmentInbound.Path {
    public struct Operations: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path {
    public var operations: Amazon.`Selling Partner`.FulfillmentInbound.Path.Operations { .init(contract: contract) }
}
