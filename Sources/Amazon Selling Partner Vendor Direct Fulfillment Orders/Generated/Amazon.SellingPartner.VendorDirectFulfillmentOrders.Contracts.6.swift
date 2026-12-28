public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders.Path {
    public struct Acknowledgements: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders.Path {
    public var acknowledgements: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Path.Acknowledgements { .init(contract: contract) }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders.Path.Acknowledgements {
    public func submit(
        orderAcknowledgements: [Amazon.SellingPartner.VendorDirectFulfillmentOrders.OrderAcknowledgementItem]? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentOrders.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentOrders.TransactionId {
        try await self.contract.acknowledgements.submit(
            AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.Acknowledgements.Request.Submit(orderAcknowledgements: orderAcknowledgements)
        ).body
    }

    public func submitReply(
        orderAcknowledgements: [Amazon.SellingPartner.VendorDirectFulfillmentOrders.OrderAcknowledgementItem]? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentOrders.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.Acknowledgements.Reply.SubmitHeaders, Amazon.SellingPartner.VendorDirectFulfillmentOrders.TransactionId>
    {
        try await self.contract.acknowledgements.submit(AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.Acknowledgements.Request.Submit(orderAcknowledgements: orderAcknowledgements))
    }
}
