public import Amazon_Selling_Partner_Finances_V0_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FinancesV0.Path.Order {
    public struct FinancialEvents: Sendable {
        package let contract: AmazonSellingPartnerFinancesV0Contracts.API
        package let orderId: String
    }
}

extension Amazon.`Selling Partner`.FinancesV0.Path.Order {
    public var financialEvents: Amazon.`Selling Partner`.FinancesV0.Path.Order.FinancialEvents { .init(contract: contract, orderId: orderId) }
}

extension Amazon.`Selling Partner`.FinancesV0.Path.Order.FinancialEvents {
    @available(*, deprecated, message: "Amazon removes it on 27 August 2027. Use Finances.")
    public func list(
        maxResultsPerPage: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FinancesV0.Failure) -> Amazon.`Selling Partner`.FinancesV0.ListFinancialEventsResponse {
        try await self.contract.orders.financialEvents.list(
            orderId: self.orderId,
            AmazonSellingPartnerFinancesV0Contracts.API.Orders.FinancialEvents.Request.ListQuery(maxResultsPerPage: maxResultsPerPage, nextToken: nextToken)
        ).body
    }

    @available(*, deprecated, message: "Amazon removes it on 27 August 2027. Use Finances.")
    public func listReply(
        maxResultsPerPage: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.`Selling Partner`.FinancesV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFinancesV0Contracts.API.Orders.FinancialEvents.Reply.ListHeaders, Amazon.`Selling Partner`.FinancesV0.ListFinancialEventsResponse>
    {
        try await self.contract.orders.financialEvents.list(
            orderId: self.orderId,
            AmazonSellingPartnerFinancesV0Contracts.API.Orders.FinancialEvents.Request.ListQuery(maxResultsPerPage: maxResultsPerPage, nextToken: nextToken)
        )
    }
}
