public import Amazon_Selling_Partner_Replenishment_Types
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
public import JSON
import JSON_Decimal
public import JSON_Macros

extension AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.RequestValues.CallAsFunction
            ) async throws(Amazon.`Selling Partner`.Replenishment.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.Reply.CallAsFunctionHeaders, Amazon.`Selling Partner`.Replenishment.ListOfferMetricsResponse>
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search: HTTP.Interface {}

extension AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "replenishment/2022-11-07/offers/metrics/search"
        HTTP.Body.json(AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.Reply.CallAsFunctionHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.Replenishment.ListOfferMetricsResponse.Codec>
            >,
            Amazon.`Selling Partner`.Replenishment.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.Reply.CallAsFunctionHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.Replenishment.ListOfferMetricsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.Replenishment.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search {
    public enum RequestValues {}
}

extension AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestPagination
        public var filters: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters
        public var sort: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestSort?

        public init(
            pagination: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestPagination,
            filters: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestFilters,
            sort: Amazon.`Selling Partner`.Replenishment.ListOfferMetricsRequestSort? = nil
        ) {
            self.pagination = pagination
            self.filters = filters
            self.sort = sort
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search {
    public enum Reply {}
}

extension AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.Reply {
    public struct CallAsFunctionHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.Reply.CallAsFunctionHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerReplenishmentContracts.API.Offers.Metrics.Search.Reply.CallAsFunctionHeaders {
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
