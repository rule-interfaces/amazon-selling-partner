public import Amazon_Selling_Partner_A_Plus_Content_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.APlusContent.Path {
    public struct ContentDocument: Sendable {
        package let contract: AmazonSellingPartnerAPlusContentContracts.API
        package let contentReferenceKey: String
    }
}

extension Amazon.SellingPartner.APlusContent.Path {
    public func contentDocument(_ contentReferenceKey: String) -> Amazon.SellingPartner.APlusContent.Path.ContentDocument { .init(contract: contract, contentReferenceKey: contentReferenceKey) }
}

extension Amazon.SellingPartner.APlusContent.Path.ContentDocument {
    public func get(
        marketplaceId: String,
        includedDataSet: Amazon.SellingPartner.APlusContent.Joined<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.GetQuery.IncludedDataSet>
    ) async throws(Amazon.SellingPartner.APlusContent.Failure) -> Amazon.SellingPartner.APlusContent.GetContentDocumentResponse {
        try await self.contract.contentDocuments.get(
            contentReferenceKey: self.contentReferenceKey,
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.GetQuery(marketplaceId: marketplaceId, includedDataSet: includedDataSet)
        ).body
    }

    public func update(
        marketplaceId: String,
        contentDocument: Amazon.SellingPartner.APlusContent.ContentDocument
    ) async throws(Amazon.SellingPartner.APlusContent.Failure) -> Amazon.SellingPartner.APlusContent.PostContentDocumentResponse {
        try await self.contract.contentDocuments.update(
            contentReferenceKey: self.contentReferenceKey,
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.UpdateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.Update(contentDocument: contentDocument)
        ).body
    }

    public func submit(marketplaceId: String) async throws(Amazon.SellingPartner.APlusContent.Failure) -> Amazon.SellingPartner.APlusContent.PostContentDocumentApprovalSubmissionResponse {
        try await self.contract.contentDocuments.submit(
            contentReferenceKey: self.contentReferenceKey,
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.SubmitQuery(marketplaceId: marketplaceId)
        ).body
    }

    public func suspend(marketplaceId: String) async throws(Amazon.SellingPartner.APlusContent.Failure) -> Amazon.SellingPartner.APlusContent.PostContentDocumentSuspendSubmissionResponse {
        try await self.contract.contentDocuments.suspend(
            contentReferenceKey: self.contentReferenceKey,
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.SuspendQuery(marketplaceId: marketplaceId)
        ).body
    }

    public func getReply(
        marketplaceId: String,
        includedDataSet: Amazon.SellingPartner.APlusContent.Joined<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.GetQuery.IncludedDataSet>
    ) async throws(Amazon.SellingPartner.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.GetHeaders, Amazon.SellingPartner.APlusContent.GetContentDocumentResponse>
    {
        try await self.contract.contentDocuments.get(
            contentReferenceKey: self.contentReferenceKey,
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.GetQuery(marketplaceId: marketplaceId, includedDataSet: includedDataSet)
        )
    }

    public func updateReply(
        marketplaceId: String,
        contentDocument: Amazon.SellingPartner.APlusContent.ContentDocument
    ) async throws(Amazon.SellingPartner.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.UpdateHeaders, Amazon.SellingPartner.APlusContent.PostContentDocumentResponse>
    {
        try await self.contract.contentDocuments.update(
            contentReferenceKey: self.contentReferenceKey,
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.UpdateQuery(marketplaceId: marketplaceId),
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.Update(contentDocument: contentDocument)
        )
    }

    public func submitReply(
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.SubmitHeaders, Amazon.SellingPartner.APlusContent.PostContentDocumentApprovalSubmissionResponse>
    {
        try await self.contract.contentDocuments.submit(
            contentReferenceKey: self.contentReferenceKey,
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.SubmitQuery(marketplaceId: marketplaceId)
        )
    }

    public func suspendReply(
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.APlusContent.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Reply.SuspendHeaders, Amazon.SellingPartner.APlusContent.PostContentDocumentSuspendSubmissionResponse>
    {
        try await self.contract.contentDocuments.suspend(
            contentReferenceKey: self.contentReferenceKey,
            AmazonSellingPartnerAPlusContentContracts.API.ContentDocuments.Request.SuspendQuery(marketplaceId: marketplaceId)
        )
    }
}
