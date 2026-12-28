public import Amazon_Selling_Partner_Reports_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.SellingPartner.Reports.Path {
    public struct Schedule: Sendable {
        package let contract: AmazonSellingPartnerReportsContracts.API
        package let reportScheduleId: String
    }
}

extension Amazon.SellingPartner.Reports.Path {
    public func schedule(_ reportScheduleId: String) -> Amazon.SellingPartner.Reports.Path.Schedule { .init(contract: contract, reportScheduleId: reportScheduleId) }
}

extension Amazon.SellingPartner.Reports.Path.Schedule {
    public func get() async throws(Amazon.SellingPartner.Reports.Failure) -> Amazon.SellingPartner.Reports.ReportSchedule {
        try await self.contract.schedules.get(reportScheduleId: self.reportScheduleId).body
    }

    public func cancel() async throws(Amazon.SellingPartner.Reports.Failure) { _ = try await self.contract.schedules.cancel(reportScheduleId: self.reportScheduleId) }

    public func getReply() async throws(Amazon.SellingPartner.Reports.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Schedules.Reply.GetHeaders, Amazon.SellingPartner.Reports.ReportSchedule>
    {
        try await self.contract.schedules.get(reportScheduleId: self.reportScheduleId)
    }

    public func cancelReply() async throws(Amazon.SellingPartner.Reports.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CancelHeaders, HTTP.Reply.Nothing> {
        try await self.contract.schedules.cancel(reportScheduleId: self.reportScheduleId)
    }
}
