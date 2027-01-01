public import Amazon_Selling_Partner_Customer_Feedback_Types

extension Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode {
    public struct Reviews: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let browseNodeId: String
    }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode {
    public var reviews: Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNode.Reviews { .init(contract: contract, browseNodeId: browseNodeId) }
}
