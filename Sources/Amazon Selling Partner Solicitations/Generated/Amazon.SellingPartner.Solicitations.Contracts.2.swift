public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerSolicitationsContracts.API.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Solicitations: Solicitations.Interface, Sendable {
        public protocol Interface {
            var productReviewAndSellerFeedback: AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations.ProductReviewAndSellerFeedback { get }
        }
    }
}

extension AmazonSellingPartnerSolicitationsContracts.API.Orders.Solicitations: HTTP.Interface {}
