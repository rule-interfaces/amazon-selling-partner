public import Amazon_Selling_Partner_FBA_Inbound_Eligibility_Types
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

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ItemPreview: ItemPreview.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.FBAInboundEligibility.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Reply.GetHeaders,
                    Amazon.`Selling Partner`.FBAInboundEligibility.GetItemEligibilityPreviewResponse
                >
        }
    }
}

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview: HTTP.Interface {}

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fba/inbound/v1/eligibility/itemPreview"
        HTTP.Query.form(AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.FBAInboundEligibility.GetItemEligibilityPreviewResponse.Codec>
            >,
            Amazon.`Selling Partner`.FBAInboundEligibility.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.FBAInboundEligibility.GetItemEligibilityPreviewResponse.coder)
            ),
            or: Amazon.`Selling Partner`.FBAInboundEligibility.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview {
    public enum Request {}
}

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var asin: String
        public var program: AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery.Program
        @Named("marketplaceIds")
        public var marketplaceIds: Amazon.`Selling Partner`.FBAInboundEligibility.Joined<String>?

        public init(
            asin: String,
            program: AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery.Program,
            marketplaceIds: Amazon.`Selling Partner`.FBAInboundEligibility.Joined<String>? = nil
        ) {
            self.asin = asin
            self.program = program
            self.marketplaceIds = marketplaceIds
        }
    }
}

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview {
    public enum Reply {}
}

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery.Program {
    public var description: String { rawValue }
}

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Request.GetQuery {
    public enum Program: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inbound = "INBOUND"
        case commingling = "COMMINGLING"
    }
}

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerFBAInboundEligibilityContracts.API.Eligibility.ItemPreview.Reply.GetHeaders {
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
