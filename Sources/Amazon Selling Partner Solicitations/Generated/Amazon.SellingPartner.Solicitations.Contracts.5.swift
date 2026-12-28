public import Amazon_Selling_Partner_Solicitations_Types

extension Amazon.SellingPartner.Solicitations {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerSolicitationsContracts.API

        public init(_ api: AmazonSellingPartnerSolicitationsContracts.API) { contract = api }
    }
}
