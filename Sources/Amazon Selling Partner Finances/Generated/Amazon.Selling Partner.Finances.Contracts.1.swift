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
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerFinancesContracts.API.Transactions.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Finances.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFinancesContracts.API.Transactions.Reply.ListHeaders, Amazon.`Selling Partner`.Finances.ListTransactionsResponse>
        }
    }
}

extension AmazonSellingPartnerFinancesContracts.API.Transactions: HTTP.Interface {}

extension AmazonSellingPartnerFinancesContracts.API.Transactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/2024-06-19/transactions"
        HTTP.Query.form(AmazonSellingPartnerFinancesContracts.API.Transactions.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFinancesContracts.API.Transactions.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Finances.ListTransactionsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Finances.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFinancesContracts.API.Transactions.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Finances.ListTransactionsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Finances.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFinancesContracts.API.Transactions {
    public enum Request {}
}

extension AmazonSellingPartnerFinancesContracts.API.Transactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("postedAfter")
        public var postedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("postedBefore")
        public var postedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("marketplaceId")
        public var marketplaceId: String?
        @Named("transactionStatus")
        public var transactionStatus: String?
        @Named("relatedIdentifierName")
        public var relatedIdentifierName: String?
        @Named("relatedIdentifierValue")
        public var relatedIdentifierValue: String?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            postedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            postedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            marketplaceId: String? = nil,
            transactionStatus: String? = nil,
            relatedIdentifierName: String? = nil,
            relatedIdentifierValue: String? = nil,
            nextToken: String? = nil
        ) {
            self.postedAfter = postedAfter
            self.postedBefore = postedBefore
            self.marketplaceId = marketplaceId
            self.transactionStatus = transactionStatus
            self.relatedIdentifierName = relatedIdentifierName
            self.relatedIdentifierValue = relatedIdentifierValue
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerFinancesContracts.API.Transactions {
    public enum Reply {}
}

extension AmazonSellingPartnerFinancesContracts.API.Transactions.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFinancesContracts.API.Transactions.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFinancesContracts.API.Transactions.Reply.ListHeaders {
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
