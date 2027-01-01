public import Amazon_Selling_Partner_Fulfillment_Inbound_Types

extension Amazon.`Selling Partner`.FulfillmentInbound {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API

        public init(_ api: AmazonSellingPartnerFulfillmentInboundContracts.API) { contract = api }
    }
}
