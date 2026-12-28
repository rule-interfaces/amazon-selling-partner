public import Amazon_Selling_Partner_Orders_V0_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.OrdersV0.Path.Order {
    public struct RegulatedInfo: Sendable {
        package let contract: AmazonSellingPartnerOrdersV0Contracts.API
        package let orderId: String
    }
}

extension Amazon.SellingPartner.OrdersV0.Path.Order {
    public var regulatedInfo: Amazon.SellingPartner.OrdersV0.Path.Order.RegulatedInfo { .init(contract: contract, orderId: orderId) }
}

extension Amazon.SellingPartner.OrdersV0.Path.Order.RegulatedInfo {
    public func get() async throws(Amazon.SellingPartner.OrdersV0.Failure) -> Amazon.SellingPartner.OrdersV0.GetOrderRegulatedInfoResponse {
        try await self.contract.orders.regulatedInfo.get(orderId: self.orderId).body
    }

    public func update(regulatedOrderVerificationStatus: Amazon.SellingPartner.OrdersV0.UpdateVerificationStatusRequestBody) async throws(Amazon.SellingPartner.OrdersV0.Failure) {
        _ = try await self.contract.orders.regulatedInfo.update(
            orderId: self.orderId,
            AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Request.Update(regulatedOrderVerificationStatus: regulatedOrderVerificationStatus)
        )
    }

    public func getReply() async throws(Amazon.SellingPartner.OrdersV0.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply.GetHeaders, Amazon.SellingPartner.OrdersV0.GetOrderRegulatedInfoResponse>
    {
        try await self.contract.orders.regulatedInfo.get(orderId: self.orderId)
    }

    public func updateReply(
        regulatedOrderVerificationStatus: Amazon.SellingPartner.OrdersV0.UpdateVerificationStatusRequestBody
    ) async throws(Amazon.SellingPartner.OrdersV0.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Reply.UpdateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.orders.regulatedInfo.update(
            orderId: self.orderId,
            AmazonSellingPartnerOrdersV0Contracts.API.Orders.RegulatedInfo.Request.Update(regulatedOrderVerificationStatus: regulatedOrderVerificationStatus)
        )
    }
}
