public import Amazon_Selling_Partner_Transfers_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Transfers.Path {
    public struct PaymentMethods: Sendable {
        package let contract: AmazonSellingPartnerTransfersContracts.API
    }
}

extension Amazon.SellingPartner.Transfers.Path {
    public var paymentMethods: Amazon.SellingPartner.Transfers.Path.PaymentMethods { .init(contract: contract) }
}

extension Amazon.SellingPartner.Transfers.Path.PaymentMethods {
    public func list(
        marketplaceId: String,
        paymentMethodTypes: Amazon.SellingPartner.Transfers.Joined<AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery.PaymentMethodTypes>? = nil
    ) async throws(Amazon.SellingPartner.Transfers.Failure) -> Amazon.SellingPartner.Transfers.GetPaymentMethodsResponse {
        try await self.contract.paymentMethods.list(
            AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery(marketplaceId: marketplaceId, paymentMethodTypes: paymentMethodTypes)
        ).body
    }

    public func listReply(
        marketplaceId: String,
        paymentMethodTypes: Amazon.SellingPartner.Transfers.Joined<AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery.PaymentMethodTypes>? = nil
    ) async throws(Amazon.SellingPartner.Transfers.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Reply.ListHeaders, Amazon.SellingPartner.Transfers.GetPaymentMethodsResponse>
    {
        try await self.contract.paymentMethods.list(AmazonSellingPartnerTransfersContracts.API.PaymentMethods.Request.ListQuery(marketplaceId: marketplaceId, paymentMethodTypes: paymentMethodTypes))
    }
}
