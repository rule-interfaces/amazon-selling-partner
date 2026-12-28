public import Amazon_Selling_Partner_Customer_Feedback_Types

extension Amazon.SellingPartner.CustomerFeedback.Path {
    public struct BrowseNodes: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
    }
}

extension Amazon.SellingPartner.CustomerFeedback.Path {
    public var browseNodes: Amazon.SellingPartner.CustomerFeedback.Path.BrowseNodes { .init(contract: contract) }
}
