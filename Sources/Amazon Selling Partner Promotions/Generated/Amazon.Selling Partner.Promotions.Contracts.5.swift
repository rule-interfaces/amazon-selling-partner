public import Amazon_Selling_Partner_Promotions_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Amazon.`Selling Partner`.Promotions.Path {
    public struct Promotions: Sendable {
        package let contract: AmazonSellingPartnerPromotionsContracts.API
    }
}

extension Amazon.`Selling Partner`.Promotions.Path {
    public var promotions: Amazon.`Selling Partner`.Promotions.Path.Promotions { .init(contract: contract) }
}

extension Amazon.`Selling Partner`.Promotions.Path.Promotions {
    public func list(
        marketplaceIds: Amazon.`Selling Partner`.Promotions.Joined<String>,
        locale: String? = nil,
        statuses: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.Statuses>? = nil,
        asins: Amazon.`Selling Partner`.Promotions.Joined<String>? = nil,
        skus: Amazon.`Selling Partner`.Promotions.Joined<String>? = nil,
        promotionTypes: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.PromotionTypes>? = nil,
        startDateBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startDateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDateBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updateDateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updateDateBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        paginationToken: String? = nil,
        revision: AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.Revision? = nil,
        limit: Int64? = nil,
        includedData: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.IncludedData>? = nil
    ) async throws(Amazon.`Selling Partner`.Promotions.Failure) -> Amazon.`Selling Partner`.Promotions.SearchPromotionsResponse {
        try await self.contract.promotions.list(
            AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                locale: locale,
                statuses: statuses,
                asins: asins,
                skus: skus,
                promotionTypes: promotionTypes,
                startDateBefore: startDateBefore,
                startDateAfter: startDateAfter,
                endDateBefore: endDateBefore,
                endDateAfter: endDateAfter,
                updateDateAfter: updateDateAfter,
                updateDateBefore: updateDateBefore,
                paginationToken: paginationToken,
                revision: revision,
                limit: limit,
                includedData: includedData
            )
        ).body
    }

    public func listReply(
        marketplaceIds: Amazon.`Selling Partner`.Promotions.Joined<String>,
        locale: String? = nil,
        statuses: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.Statuses>? = nil,
        asins: Amazon.`Selling Partner`.Promotions.Joined<String>? = nil,
        skus: Amazon.`Selling Partner`.Promotions.Joined<String>? = nil,
        promotionTypes: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.PromotionTypes>? = nil,
        startDateBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startDateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDateBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updateDateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updateDateBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        paginationToken: String? = nil,
        revision: AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.Revision? = nil,
        limit: Int64? = nil,
        includedData: Amazon.`Selling Partner`.Promotions.Joined<AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery.IncludedData>? = nil
    ) async throws(Amazon.`Selling Partner`.Promotions.Failure)
        -> HTTP.Reply.Message<AmazonSellingPartnerPromotionsContracts.API.Promotions.Reply.ListHeaders, Amazon.`Selling Partner`.Promotions.SearchPromotionsResponse>
    {
        try await self.contract.promotions.list(
            AmazonSellingPartnerPromotionsContracts.API.Promotions.Request.ListQuery(
                marketplaceIds: marketplaceIds,
                locale: locale,
                statuses: statuses,
                asins: asins,
                skus: skus,
                promotionTypes: promotionTypes,
                startDateBefore: startDateBefore,
                startDateAfter: startDateAfter,
                endDateBefore: endDateBefore,
                endDateAfter: endDateAfter,
                updateDateAfter: updateDateAfter,
                updateDateBefore: updateDateBefore,
                paginationToken: paginationToken,
                revision: revision,
                limit: limit,
                includedData: includedData
            )
        )
    }
}
