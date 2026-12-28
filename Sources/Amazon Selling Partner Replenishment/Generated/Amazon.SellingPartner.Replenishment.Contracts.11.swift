public import Amazon_Selling_Partner_Replenishment_Types

extension Amazon.SellingPartner.Replenishment.Path.SellingPartners {
    public struct Metrics: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API
    }
}

extension Amazon.SellingPartner.Replenishment.Path.SellingPartners {
    public var metrics: Amazon.SellingPartner.Replenishment.Path.SellingPartners.Metrics { .init(contract: contract) }
}
