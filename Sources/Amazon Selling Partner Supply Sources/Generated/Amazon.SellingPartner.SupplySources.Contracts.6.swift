public import Amazon_Selling_Partner_Supply_Sources_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.SupplySources.Path {
    public struct SupplySource: Sendable {
        package let contract: AmazonSellingPartnerSupplySourcesContracts.API
        package let supplySourceId: String
    }
}

extension Amazon.SellingPartner.SupplySources.Path {
    public func supplySource(_ supplySourceId: String) -> Amazon.SellingPartner.SupplySources.Path.SupplySource { .init(contract: contract, supplySourceId: supplySourceId) }
}

extension Amazon.SellingPartner.SupplySources.Path.SupplySource {
    public func get() async throws(Amazon.SellingPartner.SupplySources.Failure) -> Amazon.SellingPartner.SupplySources.SupplySource {
        try await self.contract.supplySources.get(supplySourceId: self.supplySourceId).body
    }

    public func update(
        alias: String? = nil,
        configuration: Amazon.SellingPartner.SupplySources.SupplySourceConfiguration? = nil,
        capabilities: Amazon.SellingPartner.SupplySources.SupplySourceCapabilities? = nil
    ) async throws(Amazon.SellingPartner.SupplySources.Failure) -> Amazon.SellingPartner.SupplySources.ErrorList {
        try await self.contract.supplySources.update(
            supplySourceId: self.supplySourceId,
            AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.Update(alias: alias, configuration: configuration, capabilities: capabilities)
        ).body
    }

    public func archive() async throws(Amazon.SellingPartner.SupplySources.Failure) -> Amazon.SellingPartner.SupplySources.ErrorList {
        try await self.contract.supplySources.archive(supplySourceId: self.supplySourceId).body
    }

    public func getReply() async throws(Amazon.SellingPartner.SupplySources.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.GetHeaders, Amazon.SellingPartner.SupplySources.SupplySource>
    {
        try await self.contract.supplySources.get(supplySourceId: self.supplySourceId)
    }

    public func updateReply(
        alias: String? = nil,
        configuration: Amazon.SellingPartner.SupplySources.SupplySourceConfiguration? = nil,
        capabilities: Amazon.SellingPartner.SupplySources.SupplySourceCapabilities? = nil
    ) async throws(Amazon.SellingPartner.SupplySources.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.UpdateHeaders, Amazon.SellingPartner.SupplySources.ErrorList>
    {
        try await self.contract.supplySources.update(
            supplySourceId: self.supplySourceId,
            AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.Update(alias: alias, configuration: configuration, capabilities: capabilities)
        )
    }

    public func archiveReply() async throws(Amazon.SellingPartner.SupplySources.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.ArchiveHeaders, Amazon.SellingPartner.SupplySources.ErrorList>
    {
        try await self.contract.supplySources.archive(supplySourceId: self.supplySourceId)
    }
}
