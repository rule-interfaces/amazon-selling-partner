public import Amazon_Selling_Partner_Sellers_Types

extension Amazon.SellingPartner.Sellers {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerSellersContracts.API

        public init(_ api: AmazonSellingPartnerSellersContracts.API) { contract = api }
    }
}
