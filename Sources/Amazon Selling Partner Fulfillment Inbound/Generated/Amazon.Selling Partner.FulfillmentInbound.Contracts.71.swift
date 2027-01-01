public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.FulfillmentInbound.Path {
    public struct Operation: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let operationId: String
    }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path {
    public func operation(_ operationId: String) -> Amazon.`Selling Partner`.FulfillmentInbound.Path.Operation { .init(contract: contract, operationId: operationId) }
}

extension Amazon.`Selling Partner`.FulfillmentInbound.Path.Operation {
    public func get() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure) -> Amazon.`Selling Partner`.FulfillmentInbound.InboundOperationStatus {
        try await self.contract.operations.get(operationId: self.operationId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.Operations.Reply.GetHeaders, Amazon.`Selling Partner`.FulfillmentInbound.InboundOperationStatus>
    {
        try await self.contract.operations.get(operationId: self.operationId)
    }
}
