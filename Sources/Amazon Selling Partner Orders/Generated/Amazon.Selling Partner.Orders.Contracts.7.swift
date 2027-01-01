public import Amazon_Selling_Partner_Orders_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Amazon.`Selling Partner`.Orders.Path.Order {
    public struct Cancellation: Sendable {
        package let contract: AmazonSellingPartnerOrdersContracts.API
        package let orderId: String
    }
}

extension Amazon.`Selling Partner`.Orders.Path.Order {
    public var cancellation: Amazon.`Selling Partner`.Orders.Path.Order.Cancellation { .init(contract: contract, orderId: orderId) }
}

extension Amazon.`Selling Partner`.Orders.Path.Order.Cancellation {
    public func callAsFunction(
        cancelReasonCode: AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.RequestValues.CallAsFunction.CancelReasonCode
    ) async throws(Amazon.`Selling Partner`.Orders.Failure) -> JSON {
        try await self.contract.orders.cancellation(
            orderId: self.orderId,
            AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.RequestValues.CallAsFunction(cancelReasonCode: cancelReasonCode)
        ).body
    }

    public func reply(
        cancelReasonCode: AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.RequestValues.CallAsFunction.CancelReasonCode
    ) async throws(Amazon.`Selling Partner`.Orders.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.Reply.CallAsFunctionHeaders, JSON> {
        try await self.contract.orders.cancellation(orderId: self.orderId, AmazonSellingPartnerOrdersContracts.API.Orders.Cancellation.RequestValues.CallAsFunction(cancelReasonCode: cancelReasonCode))
    }
}
