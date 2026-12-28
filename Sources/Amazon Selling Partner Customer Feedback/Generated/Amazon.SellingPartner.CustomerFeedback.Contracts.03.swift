public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerCustomerFeedbackContracts.API.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reviews: Reviews.Interface, Sendable {
        public protocol Interface {
            var topics: AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Topics { get }
            var trends: AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews.Trends { get }
        }
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews: HTTP.Interface {}
