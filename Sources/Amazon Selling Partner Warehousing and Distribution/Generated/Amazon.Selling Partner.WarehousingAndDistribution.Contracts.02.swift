public import Amazon_Selling_Partner_Warehousing_and_Distribution_Types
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

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func get(
                shipmentId: String,
                _ query: AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Request.GetQuery
            ) async throws(Amazon.`Selling Partner`.WarehousingAndDistribution.Failure)
                -> HTTP.Reply.Message<
                    AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Reply.GetHeaders,
                    Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabels
                >
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels: HTTP.Interface {}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "awd/2024-05-09/inboundShipments"
        \.shipmentId
        "labels"
        HTTP.Query.form(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Reply.GetHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabels.Codec>
            >,
            Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabels.coder)
            ),
            or: Amazon.`Selling Partner`.WarehousingAndDistribution.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels {
    public enum Request {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("pageType")
        public var pageType: String?
        @Named("formatType")
        public var formatType: String?

        public init(pageType: String? = nil, formatType: String? = nil) {
            self.pageType = pageType
            self.formatType = formatType
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels {
    public enum Reply {}
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Reply.GetHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerWarehousingAndDistributionContracts.API.InboundShipments.Labels.Reply.GetHeaders {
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
