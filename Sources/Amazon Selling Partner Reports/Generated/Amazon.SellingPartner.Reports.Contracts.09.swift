public import Amazon_Selling_Partner_Reports_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Reports.Path {
    public struct Report: Sendable {
        package let contract: AmazonSellingPartnerReportsContracts.API
        package let reportId: String
    }
}

extension Amazon.SellingPartner.Reports.Path {
    public func report(_ reportId: String) -> Amazon.SellingPartner.Reports.Path.Report { .init(contract: contract, reportId: reportId) }
}

extension Amazon.SellingPartner.Reports.Path.Report {
    public func get() async throws(Amazon.SellingPartner.Reports.Failure) -> Amazon.SellingPartner.Reports.Report { try await self.contract.reports.get(reportId: self.reportId).body }

    public func cancel() async throws(Amazon.SellingPartner.Reports.Failure) { _ = try await self.contract.reports.cancel(reportId: self.reportId) }

    public func getReply() async throws(Amazon.SellingPartner.Reports.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Reports.Reply.GetHeaders, Amazon.SellingPartner.Reports.Report>
    {
        try await self.contract.reports.get(reportId: self.reportId)
    }

    public func cancelReply() async throws(Amazon.SellingPartner.Reports.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Reports.Reply.CancelHeaders, HTTP.Reply.Nothing> {
        try await self.contract.reports.cancel(reportId: self.reportId)
    }
}
