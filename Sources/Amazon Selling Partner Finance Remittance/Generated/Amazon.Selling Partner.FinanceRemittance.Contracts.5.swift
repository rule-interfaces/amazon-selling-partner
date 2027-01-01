public import Amazon_Selling_Partner_Finance_Remittance_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FinanceRemittance.Path {
    public struct Remittance: Sendable {
        package let contract: AmazonSellingPartnerFinanceRemittanceContracts.API
        package let uniquePaymentId: String
    }
}

extension Amazon.`Selling Partner`.FinanceRemittance.Path {
    public func remittance(_ uniquePaymentId: String) -> Amazon.`Selling Partner`.FinanceRemittance.Path.Remittance { .init(contract: contract, uniquePaymentId: uniquePaymentId) }
}

extension Amazon.`Selling Partner`.FinanceRemittance.Path.Remittance {
    public func get(
        marketplaceId: String,
        nextTokenForLineItems: String? = nil
    ) async throws(Amazon.`Selling Partner`.FinanceRemittance.Failure) -> Amazon.`Selling Partner`.FinanceRemittance.GetRemittanceResponse {
        try await self.contract.remittances.get(
            uniquePaymentId: self.uniquePaymentId,
            AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Request.GetQuery(marketplaceId: marketplaceId, nextTokenForLineItems: nextTokenForLineItems)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        nextTokenForLineItems: String? = nil
    ) async throws(Amazon.`Selling Partner`.FinanceRemittance.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply.GetHeaders, Amazon.`Selling Partner`.FinanceRemittance.GetRemittanceResponse>
    {
        try await self.contract.remittances.get(
            uniquePaymentId: self.uniquePaymentId,
            AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Request.GetQuery(marketplaceId: marketplaceId, nextTokenForLineItems: nextTokenForLineItems)
        )
    }
}
