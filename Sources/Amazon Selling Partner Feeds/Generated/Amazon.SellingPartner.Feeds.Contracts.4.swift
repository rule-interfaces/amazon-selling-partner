public import Amazon_Selling_Partner_Feeds_Types

extension Amazon.SellingPartner.Feeds {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerFeedsContracts.API

        public init(_ api: AmazonSellingPartnerFeedsContracts.API) { contract = api }
    }
}
