public import Amazon_Selling_Partner_Reports_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.Reports.Path {
    public struct Reports: Sendable {
        package let contract: AmazonSellingPartnerReportsContracts.API
    }
}

extension Amazon.SellingPartner.Reports.Path {
    public var reports: Amazon.SellingPartner.Reports.Path.Reports { .init(contract: contract) }
}

extension Amazon.SellingPartner.Reports.Path.Reports {
    public func list(
        reportTypes: Amazon.SellingPartner.Reports.Joined<String>? = nil,
        processingStatuses: Amazon.SellingPartner.Reports.Joined<AmazonSellingPartnerReportsContracts.API.Reports.Request.ListQuery.ProcessingStatuses>? = nil,
        marketplaceIds: Amazon.SellingPartner.Reports.Joined<String>? = nil,
        pageSize: Int64? = nil,
        createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.Reports.Failure) -> Amazon.SellingPartner.Reports.GetReportsResponse {
        try await self.contract.reports.list(
            AmazonSellingPartnerReportsContracts.API.Reports.Request.ListQuery(
                reportTypes: reportTypes,
                processingStatuses: processingStatuses,
                marketplaceIds: marketplaceIds,
                pageSize: pageSize,
                createdSince: createdSince,
                createdUntil: createdUntil,
                nextToken: nextToken
            )
        ).body
    }

    public func create(
        reportType: String,
        marketplaceIds: [String],
        reportOptions: [String: String]? = nil,
        dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.Reports.Failure) -> Amazon.SellingPartner.Reports.CreateReportResponse {
        try await self.contract.reports.create(
            AmazonSellingPartnerReportsContracts.API.Reports.Request.Create(
                reportType: reportType,
                marketplaceIds: marketplaceIds,
                reportOptions: reportOptions,
                dataStartTime: dataStartTime,
                dataEndTime: dataEndTime
            )
        ).body
    }

    public func listReply(
        reportTypes: Amazon.SellingPartner.Reports.Joined<String>? = nil,
        processingStatuses: Amazon.SellingPartner.Reports.Joined<AmazonSellingPartnerReportsContracts.API.Reports.Request.ListQuery.ProcessingStatuses>? = nil,
        marketplaceIds: Amazon.SellingPartner.Reports.Joined<String>? = nil,
        pageSize: Int64? = nil,
        createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SellingPartner.Reports.Failure) -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Reports.Reply.ListHeaders, Amazon.SellingPartner.Reports.GetReportsResponse> {
        try await self.contract.reports.list(
            AmazonSellingPartnerReportsContracts.API.Reports.Request.ListQuery(
                reportTypes: reportTypes,
                processingStatuses: processingStatuses,
                marketplaceIds: marketplaceIds,
                pageSize: pageSize,
                createdSince: createdSince,
                createdUntil: createdUntil,
                nextToken: nextToken
            )
        )
    }

    public func createReply(
        reportType: String,
        marketplaceIds: [String],
        reportOptions: [String: String]? = nil,
        dataStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dataEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Amazon.SellingPartner.Reports.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerReportsContracts.API.Reports.Reply.CreateHeaders, Amazon.SellingPartner.Reports.CreateReportResponse>
    {
        try await self.contract.reports.create(
            AmazonSellingPartnerReportsContracts.API.Reports.Request.Create(
                reportType: reportType,
                marketplaceIds: marketplaceIds,
                reportOptions: reportOptions,
                dataStartTime: dataStartTime,
                dataEndTime: dataEndTime
            )
        )
    }
}
