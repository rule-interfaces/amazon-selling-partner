public import Amazon_Selling_Partner_Finance_Remittance_Types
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

extension AmazonSellingPartnerFinanceRemittanceContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remittances: Remittances.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.FinanceRemittance.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply.ListHeaders, Amazon.`Selling Partner`.FinanceRemittance.GetRemittancesResponse>
            func get(
                uniquePaymentId: String,
                _ query: AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.FinanceRemittance.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply.GetHeaders, Amazon.`Selling Partner`.FinanceRemittance.GetRemittanceResponse>
        }
    }
}

extension AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances: HTTP.Interface {}

extension AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/remittances/2026-03-17/remittances"
        HTTP.Query.form(AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FinanceRemittance.GetRemittancesResponse.Codec>
            >,
            Amazon.`Selling Partner`.FinanceRemittance.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FinanceRemittance.GetRemittancesResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FinanceRemittance.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/remittances/2026-03-17/remittances"
        \.uniquePaymentId
        HTTP.Query.form(AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FinanceRemittance.GetRemittanceResponse.Codec>
            >,
            Amazon.`Selling Partner`.FinanceRemittance.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FinanceRemittance.GetRemittanceResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FinanceRemittance.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances {
    public enum Request {}
}

extension AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?
        @Named("nextToken")
        public var nextToken: String?

        public init(marketplaceId: String, startDate: String? = nil, endDate: String? = nil, nextToken: String? = nil) {
            self.marketplaceId = marketplaceId
            self.startDate = startDate
            self.endDate = endDate
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("nextTokenForLineItems")
        public var nextTokenForLineItems: String?

        public init(marketplaceId: String, nextTokenForLineItems: String? = nil) {
            self.marketplaceId = marketplaceId
            self.nextTokenForLineItems = nextTokenForLineItems
        }
    }
}

extension AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances {
    public enum Reply {}
}

extension AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFinanceRemittanceContracts.API.Remittances.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}
