public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Sandbox_Data_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Path {
    public struct Orders: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API
    }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Path {
    public var orders: Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Path.Orders { .init(contract: contract) }
}

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Path.Orders {
    public func generate(
        orders: [Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.OrderScenarioRequest]? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Failure) -> Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.TransactionReference {
        try await self.contract.orders.generate(AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Request.Generate(orders: orders)).body
    }

    public func generateReply(
        orders: [Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.OrderScenarioRequest]? = nil
    ) async throws(Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Reply.GenerateHeaders,
            Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.TransactionReference
        >
    {
        try await self.contract.orders.generate(AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Request.Generate(orders: orders))
    }
}
