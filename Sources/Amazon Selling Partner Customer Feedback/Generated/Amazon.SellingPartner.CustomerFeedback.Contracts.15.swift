public import Amazon_Selling_Partner_Customer_Feedback_Types

extension Amazon.SellingPartner.CustomerFeedback.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
    }
}

extension Amazon.SellingPartner.CustomerFeedback.Path {
    public var items: Amazon.SellingPartner.CustomerFeedback.Path.Items { .init(contract: contract) }
}
