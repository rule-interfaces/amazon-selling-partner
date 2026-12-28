public import Amazon_Selling_Partner_Customer_Feedback_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.CustomerFeedback.Path.Item {
    public struct BrowseNode: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let asin: String
    }
}

extension Amazon.SellingPartner.CustomerFeedback.Path.Item {
    public var browseNode: Amazon.SellingPartner.CustomerFeedback.Path.Item.BrowseNode { .init(contract: contract, asin: asin) }
}

extension Amazon.SellingPartner.CustomerFeedback.Path.Item.BrowseNode {
    public func get(marketplaceId: String) async throws(Amazon.SellingPartner.CustomerFeedback.Failure) -> AmazonSellingPartnerCustomerFeedbackContracts.API.Items.BrowseNode.Reply.GetReply {
        try await self.contract.items.browseNode.get(asin: self.asin, AmazonSellingPartnerCustomerFeedbackContracts.API.Items.BrowseNode.Request.GetQuery(marketplaceId: marketplaceId)).body
    }

    public func getReply(
        marketplaceId: String
    ) async throws(Amazon.SellingPartner.CustomerFeedback.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerCustomerFeedbackContracts.API.Items.BrowseNode.Reply.GetHeaders, AmazonSellingPartnerCustomerFeedbackContracts.API.Items.BrowseNode.Reply.GetReply>
    {
        try await self.contract.items.browseNode.get(asin: self.asin, AmazonSellingPartnerCustomerFeedbackContracts.API.Items.BrowseNode.Request.GetQuery(marketplaceId: marketplaceId))
    }
}
