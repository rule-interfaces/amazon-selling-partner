public import Amazon_Selling_Partner_Transfers_Types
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
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AmazonSellingPartnerTransfersContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payouts: Payouts.Interface, Sendable {
        public protocol Interface {
            var expected: AmazonSellingPartnerTransfersContracts.API.Payouts.Expected { get }
            func list(
                _ query: AmazonSellingPartnerTransfersContracts.API.Payouts.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Transfers.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerTransfersContracts.API.Payouts.Reply.ListHeaders, Amazon.`Selling Partner`.Transfers.ListPayoutsResponse>
            func initiate(
                _ request: AmazonSellingPartnerTransfersContracts.API.Payouts.Request.Initiate
            ) async throws(Amazon.`Selling Partner`.Transfers.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerTransfersContracts.API.Payouts.Reply.InitiateHeaders, Amazon.`Selling Partner`.Transfers.InitiatePayoutResponse>
        }
    }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts: HTTP.Interface {}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/transfers/2024-06-01/payouts"
        HTTP.Query.form(AmazonSellingPartnerTransfersContracts.API.Payouts.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerTransfersContracts.API.Payouts.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Transfers.ListPayoutsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Transfers.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerTransfersContracts.API.Payouts.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Transfers.ListPayoutsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Transfers.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Initiate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "finances/transfers/2024-06-01/payouts"
        HTTP.Body.json(AmazonSellingPartnerTransfersContracts.API.Payouts.Request.Initiate.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerTransfersContracts.API.Payouts.Reply.InitiateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Transfers.InitiatePayoutResponse.Codec>
            >,
            Amazon.`Selling Partner`.Transfers.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerTransfersContracts.API.Payouts.Reply.InitiateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Transfers.InitiatePayoutResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Transfers.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts {
    public enum Request {}
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Transfers.Joined<String>?
        @Named("createdAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("payoutId")
        public var payoutId: String?
        @Named("accountType")
        public var accountType: String?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            marketplaceIds: Amazon.`Selling Partner`.Transfers.Joined<String>? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            payoutId: String? = nil,
            accountType: String? = nil,
            nextToken: String? = nil
        ) {
            self.marketplaceIds = marketplaceIds
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.payoutId = payoutId
            self.accountType = accountType
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Initiate: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("accountType")
        public var accountType: String

        public init(marketplaceId: String, accountType: String) {
            self.marketplaceId = marketplaceId
            self.accountType = accountType
        }
    }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts {
    public enum Reply {}
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Reply {
    public struct InitiateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Reply.ListHeaders {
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

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Reply.InitiateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Reply.InitiateHeaders {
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
