public import Amazon_Selling_Partner_Fulfillment_Outbound_V2020_Types

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Features {
    public struct Inventory: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundV2020Contracts.API
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Features {
    public var inventory: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Path.Features.Inventory { .init(contract: contract) }
}
