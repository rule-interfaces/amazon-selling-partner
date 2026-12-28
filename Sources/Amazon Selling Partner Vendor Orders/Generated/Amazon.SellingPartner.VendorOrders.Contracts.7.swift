public import Amazon_Selling_Partner_Vendor_Orders_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorOrders.Path {
    public struct Acknowledgements: Sendable {
        package let contract: AmazonSellingPartnerVendorOrdersContracts.API
    }
}

extension Amazon.SellingPartner.VendorOrders.Path {
    public var acknowledgements: Amazon.SellingPartner.VendorOrders.Path.Acknowledgements { .init(contract: contract) }
}

extension Amazon.SellingPartner.VendorOrders.Path.Acknowledgements {
    public func submit(
        acknowledgements: [Amazon.SellingPartner.VendorOrders.OrderAcknowledgement]? = nil
    ) async throws(Amazon.SellingPartner.VendorOrders.Failure) -> Amazon.SellingPartner.VendorOrders.SubmitAcknowledgementResponse {
        try await self.contract.acknowledgements.submit(AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Request.Submit(acknowledgements: acknowledgements)).body
    }

    public func submitReply(
        acknowledgements: [Amazon.SellingPartner.VendorOrders.OrderAcknowledgement]? = nil
    ) async throws(Amazon.SellingPartner.VendorOrders.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Reply.SubmitHeaders, Amazon.SellingPartner.VendorOrders.SubmitAcknowledgementResponse>
    {
        try await self.contract.acknowledgements.submit(AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Request.Submit(acknowledgements: acknowledgements))
    }
}
