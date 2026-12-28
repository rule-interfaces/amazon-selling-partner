public import Amazon_Selling_Partner_Supply_Sources_Types

extension Amazon.SellingPartner.SupplySources {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerSupplySourcesContracts.API

        public init(_ api: AmazonSellingPartnerSupplySourcesContracts.API) { contract = api }
    }
}
