import Byte
import File_System
import JSON

struct Example: Sendable {
    let place: String
    let value: JSON
}

extension Example {
    static let folder = #filePath.split(separator: "/", omittingEmptySubsequences: false).dropLast(2).joined(separator: "/") + "/Fixtures/models/"

    static func description(_ name: String) throws -> JSON {
        let content = try File(File.Path("\(folder)\(name).json")).read.bytes()
        return try JSON.coder.parse(content.span)
    }

    static func replies(_ response: JSON, at place: String) -> [Self] {
        let examples = response["examples"].object ?? []
        let named = examples.filter { !$0.key.contains("/") }
        let whole = named.filter { !$0.value["payload"].isNull && $0.key != "payload" }
        let parts = named.filter { $0.value["payload"].isNull || $0.key == "payload" }
        let shown =
            (examples.filter { $0.key.contains("/") } + whole).map { Self(place: "\(place) \($0.key)", value: $0.value) }
            + (parts.isEmpty ? [] : [Self(place: "\(place) by property", value: .object(parts.map { ($0.key, $0.value) }))])
        let simulated = ["x-amzn-api-sandbox", "x-amazon-spds-sandbox-behaviors"].flatMap { key in
            (response[key]["static"].array ?? response[key].array ?? []).map { Self(place: "\(place) \(key)", value: $0["response"]) }
        }
        return (shown + simulated).filter { !($0.value.object?.isEmpty ?? $0.value.isNull) }
    }

    static func requests(_ response: JSON, at place: String) -> [Self] {
        ["x-amzn-api-sandbox", "x-amazon-spds-sandbox-behaviors"].flatMap { key in
            (response[key]["static"].array ?? response[key].array ?? [])
                .map { $0["request"]["parameters"]["body"]["value"] }
                .filter { !$0.isNull }
                .enumerated()
                .map { Self(place: "\(place) \(key) body" + ($0.offset == 0 ? "" : " \($0.offset + 1)"), value: $0.element) }
        }
    }

    static func flat(_ json: JSON, at path: String = "") -> [String] {
        if let object = json.object { return ["\(path){}"] + object.flatMap { flat($0.value, at: "\(path).\($0.key)") } }
        if let array = json.array { return ["\(path)[]"] + array.enumerated().flatMap { flat($0.element, at: "\(path)[\($0.offset)]") } }
        if let string = json.value.string { return ["\(path)=\"\(string)\""] }
        return json.isNull ? [] : ["\(path)=" + (Double("\(json.value)").map { "\($0)" } ?? "\(json.value)")]
    }
}

extension Example {
    static let files = [
        "action-items-api-model/actionItems_2026-06-01",
        "action-plans-api-model/actionPlans_2026-06-01",
        "amazon-warehousing-and-distribution-model/awd_2024-05-09",
        "aplus-content-api-model/aplusContent_2020-11-01",
        "application-integrations-api-model/appIntegrations-2024-04-01",
        "application-management-api-model/application_2023-11-30",
        "catalog-items-api-model/catalogItems_2020-12-01",
        "catalog-items-api-model/catalogItems_2022-04-01",
        "customer-feedback-api-model/customerFeedback_2024-06-01",
        "data-kiosk-api-model/dataKiosk_2023-11-15",
        "delivery-by-amazon/deliveryShipmentInvoiceV2022-07-01",
        "easy-ship-model/easyShip_2022-03-23",
        "fba-inbound-eligibility-api-model/fbaInbound",
        "fba-inventory-api-model/fbaInventory",
        "feeds-api-model/feeds_2021-06-30",
        "finance-remittance-api-model/financeRemittance-2026-03-17",
        "finances-api-model/financesInvoices_2026-06-25",
        "finances-api-model/financesV0",
        "finances-api-model/finances_2024-06-19",
        "finances-api-model/transfers_2024-06-01",
        "fulfillment-inbound-api-model/fulfillmentInboundV0",
        "fulfillment-inbound-api-model/fulfillmentInbound_2024-03-20",
        "fulfillment-outbound-api-model/fulfillmentOutbound_2020-07-01",
        "fulfillment-outbound-api-model/fulfillmentOutbound_2026-07-04",
        "invoices-api-model/InvoicesApiModel_2024-06-19",
        "listings-items-api-model/listingsItems_2020-09-01",
        "listings-items-api-model/listingsItems_2021-08-01",
        "listings-restrictions-api-model/listingsRestrictions_2021-08-01",
        "merchant-fulfillment-api-model/merchantFulfillmentV0",
        "messaging-api-model/messaging",
        "messaging-api-model/messaging_2026-04-20",
        "notifications-api-model/notifications",
        "orders-api-model/ordersV0",
        "orders-api-model/orders_2026-01-01",
        "product-fees-api-model/productFeesV0",
        "product-pricing-api-model/productPricingV0",
        "product-pricing-api-model/productPricing_2022-05-01",
        "product-type-definitions-api-model/definitionsProductTypes_2020-09-01",
        "promotions-api-model/promotions_2025-12-01",
        "replenishment-api-model/replenishment-2022-11-07",
        "reports-api-model/reports_2021-06-30",
        "sales-api-model/sales",
        "seller-wallet-api-model/sellerWallet_2024-03-01",
        "sellers-api-model/sellers",
        "services-api-model/services",
        "shipment-invoicing-api-model/shipmentInvoicingV0",
        "shipping-api-model/shipping",
        "solicitations-api-model/solicitations",
        "supply-sources-api-model/supplySources_2020-07-01",
        "support-api-model/support_2025-02-01",
        "tokens-api-model/tokens_2021-03-01",
        "tracking-api-model/tracking_2026-01-30",
        "uploads-api-model/uploads_2020-11-01",
        "vehicles-api-model/vehicles_2024-11-01",
        "vendor-direct-fulfillment-inventory-api-model/vendorDirectFulfillmentInventoryV1",
        "vendor-direct-fulfillment-orders-api-model/vendorDirectFulfillmentOrdersV1",
        "vendor-direct-fulfillment-orders-api-model/vendorDirectFulfillmentOrders_2021-12-28",
        "vendor-direct-fulfillment-payments-api-model/vendorDirectFulfillmentPaymentsV1",
        "vendor-direct-fulfillment-sandbox-test-data-api-model/vendorDirectFulfillmentSandboxData_2021-10-28",
        "vendor-direct-fulfillment-shipping-api-model/vendorDirectFulfillmentShippingV1",
        "vendor-direct-fulfillment-shipping-api-model/vendorDirectFulfillmentShipping_2021-12-28",
        "vendor-direct-fulfillment-transactions-api-model/vendorDirectFulfillmentTransactionsV1",
        "vendor-direct-fulfillment-transactions-api-model/vendorDirectFulfillmentTransactions_2021-12-28",
        "vendor-invoices-api-model/vendorInvoices",
        "vendor-orders-api-model/vendorOrders",
        "vendor-shipments-api-model/vendorShipments",
        "vendor-transaction-status-api-model/vendorTransactionStatus",
    ]
}
