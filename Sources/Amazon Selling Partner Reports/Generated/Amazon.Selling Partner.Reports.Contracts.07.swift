public import Amazon_Selling_Partner_Reports_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.Reports.Path {
    public struct Schedules: Sendable {
        package let contract: AmazonSellingPartnerReportsContracts.API
    }
}

extension Amazon.`Selling Partner`.Reports.Path {
    public var schedules: Amazon.`Selling Partner`.Reports.Path.Schedules { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Reports.Path.Schedules {
    public func list(reportTypes: Amazon.`Selling Partner`.Reports.Joined<String>) async throws(Amazon.`Selling Partner`.Reports.Failure) -> Amazon.`Selling Partner`.Reports.ReportScheduleList {
        try await self.contract.schedules.list(AmazonSellingPartnerReportsContracts.API.Schedules.Request.ListQuery(reportTypes: reportTypes)).body
    }

    public func create(
        reportType: String,
        marketplaceIds: [String],
        period: AmazonSellingPartnerReportsContracts.API.Schedules.Request.Create.Period,
        reportOptions: [String: String]? = nil,
        nextReportCreationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.Reports.Failure) -> Amazon.`Selling Partner`.Reports.CreateReportScheduleResponse {
        try await self.contract.schedules.create(
            AmazonSellingPartnerReportsContracts.API.Schedules.Request.Create(
                reportType: reportType,
                marketplaceIds: marketplaceIds,
                period: period,
                reportOptions: reportOptions,
                nextReportCreationTime: nextReportCreationTime
            )
        ).body
    }

    public func listReply(
        reportTypes: Amazon.`Selling Partner`.Reports.Joined<String>
    ) async throws(Amazon.`Selling Partner`.Reports.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Schedules.Reply.ListHeaders, Amazon.`Selling Partner`.Reports.ReportScheduleList>
    {
        try await self.contract.schedules.list(AmazonSellingPartnerReportsContracts.API.Schedules.Request.ListQuery(reportTypes: reportTypes))
    }

    public func createReply(
        reportType: String,
        marketplaceIds: [String],
        period: AmazonSellingPartnerReportsContracts.API.Schedules.Request.Create.Period,
        reportOptions: [String: String]? = nil,
        nextReportCreationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.`Selling Partner`.Reports.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CreateHeaders, Amazon.`Selling Partner`.Reports.CreateReportScheduleResponse>
    {
        try await self.contract.schedules.create(
            AmazonSellingPartnerReportsContracts.API.Schedules.Request.Create(
                reportType: reportType,
                marketplaceIds: marketplaceIds,
                period: period,
                reportOptions: reportOptions,
                nextReportCreationTime: nextReportCreationTime
            )
        )
    }
}
