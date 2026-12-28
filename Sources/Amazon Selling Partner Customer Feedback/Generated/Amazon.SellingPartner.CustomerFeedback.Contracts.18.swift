public import Amazon_Selling_Partner_Customer_Feedback_Types

extension Amazon.SellingPartner.CustomerFeedback.Path.Item {
    public struct Reviews: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API
        package let asin: String
    }
}

extension Amazon.SellingPartner.CustomerFeedback.Path.Item {
    public var reviews: Amazon.SellingPartner.CustomerFeedback.Path.Item.Reviews { .init(contract: contract, asin: asin) }
}
