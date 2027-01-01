public import Amazon_Selling_Partner_Transfers_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Transfers.Path {
    public struct PaymentMethods: Sendable {
        package let contract: AmazonSellingPartnerTransfersContracts.API
    }
}

extension Amazon.`Selling Partner`.Transfers.Path {
    public var paymentMethods: Amazon.`Selling Partner`.Transfers.Path.PaymentMethods { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Transfers.Path.PaymentMethods {
    public func list(
        marketplaceId: String,
        paymentMethodTypes: Amazon.`Selling Partner`.Transfers.Joined<AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery.PaymentMethodTypes>? = nil
    ) async throws(Amazon.`Selling Partner`.Transfers.Failure) -> Amazon.`Selling Partner`.Transfers.GetPaymentMethodsResponse {
        try await self.contract.paymentMethods.list(
            AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery(marketplaceId: marketplaceId, paymentMethodTypes: paymentMethodTypes)
        ).body
    }

    public func listReply(
        marketplaceId: String,
        paymentMethodTypes: Amazon.`Selling Partner`.Transfers.Joined<AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery.PaymentMethodTypes>? = nil
    ) async throws(Amazon.`Selling Partner`.Transfers.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Reply.ListHeaders, Amazon.`Selling Partner`.Transfers.GetPaymentMethodsResponse>
    {
        try await self.contract.paymentMethods.list(AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery(marketplaceId: marketplaceId, paymentMethodTypes: paymentMethodTypes))
    }
}
