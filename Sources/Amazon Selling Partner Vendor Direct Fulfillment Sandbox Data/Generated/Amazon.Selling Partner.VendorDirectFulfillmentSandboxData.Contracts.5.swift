public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Sandbox_Data_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Path {
    public struct Orders: Sendable {
        package let contract: AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Path {
    public var orders: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Path.Orders { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Path.Orders {
    public func generate(
        orders: [Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.OrderScenarioRequest]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Failure) -> Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TransactionReference {
        try await self.contract.orders.generate(AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Request.Generate(orders: orders)).body
    }

    public func generateReply(
        orders: [Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.OrderScenarioRequest]? = nil
    ) async throws(Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Failure)
        -> HTTP.Reply.Message<
            AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Reply.GenerateHeaders,
            Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TransactionReference
        >
    {
        try await self.contract.orders.generate(AmazonSellingPartnerVendorDirectFulfillmentSandboxDataContracts.API.Orders.Request.Generate(orders: orders))
    }
}
