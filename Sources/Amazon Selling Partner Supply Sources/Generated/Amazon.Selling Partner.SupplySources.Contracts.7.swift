public import Amazon_Selling_Partner_Supply_Sources_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.SupplySources.Path.SupplySource {
    public struct Status: Sendable {
        package let contract: AmazonSellingPartnerSupplySourcesContracts.API
        package let supplySourceId: String
    }
}

extension Amazon.`Selling Partner`.SupplySources.Path.SupplySource {
    public var status: Amazon.`Selling Partner`.SupplySources.Path.SupplySource.Status { .init(contract: contract, supplySourceId: supplySourceId) }
}

extension Amazon.`Selling Partner`.SupplySources.Path.SupplySource.Status {
    public func update(
        status: AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Request.Update.Status? = nil
    ) async throws(Amazon.`Selling Partner`.SupplySources.Failure) -> Amazon.`Selling Partner`.SupplySources.ErrorList {
        try await self.contract.supplySources.status.update(
            supplySourceId: self.supplySourceId,
            AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Request.Update(status: status)
        ).body
    }

    public func updateReply(
        status: AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Request.Update.Status? = nil
    ) async throws(Amazon.`Selling Partner`.SupplySources.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Reply.UpdateHeaders, Amazon.`Selling Partner`.SupplySources.ErrorList>
    {
        try await self.contract.supplySources.status.update(supplySourceId: self.supplySourceId, AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Request.Update(status: status))
    }
}
