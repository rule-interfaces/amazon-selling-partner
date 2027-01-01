public import Amazon_Selling_Partner_Finances_V0_Types

extension Amazon.`Selling Partner`.FinancesV0.Path {
    public struct Orders: Sendable {
        package let contract: AmazonSellingPartnerFinancesV0Contracts.API
    }
}

extension Amazon.`Selling Partner`.FinancesV0.Path {
    public var orders: Amazon.`Selling Partner`.FinancesV0.Path.Orders { .init(contract: contract) }
}
