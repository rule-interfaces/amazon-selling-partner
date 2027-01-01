public import Amazon_Selling_Partner_Finances_Types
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

extension AmazonSellingPartnerFinancesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AmazonSellingPartnerFinancesContracts.API.Summary.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.Finances.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFinancesContracts.API.Summary.Reply.GetHeaders, Amazon.`Selling Partner`.Finances.SummaryResponse>
        }
    }
}

extension AmazonSellingPartnerFinancesContracts.API.Summary: HTTP.Interface {}

extension AmazonSellingPartnerFinancesContracts.API.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/2024-06-19/summary"
        HTTP.Query.form(AmazonSellingPartnerFinancesContracts.API.Summary.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFinancesContracts.API.Summary.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Finances.SummaryResponse.Codec>
            >,
            Amazon.`Selling Partner`.Finances.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerFinancesContracts.API.Summary.Reply.GetHeaders.self), HTTP.Reply.JSON(Amazon.`Selling Partner`.Finances.SummaryResponse.coder)),
            or: Amazon.`Selling Partner`.Finances.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFinancesContracts.API.Summary {
    public enum Request {}
}

extension AmazonSellingPartnerFinancesContracts.API.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Finances.Joined<String>?
        @Named("accountType")
        public var accountType: String?
        @Named("relatedIdentifierName")
        public var relatedIdentifierName: String?
        @Named("relatedIdentifierValue")
        public var relatedIdentifierValue: String?
        @Named("periodStart")
        public var periodStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("periodEnd")
        public var periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.Finances.Joined<String>? = nil,
            accountType: String? = nil,
            relatedIdentifierName: String? = nil,
            relatedIdentifierValue: String? = nil,
            periodStart: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            nextToken: String? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.accountType = accountType
            self.relatedIdentifierName = relatedIdentifierName
            self.relatedIdentifierValue = relatedIdentifierValue
            self.periodStart = periodStart
            self.periodEnd = periodEnd
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerFinancesContracts.API.Summary {
    public enum Reply {}
}

extension AmazonSellingPartnerFinancesContracts.API.Summary.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFinancesContracts.API.Summary.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFinancesContracts.API.Summary.Reply.GetHeaders {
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
