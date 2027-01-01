public import Amazon_Selling_Partner_Solicitations_Types

extension Amazon.`Selling Partner`.Solicitations.Path {
    public struct Orders: Sendable {
        package let contract: AmazonSellingPartnerSolicitationsContracts.API
    }
}

extension Amazon.`Selling Partner`.Solicitations.Path {
    public var orders: Amazon.`Selling Partner`.Solicitations.Path.Orders { .init(contract: contract) }
}
