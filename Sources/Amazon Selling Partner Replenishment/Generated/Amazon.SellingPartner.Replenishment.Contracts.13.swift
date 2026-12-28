public import Amazon_Selling_Partner_Replenishment_Types

extension Amazon.SellingPartner.Replenishment.Path {
    public struct Offers: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API
    }
}

extension Amazon.SellingPartner.Replenishment.Path {
    public var offers: Amazon.SellingPartner.Replenishment.Path.Offers { .init(contract: contract) }
}
