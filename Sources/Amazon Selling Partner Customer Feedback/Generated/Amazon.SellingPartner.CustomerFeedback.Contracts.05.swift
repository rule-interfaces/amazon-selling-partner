public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerCustomerFeedbackContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var reviews: AmazonSellingPartnerCustomerFeedbackContracts.API.Items.Reviews { get }
            var browseNode: AmazonSellingPartnerCustomerFeedbackContracts.API.Items.BrowseNode { get }
        }
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.Items: HTTP.Interface {}
