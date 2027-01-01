#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_Selling_Partner_Fulfillment_Inbound
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Boxes.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Boxes.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Cancellation.Run.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Cancellation.Run.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Items.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Items.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Name.Update.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Name.Update.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Boxes.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Items.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingGroups.Items.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingOptions.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingOptions.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingOptions.Generate.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingOptions.Generate.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingOptions.Confirm.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PackingOptions.Confirm.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Pallets.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Pallets.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.Generate.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.Generate.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.Confirm.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.PlacementOptions.Confirm.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Boxes.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Boxes.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Generate.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Generate.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Confirm.route", expected: 5) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.ContentUpdatePreviews.Confirm.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryChallanDocument.Get.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryChallanDocument.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryWindowOptions.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryWindowOptions.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryWindowOptions.Generate.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryWindowOptions.Generate.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryWindowOptions.Confirm.route", expected: 5) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.DeliveryWindowOptions.Confirm.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Items.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Items.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Name.Update.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Name.Update.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Pallets.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Pallets.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.Run.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentCancellation.Run.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Generate.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Generate.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Schedule.route", expected: 5) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SelfShipAppointmentSlots.Schedule.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Update.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.SourceAddress.Update.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Update.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.TrackingDetails.Update.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Get.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Shipments.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Confirmation.Run.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Confirmation.Run.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.List.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Generate.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.TransportationOptions.Generate.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.List.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Create.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Create.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.Get.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.SetPackingInformation.route", expected: 3) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.InboundPlans.SetPackingInformation.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Update.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Compliance.Update.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Create.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.Labels.Create.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.List.route", expected: 4) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.List.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Set.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.Items.PrepDetails.Set.route)
            }
            Self.record("AmazonSellingPartnerFulfillmentInboundContracts.API.Operations.Get.route", expected: 2) {
                Benchmark.consume(AmazonSellingPartnerFulfillmentInboundContracts.API.Operations.Get.route)
            }
        }
    }
#endif
