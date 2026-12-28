public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerSupportContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var casesValue: AmazonSellingPartnerSupportContracts.API.CasesValue { get }
        }
    }
}

extension AmazonSellingPartnerSupportContracts.API: HTTP.Interface {}
