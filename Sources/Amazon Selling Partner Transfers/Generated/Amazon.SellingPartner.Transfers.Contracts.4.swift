public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerTransfersContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var payouts: AmazonSellingPartnerTransfersContracts.API.Payouts { get }
            var paymentMethods: AmazonSellingPartnerTransfersContracts.API.PaymentMethods { get }
        }
    }
}

extension AmazonSellingPartnerTransfersContracts.API: HTTP.Interface {}
