public import Amazon_Selling_Partner_Fulfillment_Outbound_Types

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentOutboundContracts.API

        public init(_ api: AmazonSellingPartnerFulfillmentOutboundContracts.API) { contract = api }
    }
}
