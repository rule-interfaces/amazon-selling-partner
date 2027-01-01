public import Amazon_Selling_Partner_Replenishment_Types

extension Amazon.`Selling Partner`.Replenishment.Path {
    public struct SellingPartners: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API
    }
}

extension Amazon.`Selling Partner`.Replenishment.Path {
    public var sellingPartners: Amazon.`Selling Partner`.Replenishment.Path.SellingPartners { .init(contract: contract) }
}
