public import Amazon_Selling_Partner_Reports_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.Reports.Path {
    public struct Schedules: Sendable {
        package let contract: AmazonSellingPartnerReportsContracts.API
    }
}

extension Amazon.SellingPartner.Reports.Path {
    public var schedules: Amazon.SellingPartner.Reports.Path.Schedules { .init(contract: contract) }
}

extension Amazon.SellingPartner.Reports.Path.Schedules {
    public func list(reportTypes: Amazon.SellingPartner.Reports.Joined<String>) async throws(Amazon.SellingPartner.Reports.Failure) -> Amazon.SellingPartner.Reports.ReportScheduleList {
        try await self.contract.schedules.list(AmazonSellingPartnerReportsContracts.API.Schedules.Request.ListQuery(reportTypes: reportTypes)).body
    }

    public func create(
        reportType: String,
        marketplaceIds: [String],
        period: AmazonSellingPartnerReportsContracts.API.Schedules.Request.Create.Period,
        reportOptions: [String: String]? = nil,
        nextReportCreationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.Reports.Failure) -> Amazon.SellingPartner.Reports.CreateReportScheduleResponse {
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
        reportTypes: Amazon.SellingPartner.Reports.Joined<String>
    ) async throws(Amazon.SellingPartner.Reports.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Schedules.Reply.ListHeaders, Amazon.SellingPartner.Reports.ReportScheduleList>
    {
        try await self.contract.schedules.list(AmazonSellingPartnerReportsContracts.API.Schedules.Request.ListQuery(reportTypes: reportTypes))
    }

    public func createReply(
        reportType: String,
        marketplaceIds: [String],
        period: AmazonSellingPartnerReportsContracts.API.Schedules.Request.Create.Period,
        reportOptions: [String: String]? = nil,
        nextReportCreationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.Reports.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Schedules.Reply.CreateHeaders, Amazon.SellingPartner.Reports.CreateReportScheduleResponse>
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
