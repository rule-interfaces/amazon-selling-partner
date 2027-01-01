public import Amazon_Selling_Partner_Finances_V0_Types

extension Amazon.`Selling Partner`.FinancesV0.Path {
    public struct Order: Sendable {
        package let contract: AmazonSellingPartnerFinancesV0Contracts.API
        package let orderId: String
    }
}

extension Amazon.`Selling Partner`.FinancesV0.Path {
    public func order(_ orderId: String) -> Amazon.`Selling Partner`.FinancesV0.Path.Order { .init(contract: contract, orderId: orderId) }
}
