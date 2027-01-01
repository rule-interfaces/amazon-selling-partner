public import Amazon_Selling_Partner_Finance_Remittance_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FinanceRemittance.Path {
    public struct Remittances: Sendable {
        package let contract: AmazonSellingPartnerFinanceRemittanceContracts.API
    }
}

extension Amazon.`Selling Partner`.FinanceRemittance.Path {
    public var remittances: Amazon.`Selling Partner`.FinanceRemittance.Path.Remittances { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.FinanceRemittance.Path.Remittances {
    public func list(
        marketplaceId: String,
        startDate: String? = nil,
        endDate: String? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FinanceRemittance.Failure) -> Amazon.`Selling Partner`.FinanceRemittance.GetRemittancesResponse {
        try await self.contract.remittances.list(
            AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Request.ListQuery(marketplaceId: marketplaceId, startDate: startDate, endDate: endDate, nextToken: nextToken)
        ).body
    }

    public func listReply(
        marketplaceId: String,
        startDate: String? = nil,
        endDate: String? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FinanceRemittance.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply.ListHeaders, Amazon.`Selling Partner`.FinanceRemittance.GetRemittancesResponse>
    {
        try await self.contract.remittances.list(
            AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Request.ListQuery(marketplaceId: marketplaceId, startDate: startDate, endDate: endDate, nextToken: nextToken)
        )
    }
}
