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
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Topics: Topics.Interface, Sendable {
        public protocol Interface {
            func get(
                browseNodeId: String,
                _ query: AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Request.GetQuery
            ) async throws(Amazon.SellingPartner.CustomerFeedback.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetHeaders,
                    AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetReply
                >
        }
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics: HTTP.Interface {}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "customerFeedback/2024-06-01/browseNodes"
        \.browseNodeId
        "reviews/topics"
        HTTP.Query.form(AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetHeaders>,
                HTTP.Reply.Cases<AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetReply>
            >,
            Amazon.SellingPartner.CustomerFeedback.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetHeaders.self),
                AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetReply.coder
            ),
            or: Amazon.SellingPartner.CustomerFeedback.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics {
    public enum Request {}
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("sortBy")
        public var sortBy: String

        public init(marketplaceId: String, sortBy: String) {
            self.marketplaceId = marketplaceId
            self.sortBy = sortBy
        }
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics {
    public enum Reply {}
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply {
    public enum GetReply: Hashable, Sendable {
        case ok(Amazon.SellingPartner.CustomerFeedback.BrowseNodeReviewTopicsResponse)
        case noContent(JSON)
    }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetHeaders {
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

extension AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetReply {
    static var coder: HTTP.Reply.Cases<AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Amazon.SellingPartner.CustomerFeedback.BrowseNodeReviewTopicsResponse.coder).parse(&reply))
                case 204: .noContent(try HTTP.Reply.JSON(JSON.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: {
                (
                    value: AmazonSellingPartnerCustomerFeedbackContracts.API.BrowseNodes.Reviews.Topics.Reply.GetReply,
                    status: HTTP.Status,
                    reply: inout HTTP.Router.Response
                ) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Amazon.SellingPartner.CustomerFeedback.BrowseNodeReviewTopicsResponse.coder).serialize(value, into: &reply)
                case (.noContent(let value), 204): try HTTP.Reply.JSON(JSON.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
