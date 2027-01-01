public import Amazon_Selling_Partner_Supply_Sources_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.SupplySources.Path {
    public struct SupplySource: Sendable {
        package let contract: AmazonSellingPartnerSupplySourcesContracts.API
        package let supplySourceId: String
    }
}

extension Amazon.`Selling Partner`.SupplySources.Path {
    public func supplySource(_ supplySourceId: String) -> Amazon.`Selling Partner`.SupplySources.Path.SupplySource { .init(contract: contract, supplySourceId: supplySourceId) }
}

extension Amazon.`Selling Partner`.SupplySources.Path.SupplySource {
    public func get() async throws(Amazon.`Selling Partner`.SupplySources.Failure) -> Amazon.`Selling Partner`.SupplySources.SupplySource {
        try await self.contract.supplySources.get(supplySourceId: self.supplySourceId).body
    }

    public func update(
        alias: String? = nil,
        configuration: Amazon.`Selling Partner`.SupplySources.SupplySourceConfiguration? = nil,
        capabilities: Amazon.`Selling Partner`.SupplySources.SupplySourceCapabilities? = nil
    ) async throws(Amazon.`Selling Partner`.SupplySources.Failure) -> Amazon.`Selling Partner`.SupplySources.ErrorList {
        try await self.contract.supplySources.update(
            supplySourceId: self.supplySourceId,
            AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.Update(alias: alias, configuration: configuration, capabilities: capabilities)
        ).body
    }

    public func archive() async throws(Amazon.`Selling Partner`.SupplySources.Failure) -> Amazon.`Selling Partner`.SupplySources.ErrorList {
        try await self.contract.supplySources.archive(supplySourceId: self.supplySourceId).body
    }

    public func getReply() async throws(Amazon.`Selling Partner`.SupplySources.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.GetHeaders, Amazon.`Selling Partner`.SupplySources.SupplySource>
    {
        try await self.contract.supplySources.get(supplySourceId: self.supplySourceId)
    }

    public func updateReply(
        alias: String? = nil,
        configuration: Amazon.`Selling Partner`.SupplySources.SupplySourceConfiguration? = nil,
        capabilities: Amazon.`Selling Partner`.SupplySources.SupplySourceCapabilities? = nil
    ) async throws(Amazon.`Selling Partner`.SupplySources.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.UpdateHeaders, Amazon.`Selling Partner`.SupplySources.ErrorList>
    {
        try await self.contract.supplySources.update(
            supplySourceId: self.supplySourceId,
            AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.Update(alias: alias, configuration: configuration, capabilities: capabilities)
        )
    }

    public func archiveReply() async throws(Amazon.`Selling Partner`.SupplySources.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.ArchiveHeaders, Amazon.`Selling Partner`.SupplySources.ErrorList>
    {
        try await self.contract.supplySources.archive(supplySourceId: self.supplySourceId)
    }
}
