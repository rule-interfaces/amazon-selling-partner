public import Amazon_Selling_Partner_Customer_Feedback_Types

extension Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode {
    public struct Returns: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let browseNodeId: String
    }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode {
    public var returns: Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode.Returns { .init(contract: contract, browseNodeId: browseNodeId) }
}
