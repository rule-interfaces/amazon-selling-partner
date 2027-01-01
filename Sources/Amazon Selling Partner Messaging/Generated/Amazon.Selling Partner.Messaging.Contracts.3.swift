public import Amazon_Selling_Partner_Messaging_Types

extension Amazon.`Selling Partner`.Messaging {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerMessagingContracts.API

        public init(_ api: AmazonSellingPartnerMessagingContracts.API) { contract = api }
    }
}
