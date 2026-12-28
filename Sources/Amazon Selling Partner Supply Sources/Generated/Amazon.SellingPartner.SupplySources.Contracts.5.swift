public import Amazon_Selling_Partner_Supply_Sources_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.SupplySources.Path {
    public struct SupplySources: Sendable {
        package let contract: AmazonSellingPartnerSupplySourcesContracts.API
    }
}

extension Amazon.SellingPartner.SupplySources.Path {
    public var supplySources: Amazon.SellingPartner.SupplySources.Path.SupplySources { .init(contract: contract) }
}

extension Amazon.SellingPartner.SupplySources.Path.SupplySources {
    public func list(nextPageToken: String? = nil, pageSize: Int64? = nil) async throws(Amazon.SellingPartner.SupplySources.Failure) -> Amazon.SellingPartner.SupplySources.GetSupplySourcesResponse {
        try await self.contract.supplySources.list(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.ListQuery(nextPageToken: nextPageToken, pageSize: pageSize)).body
    }

    public func create(
        supplySourceCode: String,
        alias: String,
        address: Amazon.SellingPartner.SupplySources.Address
    ) async throws(Amazon.SellingPartner.SupplySources.Failure) -> Amazon.SellingPartner.SupplySources.CreateSupplySourceResponse {
        try await self.contract.supplySources.create(
            AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.Create(supplySourceCode: supplySourceCode, alias: alias, address: address)
        ).body
    }

    public func listReply(
        nextPageToken: String? = nil,
        pageSize: Int64? = nil
    ) async throws(Amazon.SellingPartner.SupplySources.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.ListHeaders, Amazon.SellingPartner.SupplySources.GetSupplySourcesResponse>
    {
        try await self.contract.supplySources.list(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.ListQuery(nextPageToken: nextPageToken, pageSize: pageSize))
    }

    public func createReply(
        supplySourceCode: String,
        alias: String,
        address: Amazon.SellingPartner.SupplySources.Address
    ) async throws(Amazon.SellingPartner.SupplySources.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Reply.CreateHeaders, Amazon.SellingPartner.SupplySources.CreateSupplySourceResponse>
    {
        try await self.contract.supplySources.create(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Request.Create(supplySourceCode: supplySourceCode, alias: alias, address: address))
    }
}
