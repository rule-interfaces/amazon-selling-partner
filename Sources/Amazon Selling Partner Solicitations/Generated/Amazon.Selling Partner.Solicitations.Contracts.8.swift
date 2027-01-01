public import Amazon_Selling_Partner_Solicitations_Types

extension Amazon.`Selling Partner`.Solicitations.Path.Order {
    public struct Solicitations: Sendable {
        package let contract: AmazonSellingPartnerSolicitationsContracts.API
        package let amazonOrderId: String
    }
}

extension Amazon.`Selling Partner`.Solicitations.Path.Order {
    public var solicitations: Amazon.`Selling Partner`.Solicitations.Path.Order.Solicitations { .init(contract: contract, amazonOrderId: amazonOrderId) }
}
