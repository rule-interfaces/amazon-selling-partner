public import Amazon_Selling_Partner_Fulfillment_Inbound_Types

extension Amazon.SellingPartner.FulfillmentInbound.Path {
    public struct Operations: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path {
    public var operations: Amazon.SellingPartner.FulfillmentInbound.Path.Operations { .init(contract: contract) }
}
