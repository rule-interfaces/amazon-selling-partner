public import Amazon_Selling_Partner_Data_Kiosk_Types
public import Coder
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.SellingPartner.DataKiosk.Path {
    public struct Queries: Sendable {
        package let contract: AmazonSellingPartnerDataKioskContracts.API
    }
}

extension Amazon.SellingPartner.DataKiosk.Path {
    public var queries: Amazon.SellingPartner.DataKiosk.Path.Queries { .init(contract: contract) }
}

extension Amazon.SellingPartner.DataKiosk.Path.Queries {
    public func list(
        processingStatuses: Amazon.SellingPartner.DataKiosk.Joined<AmazonSellingPartnerDataKioskContracts.API.Queries.Request.ListQuery.ProcessingStatuses>? = nil,
        pageSize: Int64? = nil,
        createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.DataKiosk.Failure) -> Amazon.SellingPartner.DataKiosk.GetQueriesResponse {
        try await self.contract.queries.list(
            AmazonSellingPartnerDataKioskContracts.API.Queries.Request.ListQuery(
                processingStatuses: processingStatuses,
                pageSize: pageSize,
                createdSince: createdSince,
                createdUntil: createdUntil,
                paginationToken: paginationToken
            )
        ).body
    }

    public func create(query: String, paginationToken: String? = nil) async throws(Amazon.SellingPartner.DataKiosk.Failure) -> Amazon.SellingPartner.DataKiosk.CreateQueryResponse {
        try await self.contract.queries.create(AmazonSellingPartnerDataKioskContracts.API.Queries.Request.Create(query: query, paginationToken: paginationToken)).body
    }

    public func listReply(
        processingStatuses: Amazon.SellingPartner.DataKiosk.Joined<AmazonSellingPartnerDataKioskContracts.API.Queries.Request.ListQuery.ProcessingStatuses>? = nil,
        pageSize: Int64? = nil,
        createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.DataKiosk.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.ListHeaders, Amazon.SellingPartner.DataKiosk.GetQueriesResponse>
    {
        try await self.contract.queries.list(
            AmazonSellingPartnerDataKioskContracts.API.Queries.Request.ListQuery(
                processingStatuses: processingStatuses,
                pageSize: pageSize,
                createdSince: createdSince,
                createdUntil: createdUntil,
                paginationToken: paginationToken
            )
        )
    }

    public func createReply(
        query: String,
        paginationToken: String? = nil
    ) async throws(Amazon.SellingPartner.DataKiosk.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerDataKioskContracts.API.Queries.Reply.CreateHeaders, Amazon.SellingPartner.DataKiosk.CreateQueryResponse>
    {
        try await self.contract.queries.create(AmazonSellingPartnerDataKioskContracts.API.Queries.Request.Create(query: query, paginationToken: paginationToken))
    }
}
