public import Amazon_Selling_Partner_Customer_Feedback_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.CustomerFeedback.Path.Item {
    public struct BrowseNode: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let asin: String
    }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path.Item {
    public var browseNode: Amazon.`Selling Partner`.CustomerFeedback.Path.Item.BrowseNode { .init(contract: contract, asin: asin) }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path.Item.BrowseNode {
    public func get(marketplaceId: String) async throws(Amazon.`Selling Partner`.CustomerFeedback.Failure) -> Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeResponse? {
        try await self.contract.items.browseNode.get(asin: self.asin, AmazonSellingPartnerCustomerFeedbackContracts.API.Items.BrowseNode.Request.GetQuery(marketplaceId: marketplaceId)).body
    }

    public func getReply(
        marketplaceId: String
    ) async throws(Amazon.`Selling Partner`.CustomerFeedback.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerCustomerFeedbackContracts.API.Items.BrowseNode.Reply.GetHeaders, Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeResponse?>
    {
        try await self.contract.items.browseNode.get(asin: self.asin, AmazonSellingPartnerCustomerFeedbackContracts.API.Items.BrowseNode.Request.GetQuery(marketplaceId: marketplaceId))
    }
}
