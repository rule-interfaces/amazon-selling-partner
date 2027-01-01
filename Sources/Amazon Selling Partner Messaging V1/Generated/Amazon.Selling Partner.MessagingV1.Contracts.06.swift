public import Amazon_Selling_Partner_Messaging_V1_Types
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

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Warranty: Warranty.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                amazonOrderId: String,
                _ query: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.RequestValues.CallAsFunctionQuery,
                _ request: AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.RequestValues.CallAsFunction
            ) async throws(Amazon.`Selling Partner`.MessagingV1.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.Reply.CallAsFunctionHeaders, Amazon.`Selling Partner`.MessagingV1.CreateWarrantyResponse>
        }
    }
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty: HTTP.Interface {}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "messaging/v1/orders"
        \.amazonOrderId
        "messages/warranty"
        HTTP.Query.form(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.Reply.CallAsFunctionHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.MessagingV1.CreateWarrantyResponse.Codec>
            >,
            Amazon.`Selling Partner`.MessagingV1.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.Reply.CallAsFunctionHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.MessagingV1.CreateWarrantyResponse.coder)
            ),
            or: Amazon.`Selling Partner`.MessagingV1.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty {
    public enum RequestValues {}
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>

        public init(marketplaceIds: Amazon.`Selling Partner`.MessagingV1.Joined<String>) {
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var attachments: [Amazon.`Selling Partner`.MessagingV1.Attachment]?
        @Named("coverageStartDate")
        public var coverageStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("coverageEndDate")
        public var coverageEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            attachments: [Amazon.`Selling Partner`.MessagingV1.Attachment]? = nil,
            coverageStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            coverageEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.attachments = attachments
            self.coverageStartDate = coverageStartDate
            self.coverageEndDate = coverageEndDate
        }
    }
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty {
    public enum Reply {}
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.Reply {
    public struct CallAsFunctionHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.Reply.CallAsFunctionHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerMessagingV1Contracts.API.Orders.Messages.Warranty.Reply.CallAsFunctionHeaders {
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
