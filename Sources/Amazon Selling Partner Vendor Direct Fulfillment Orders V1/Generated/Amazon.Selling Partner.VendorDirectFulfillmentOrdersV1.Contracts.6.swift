public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders_V1_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Path {
    public struct Acknowledgements: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Path {
    public var acknowledgements: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Path.Acknowledgements { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Path.Acknowledgements {
    public func submit(
        orderAcknowledgements: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderAcknowledgementItem]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.SubmitAcknowledgementResponse {
        try await self.contract.acknowledgements.submit(
            AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.Acknowledgements.Request.Submit(orderAcknowledgements: orderAcknowledgements)
        ).body
    }

    public func submitReply(
        orderAcknowledgements: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderAcknowledgementItem]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.Acknowledgements.Reply.SubmitHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.SubmitAcknowledgementResponse
        >
    {
        try await self.contract.acknowledgements.submit(AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.Acknowledgements.Request.Submit(orderAcknowledgements: orderAcknowledgements))
    }
}
