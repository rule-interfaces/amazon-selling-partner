public import Amazon_Selling_Partner_Customer_Feedback_Types

extension Amazon.SellingPartner.CustomerFeedback {
    public struct Path: Sendable {
        package let contract: AmazonSellingPartnerCustomerFeedbackContracts.API

        public init(_ api: AmazonSellingPartnerCustomerFeedbackContracts.API) { contract = api }
    }
}
