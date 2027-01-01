public import Amazon_Selling_Partner_Transfers_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON
import JSON_Decimal

extension AmazonSellingPartnerTransfersContracts.API.Payouts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Expected: Expected.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerTransfersContracts.API.Payouts.Expected.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.Transfers.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerTransfersContracts.API.Payouts.Expected.Reply.ListHeaders, Amazon.`Selling Partner`.Transfers.ListExpectedPayoutsResponse>
        }
    }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Expected: HTTP.Interface {}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Expected.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/transfers/2024-06-01/payouts/expected"
        HTTP.Query.form(AmazonSellingPartnerTransfersContracts.API.Payouts.Expected.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerTransfersContracts.API.Payouts.Expected.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Transfers.ListExpectedPayoutsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Transfers.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerTransfersContracts.API.Payouts.Expected.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Transfers.ListExpectedPayoutsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Transfers.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Expected {
    public enum Request {}
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Expected.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.Transfers.Joined<String>?
        @Named("accountType")
        public var accountType: String?
        @Named("nextToken")
        public var nextToken: String?

        public init(marketplaceIds: Amazon.`Selling Partner`.Transfers.Joined<String>? = nil, accountType: String? = nil, nextToken: String? = nil) {
            self.marketplaceIds = marketplaceIds
            self.accountType = accountType
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Expected {
    public enum Reply {}
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Expected.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Expected.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerTransfersContracts.API.Payouts.Expected.Reply.ListHeaders {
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
