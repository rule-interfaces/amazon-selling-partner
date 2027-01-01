public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerDataKioskContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var queries: AmazonSellingPartnerDataKioskContracts.API.Queries { get }
            var documents: AmazonSellingPartnerDataKioskContracts.API.Documents { get }
        }
    }
}

extension AmazonSellingPartnerDataKioskContracts.API: HTTP.Interface {}
