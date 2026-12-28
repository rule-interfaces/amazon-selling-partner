public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.FulfillmentInbound.Path {
    public struct Operation: Sendable {
        package let contract: AmazonSellingPartnerFulfillmentInboundContracts.API
        package let operationId: String
    }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path {
    public func operation(_ operationId: String) -> Amazon.SellingPartner.FulfillmentInbound.Path.Operation { .init(contract: contract, operationId: operationId) }
}

extension Amazon.SellingPartner.FulfillmentInbound.Path.Operation {
    public func get() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure) -> Amazon.SellingPartner.FulfillmentInbound.InboundOperationStatus {
        try await self.contract.operations.get(operationId: self.operationId).body
    }

    public func getReply() async throws(Amazon.SellingPartner.FulfillmentInbound.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerFulfillmentInboundContracts.API.Operations.Reply.GetHeaders, Amazon.SellingPartner.FulfillmentInbound.InboundOperationStatus>
    {
        try await self.contract.operations.get(operationId: self.operationId)
    }
}
