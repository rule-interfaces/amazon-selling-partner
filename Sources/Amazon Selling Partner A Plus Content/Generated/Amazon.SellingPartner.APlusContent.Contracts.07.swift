public import Amazon_Selling_Partner_A_Plus_Content_Types

extension Amazon.SellingPartner.APlusContent {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerAPlusContentContracts.API

        public init(_ api: AmazonSellingPartnerAPlusContentContracts.API) { contract = api }
    }
}
