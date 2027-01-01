public import Amazon_Selling_Partner_Finances_V0_Types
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

extension AmazonSellingPartnerFinancesV0Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FinancialEventGroups: FinancialEventGroups.Interface, Sendable {
        public protocol Interface {
            var financialEvents: AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.FinancialEvents { get }
            func list(
                _ query: AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.FinancesV0.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.Reply.ListHeaders, Amazon.`Selling Partner`.FinancesV0.ListFinancialEventGroupsResponse>
        }
    }
}

extension AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups: HTTP.Interface {}

extension AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finances/v0/financialEventGroups"
        HTTP.Query.form(AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FinancesV0.ListFinancialEventGroupsResponse.Codec>
            >,
            Amazon.`Selling Partner`.FinancesV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FinancesV0.ListFinancialEventGroupsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FinancesV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups {
    public enum Request {}
}

extension AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("MaxResultsPerPage")
        public var maxResultsPerPage: Int32?
        @Named("FinancialEventGroupStartedBefore")
        public var financialEventGroupStartedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("FinancialEventGroupStartedAfter")
        public var financialEventGroupStartedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("NextToken")
        public var nextToken: String?

        public init(
            maxResultsPerPage: Int32? = nil,
            financialEventGroupStartedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            financialEventGroupStartedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextToken: String? = nil
        ) {
            self.maxResultsPerPage = maxResultsPerPage
            self.financialEventGroupStartedBefore = financialEventGroupStartedBefore
            self.financialEventGroupStartedAfter = financialEventGroupStartedAfter
            self.nextToken = nextToken
        }
    }
}

extension AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups {
    public enum Reply {}
}

extension AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFinancesV0Contracts.API.FinancialEventGroups.Reply.ListHeaders {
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
