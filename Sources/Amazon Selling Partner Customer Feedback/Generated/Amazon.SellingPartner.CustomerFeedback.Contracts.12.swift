public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerCustomerFeedbackContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BrowseNodes: BrowseNodes.Interface, Sendable {
        public protocol Interface {
            var reviews: AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews { get }
            var returns: AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Returns { get }
        }
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes: HTTP.Interface {}
