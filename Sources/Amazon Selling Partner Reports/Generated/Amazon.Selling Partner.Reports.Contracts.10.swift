public import Amazon_Selling_Partner_Reports_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.`Selling Partner`.Reports.Path {
    public struct Schedule: Sendable {
        package let contract: AmazonSellingPartnerReportsContracts.API
        package let reportScheduleId: String
    }
}

extension Amazon.`Selling Partner`.Reports.Path {
    public func schedule(_ reportScheduleId: String) -> Amazon.`Selling Partner`.Reports.Path.Schedule { .init(contract: contract, reportScheduleId: reportScheduleId) }
}

extension Amazon.`Selling Partner`.Reports.Path.Schedule {
    public func get() async throws(Amazon.`Selling Partner`.Reports.Failure) -> Amazon.`Selling Partner`.Reports.ReportSchedule {
        try await self.contract.schedules.get(reportScheduleId: self.reportScheduleId).body
    }

    public func cancel() async throws(Amazon.`Selling Partner`.Reports.Failure) { _ = try await self.contract.schedules.cancel(reportScheduleId: self.reportScheduleId) }

    public func getReply() async throws(Amazon.`Selling Partner`.Reports.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Schedules.Reply.GetHeaders, Amazon.`Selling Partner`.Reports.ReportSchedule>
    {
        try await self.contract.schedules.get(reportScheduleId: self.reportScheduleId)
    }

    public func cancelReply() async throws(Amazon.`Selling Partner`.Reports.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CancelHeaders, HTTP.Reply.Nothing> {
        try await self.contract.schedules.cancel(reportScheduleId: self.reportScheduleId)
    }
}
