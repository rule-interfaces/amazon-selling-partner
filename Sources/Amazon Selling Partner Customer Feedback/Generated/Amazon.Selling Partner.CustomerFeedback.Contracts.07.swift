public import Amazon_Selling_Partner_Customer_Feedback_Types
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

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trends: Trends.Interface, Sendable {
        public protocol Interface {
            func get(
                browseNodeId: String,
                _ query: AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.CustomerFeedback.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Reply.GetHeaders,
                    Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTrendsResponse?
                >
        }
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends: HTTP.Interface {}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "customerFeedback/2024-06-01/browseNodes"
        \.browseNodeId
        "reviews/trends"
        HTTP.Query.form(AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Reply.GetHeaders>,
                HTTP.Reply.Optional<HTTP.Reply.JSON<Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTrendsResponse.Codec>>
            >,
            Amazon.`Selling Partner`.CustomerFeedback.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Reply.GetHeaders.self),
                HTTP.Reply.Optional(HTTP.Reply.JSON(Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeReviewTrendsResponse.coder))
            ),
            or: Amazon.`Selling Partner`.CustomerFeedback.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends {
    public enum Request {}
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends {
    public enum Reply {}
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Trends.Reply.GetHeaders {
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
