public import Amazon_Selling_Partner_Replenishment_Types

extension Amazon.SellingPartner.Replenishment.Path {
    public struct SellingPartners: Sendable {
        package let contract: AmazonSellingPartnerReplenishmentContracts.API
    }
}

extension Amazon.SellingPartner.Replenishment.Path {
    public var sellingPartners: Amazon.SellingPartner.Replenishment.Path.SellingPartners { .init(contract: contract) }
}
