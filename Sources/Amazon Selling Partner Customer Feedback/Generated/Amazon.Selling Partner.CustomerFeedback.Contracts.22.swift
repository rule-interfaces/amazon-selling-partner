public import Amazon_Selling_Partner_Customer_Feedback_Types

extension Amazon.`Selling Partner`.CustomerFeedback.Path {
    public struct BrowseNode: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let browseNodeId: String
    }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path {
    public func browseNode(_ browseNodeId: String) -> Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode { .init(contract: contract, browseNodeId: browseNodeId) }
}
