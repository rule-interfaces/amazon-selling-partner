public import Amazon_Selling_Partner_Replenishment_Types

extension Amazon.SellingPartner.Replenishment {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API

        public init(_ api: AmazonSellingPartnerReplenishmentContracts.API) { contract = api }
    }
}
