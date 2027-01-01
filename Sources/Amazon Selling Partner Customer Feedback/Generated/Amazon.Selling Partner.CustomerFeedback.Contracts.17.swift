public import Amazon_Selling_Partner_Customer_Feedback_Types

extension Amazon.`Selling Partner`.CustomerFeedback.Path {
    public struct Item: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let asin: String
    }
}

extension Amazon.`Selling Partner`.CustomerFeedback.Path {
    public func item(_ asin: String) -> Amazon.`Selling Partner`.CustomerFeedback.Path.Item { .init(contract: contract, asin: asin) }
}
