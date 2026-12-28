public import Amazon_Selling_Partner_Replenishment_Types

extension Amazon.SellingPartner.Replenishment.Path.Offers {
    public struct Metrics: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API
    }
}

extension Amazon.SellingPartner.Replenishment.Path.Offers {
    public var metrics: Amazon.SellingPartner.Replenishment.Path.Offers.Metrics { .init(contract: contract) }
}
