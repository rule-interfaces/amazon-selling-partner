public import Amazon_Selling_Partner_Customer_Feedback_Types

extension Amazon.SellingPartner.CustomerFeedback.Path {
    public struct BrowseNode: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let browseNodeId: String
    }
}

extension Amazon.SellingPartner.CustomerFeedback.Path {
    public func browseNode(_ browseNodeId: String) -> Amazon.SellingPartner.CustomerFeedback.Path.BrowseNode { .init(contract: contract, browseNodeId: browseNodeId) }
}
