public import Amazon_Selling_Partner_Replenishment_Types

extension Amazon.`Selling Partner`.Replenishment.Path.SellingPartners {
    public struct Metrics: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API
    }
}

extension Amazon.`Selling Partner`.Replenishment.Path.SellingPartners {
    public var metrics: Amazon.`Selling Partner`.Replenishment.Path.SellingPartners.Metrics { .init(contract: contract) }
}
