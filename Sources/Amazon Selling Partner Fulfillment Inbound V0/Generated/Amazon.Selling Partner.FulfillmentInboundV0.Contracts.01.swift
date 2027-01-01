public import Amazon_Selling_Partner_Fulfillment_Inbound_V0_Types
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

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PrepInstructions: PrepInstructions.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.FulfillmentInboundV0.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Reply.GetHeaders,
                    Amazon.`Selling Partner`.FulfillmentInboundV0.GetPrepInstructionsResponse
                >
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fba/inbound/v0/prepInstructions"
        HTTP.Query.form(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInboundV0.GetPrepInstructionsResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInboundV0.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInboundV0.GetPrepInstructionsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInboundV0.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ShipToCountryCode")
        public var shipToCountryCode: String
        @Named("SellerSKUList")
        public var sellerSkuList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>?
        @Named("ASINList")
        public var asinList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>?

        public init(
            shipToCountryCode: String,
            sellerSkuList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>? = nil,
            asinList: Amazon.`Selling Partner`.FulfillmentInboundV0.Joined<String>? = nil
        ) {
            self.shipToCountryCode = shipToCountryCode
            self.sellerSkuList = sellerSkuList
            self.asinList = asinList
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundV0Contracts.API.PrepInstructions.Reply.GetHeaders {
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
