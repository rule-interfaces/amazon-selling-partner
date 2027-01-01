public import Amazon_Selling_Partner_Sellers_Types

extension Amazon.`Selling Partner`.Sellers {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerSellersContracts.API

        public init(_ api: AmazonSellingPartnerSellersContracts.API) { contract = api }
    }
}
