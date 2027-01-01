public import Amazon_Selling_Partner_Replenishment_Types

extension Amazon.`Selling Partner`.Replenishment.Path {
    public struct Offers: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API
    }
}

extension Amazon.`Selling Partner`.Replenishment.Path {
    public var offers: Amazon.`Selling Partner`.Replenishment.Path.Offers { .init(contract: contract) }
}
