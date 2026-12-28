public import Amazon_Selling_Partner_Tokens_Types

extension Amazon.SellingPartner.Tokens {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerTokensContracts.API

        public init(_ api: AmazonSellingPartnerTokensContracts.API) { contract = api }
    }
}
