public import Amazon_Selling_Partner_Replenishment_Types

extension Amazon.`Selling Partner`.Replenishment.Path.Offers {
    public struct Metrics: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API
    }
}

extension Amazon.`Selling Partner`.Replenishment.Path.Offers {
    public var metrics: Amazon.`Selling Partner`.Replenishment.Path.Offers.Metrics { .init(contract: contract) }
}
