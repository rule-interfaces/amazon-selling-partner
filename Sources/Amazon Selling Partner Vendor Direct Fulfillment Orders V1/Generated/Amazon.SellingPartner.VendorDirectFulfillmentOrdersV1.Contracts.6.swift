public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders_V1_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Path {
    public struct Acknowledgements: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Path {
    public var acknowledgements: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Path.Acknowledgements { .init(contract: contract) }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Path.Acknowledgements {
    public func submit(
        orderAcknowledgements: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.OrderAcknowledgementItem]? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.SubmitAcknowledgementResponse {
        try await self.contract.acknowledgements.submit(
            AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.Acknowledgements.Request.Submit(orderAcknowledgements: orderAcknowledgements)
        ).body
    }

    public func submitReply(
        orderAcknowledgements: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.OrderAcknowledgementItem]? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.Acknowledgements.Reply.SubmitHeaders,
            Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.SubmitAcknowledgementResponse
        >
    {
        try await self.contract.acknowledgements.submit(AmazonSellingPartnerVendorDirectFulfillmentOrdersV1Contracts.API.Acknowledgements.Request.Submit(orderAcknowledgements: orderAcknowledgements))
    }
}
