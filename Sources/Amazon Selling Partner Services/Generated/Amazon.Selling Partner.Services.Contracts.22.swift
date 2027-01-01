public import Amazon_Selling_Partner_Services_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Services.Path {
    public struct Documents: Sendable {
        package let contract: AmazonSellingPartnerServicesContracts.API
    }
}

extension Amazon.`Selling Partner`.Services.Path {
    public var documents: Amazon.`Selling Partner`.Services.Path.Documents { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Services.Path.Documents {
    public func create(
        contentType: AmazonSellingPartnerServicesContracts.API.Documents.Request.Create.ContentType,
        contentLength: Int64,
        contentMd5: String? = nil
    ) async throws(Amazon.`Selling Partner`.Services.Failure) -> Amazon.`Selling Partner`.Services.CreateServiceDocumentUploadDestination {
        try await self.contract.documents.create(
            AmazonSellingPartnerServicesContracts.API.Documents.Request.Create(contentType: contentType, contentLength: contentLength, contentMd5: contentMd5)
        ).body
    }

    public func createReply(
        contentType: AmazonSellingPartnerServicesContracts.API.Documents.Request.Create.ContentType,
        contentLength: Int64,
        contentMd5: String? = nil
    ) async throws(Amazon.`Selling Partner`.Services.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerServicesContracts.API.Documents.Reply.CreateHeaders, Amazon.`Selling Partner`.Services.CreateServiceDocumentUploadDestination>
    {
        try await self.contract.documents.create(AmazonSellingPartnerServicesContracts.API.Documents.Request.Create(contentType: contentType, contentLength: contentLength, contentMd5: contentMd5))
    }
}
