public import Amazon_Selling_Partner_Finances_V0_Types

extension Amazon.SellingPartner.FinancesV0.Path {
    public struct FinancialEventGroup: Sendable {
        package let contract: AmazonSellingPartnerFinancesV0Contracts.API
        package let eventGroupId: String
    }
}

extension Amazon.SellingPartner.FinancesV0.Path {
    public func financialEventGroup(_ eventGroupId: String) -> Amazon.SellingPartner.FinancesV0.Path.FinancialEventGroup { .init(contract: contract, eventGroupId: eventGroupId) }
}
