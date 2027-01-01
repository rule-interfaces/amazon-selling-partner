public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerEasyShipContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Packages: Packages.Interface, Sendable {
        public protocol Interface {
            var bulk: AmazonSellingPartnerEasyShipContracts.API.Packages.Bulk { get }
        }
    }
}

extension AmazonSellingPartnerEasyShipContracts.API.Packages: HTTP.Interface {}
