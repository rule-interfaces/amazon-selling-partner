public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Path {
    public struct Acknowledgements: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Path {
    public var acknowledgements: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Path.Acknowledgements { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Path.Acknowledgements {
    public func submit(
        orderAcknowledgements: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.OrderAcknowledgementItem]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.TransactionId {
        try await self.contract.acknowledgements.submit(
            AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.Acknowledgements.Request.Submit(orderAcknowledgements: orderAcknowledgements)
        ).body
    }

    public func submitReply(
        orderAcknowledgements: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.OrderAcknowledgementItem]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.Acknowledgements.Reply.SubmitHeaders, Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.TransactionId>
    {
        try await self.contract.acknowledgements.submit(AmazonSellingPartnerVendorDirectFulfillmentOrdersContracts.API.Acknowledgements.Request.Submit(orderAcknowledgements: orderAcknowledgements))
    }
}
