public import Amazon_Selling_Partner_Fulfillment_Inbound_Types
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

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compliance: Compliance.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request.ListQuery
            ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply.ListHeaders,
                    Amazon.`Selling Partner`.FulfillmentInbound.ListItemComplianceDetailsResponse
                >
            func update(
                _ query: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request.UpdateQuery,
                _ request: AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request.Update
            ) async throws(Amazon.`Selling Partner`.FulfillmentInbound.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply.UpdateHeaders,
                    Amazon.`Selling Partner`.FulfillmentInbound.UpdateItemComplianceDetailsResponse
                >
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance: HTTP.Interface {}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "inbound/fba/2024-03-20/items/compliance"
        HTTP.Query.form(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request.ListQuery.self).minimum(1, "mskus") { $0.mskus.count }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply.ListHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInbound.ListItemComplianceDetailsResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInbound.ListItemComplianceDetailsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "inbound/fba/2024-03-20/items/compliance"
        HTTP.Query.form(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request.UpdateQuery.self)
        HTTP.Body.json(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FulfillmentInbound.UpdateItemComplianceDetailsResponse.Codec>
            >,
            Amazon.`Selling Partner`.FulfillmentInbound.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FulfillmentInbound.UpdateItemComplianceDetailsResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FulfillmentInbound.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance {
    public enum Request {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var mskus: [String]
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(mskus: [String], marketplaceId: String) {
            self.mskus = mskus
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String

        public init(marketplaceId: String) {
            self.marketplaceId = marketplaceId
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var msku: String
        @Named("taxDetails")
        public var taxDetails: Amazon.`Selling Partner`.FulfillmentInbound.TaxDetails

        public init(msku: String, taxDetails: Amazon.`Selling Partner`.FulfillmentInbound.TaxDetails) {
            self.msku = msku
            self.taxDetails = taxDetails
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance {
    public enum Reply {}
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRequestId: String?
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(xAmznRequestId: String? = nil, xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.xAmznRequestId = xAmznRequestId
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
        }
    }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply.ListHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply.ListHeaders {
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

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RequestId", "x-amzn-RateLimit-Limit"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRequestId: values.xAmznRequestId, xAmznRateLimitLimit: values.xAmznRateLimitLimit)
    }

    public var values: Values { .init(xAmznRequestId: xAmznRequestId, xAmznRateLimitLimit: xAmznRateLimitLimit) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Reply.UpdateHeaders {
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
