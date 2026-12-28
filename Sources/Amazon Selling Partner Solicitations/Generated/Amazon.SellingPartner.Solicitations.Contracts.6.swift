public import Amazon_Selling_Partner_Solicitations_Types

extension Amazon.SellingPartner.Solicitations.Path {
    public struct Orders: Sendable {
        package let contract: AmazonSellingPartnerSolicitationsContracts.API
    }
}

extension Amazon.SellingPartner.Solicitations.Path {
    public var orders: Amazon.SellingPartner.Solicitations.Path.Orders { .init(contract: contract) }
}
