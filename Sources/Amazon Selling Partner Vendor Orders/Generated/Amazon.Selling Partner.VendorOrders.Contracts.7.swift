public import Amazon_Selling_Partner_Vendor_Orders_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorOrders.Path {
    public struct Acknowledgements: Sendable {
        package let contract: AmazonSellingPartnerVendorOrdersContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorOrders.Path {
    public var acknowledgements: Amazon.`Selling Partner`.VendorOrders.Path.Acknowledgements { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorOrders.Path.Acknowledgements {
    public func submit(
        acknowledgements: [Amazon.`Selling Partner`.VendorOrders.OrderAcknowledgement]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorOrders.Failure) -> Amazon.`Selling Partner`.VendorOrders.SubmitAcknowledgementResponse {
        try await self.contract.acknowledgements.submit(AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Request.Submit(acknowledgements: acknowledgements)).body
    }

    public func submitReply(
        acknowledgements: [Amazon.`Selling Partner`.VendorOrders.OrderAcknowledgement]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorOrders.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Reply.SubmitHeaders, Amazon.`Selling Partner`.VendorOrders.SubmitAcknowledgementResponse>
    {
        try await self.contract.acknowledgements.submit(AmazonSellingPartnerVendorOrdersContracts.API.Acknowledgements.Request.Submit(acknowledgements: acknowledgements))
    }
}
