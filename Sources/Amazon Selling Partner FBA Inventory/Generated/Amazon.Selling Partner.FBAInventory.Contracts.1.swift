public import Amazon_Selling_Partner_FBA_Inventory_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339

extension AmazonSellingPartnerFBAInventoryContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summaries: Summaries.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.FBAInventory.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Reply.ListHeaders, Amazon.`Selling Partner`.FBAInventory.GetInventorySummariesResponse>
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Summaries: HTTP.Interface {}

extension AmazonSellingPartnerFBAInventoryContracts.API.Summaries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fba/inventory/v1/summaries"
        HTTP.Query.form(AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FBAInventory.GetInventorySummariesResponse.Codec>
            >,
            Amazon.`Selling Partner`.FBAInventory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FBAInventory.GetInventorySummariesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FBAInventory.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Summaries {
    public enum Request {}
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("granularityType")
        public let granularityType: AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Request.ListQuery.GranularityType
        @Named("granularityId")
        public var granularityId: String
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.FBAInventory.Joined<String>
        public var details: Bool?
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sellerSkus")
        public var sellerSkus: Amazon.`Selling Partner`.FBAInventory.Joined<String>?
        @Named("sellerSku")
        public var sellerSku: String?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            granularityId: String,
            marketplaceIds: Amazon.`Selling Partner`.FBAInventory.Joined<String>,
            details: Bool? = nil,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sellerSkus: Amazon.`Selling Partner`.FBAInventory.Joined<String>? = nil,
            sellerSku: String? = nil,
            nextToken: String? = nil
        ) {
            self.granularityId = granularityId
            self.marketplaceIds = marketplaceIds
            self.details = details
            self.startDateTime = startDateTime
            self.sellerSkus = sellerSkus
            self.sellerSku = sellerSku
            self.nextToken = nextToken
            self.granularityType = .marketplace
        }

        private init(
            granularityType: AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Request.ListQuery.GranularityType,
            granularityId: String,
            marketplaceIds: Amazon.`Selling Partner`.FBAInventory.Joined<String>,
            details: Bool?,
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            sellerSkus: Amazon.`Selling Partner`.FBAInventory.Joined<String>?,
            sellerSku: String?,
            nextToken: String?
        ) {
            self.granularityType = granularityType
            self.granularityId = granularityId
            self.marketplaceIds = marketplaceIds
            self.details = details
            self.startDateTime = startDateTime
            self.sellerSkus = sellerSkus
            self.sellerSku = sellerSku
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Summaries {
    public enum Reply {}
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Request.ListQuery.GranularityType {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Request.ListQuery {
    public enum GranularityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case marketplace = "Marketplace"
    }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFBAInventoryContracts.API.Summaries.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}
