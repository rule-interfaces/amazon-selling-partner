public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSellingPartnerReportsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var reports: AmazonSellingPartnerReportsContracts.API.Reports { get }
            var schedules: AmazonSellingPartnerReportsContracts.API.Schedules { get }
            var documents: AmazonSellingPartnerReportsContracts.API.Documents { get }
        }
    }
}

extension AmazonSellingPartnerReportsContracts.API: HTTP.Interface {}
