public import Amazon_Selling_Partner_Customer_Feedback_Types

extension Amazon.SellingPartner.CustomerFeedback.Path.BrowseNode {
    public struct Returns: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let browseNodeId: String
    }
}

extension Amazon.SellingPartner.CustomerFeedback.Path.BrowseNode {
    public var returns: Amazon.SellingPartner.CustomerFeedback.Path.BrowseNode.Returns { .init(contract: contract, browseNodeId: browseNodeId) }
}
