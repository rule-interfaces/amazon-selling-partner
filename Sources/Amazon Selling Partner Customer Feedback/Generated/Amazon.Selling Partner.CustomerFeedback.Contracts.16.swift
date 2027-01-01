public import Amazon_Selling_Partner_Customer_Feedback_Types

extension Amazon.`Selling Partner`.CustomerFeedback.Path {
    public struct BrowseNodes: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
    }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path {
    public var browseNodes: Amazon.`Selling Partner`.CustomerFeedback.Path.BrowseNodes { .init(contract: contract) }
}
