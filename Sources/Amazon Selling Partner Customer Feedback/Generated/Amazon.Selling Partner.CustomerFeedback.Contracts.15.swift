public import Amazon_Selling_Partner_Customer_Feedback_Types

extension Amazon.`Selling Partner`.CustomerFeedback.Path {
    public struct Items: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
    }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path {
    public var items: Amazon.`Selling Partner`.CustomerFeedback.Path.Items { .init(contract: contract) }
}
