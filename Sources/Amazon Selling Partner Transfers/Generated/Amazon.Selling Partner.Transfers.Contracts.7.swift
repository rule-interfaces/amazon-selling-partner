public import Amazon_Selling_Partner_Transfers_Types
public import Form
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Transfers.Path.Payouts {
    public struct Expected: Sendable {
        package let contract: AmazonSellingPartnerTransfersContracts.API
    }
}

extension Amazon.`Selling Partner`.Transfers.Path.Payouts {
    public var expected: Amazon.`Selling Partner`.Transfers.Path.Payouts.Expected { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Transfers.Path.Payouts.Expected {
    public func list(
        marketplaceIds: Amazon.`Selling Partner`.Transfers.Joined<String>? = nil,
        accountType: String? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.Transfers.Failure) -> Amazon.`Selling Partner`.Transfers.ListExpectedPayoutsResponse {
        try await self.contract.payouts.expected.list(
            AmazonSellingPartnerTransfersContracts.API.Payouts.Expected.Request.ListQuery(marketplaceIds: marketplaceIds, accountType: accountType, nextToken: nextToken)
        ).body
    }

    public func listReply(
        marketplaceIds: Amazon.`Selling Partner`.Transfers.Joined<String>? = nil,
        accountType: String? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.Transfers.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerTransfersContracts.API.Payouts.Expected.Reply.ListHeaders, Amazon.`Selling Partner`.Transfers.ListExpectedPayoutsResponse>
    {
        try await self.contract.payouts.expected.list(
            AmazonSellingPartnerTransfersContracts.API.Payouts.Expected.Request.ListQuery(marketplaceIds: marketplaceIds, accountType: accountType, nextToken: nextToken)
        )
    }
}
