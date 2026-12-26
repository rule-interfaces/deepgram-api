#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Deepgram
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DeepgramContracts.API.V1.Agent.Settings.Think.Models.List.route", expected: 2) { Benchmark.consume(DeepgramContracts.API.V1.Agent.Settings.Think.Models.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Agents.List.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Agents.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Agents.Create.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Agents.Create.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Agents.Get.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Agents.Get.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Agents.Update.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Agents.Update.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Agents.Delete.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Agents.Delete.route) }
            Self.record("DeepgramContracts.API.V1.Projects.AgentVariables.List.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.AgentVariables.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.AgentVariables.Create.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.AgentVariables.Create.route) }
            Self.record("DeepgramContracts.API.V1.Projects.AgentVariables.Get.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.AgentVariables.Get.route) }
            Self.record("DeepgramContracts.API.V1.Projects.AgentVariables.Update.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.AgentVariables.Update.route) }
            Self.record("DeepgramContracts.API.V1.Projects.AgentVariables.Delete.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.AgentVariables.Delete.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Leave.Delete.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Leave.Delete.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Models.List.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Models.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Models.Get.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Models.Get.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Keys.List.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Keys.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Keys.Create.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Keys.Create.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Keys.Get.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Keys.Get.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Keys.Delete.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Keys.Delete.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Members.Scopes.List.route", expected: 4) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Members.Scopes.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Members.Scopes.Update.route", expected: 4) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Members.Scopes.Update.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Members.List.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Members.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Members.Delete.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Members.Delete.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Invites.List.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Invites.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Invites.Create.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Invites.Create.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Invites.Delete.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Invites.Delete.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Requests.List.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Requests.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Requests.Get.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Requests.Get.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Usage.Fields.List.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Usage.Fields.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Usage.Breakdown.Get.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Usage.Breakdown.Get.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Usage.Get.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Usage.Get.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Balances.List.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Balances.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Balances.Get.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Balances.Get.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Billing.Breakdown.Get.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Billing.Breakdown.Get.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Billing.Fields.List.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Billing.Fields.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Purchases.List.route", expected: 3) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Purchases.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.List.route", expected: 3) {
                Benchmark.consume(DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.List.route)
            }
            Self.record("DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Create.route", expected: 3) {
                Benchmark.consume(DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Create.route)
            }
            Self.record("DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Get.route", expected: 3) {
                Benchmark.consume(DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Get.route)
            }
            Self.record("DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Delete.route", expected: 3) {
                Benchmark.consume(DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials.Delete.route)
            }
            Self.record("DeepgramContracts.API.V1.Projects.List.route", expected: 2) { Benchmark.consume(DeepgramContracts.API.V1.Projects.List.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Get.route", expected: 2) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Get.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Update.route", expected: 2) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Update.route) }
            Self.record("DeepgramContracts.API.V1.Projects.Delete.route", expected: 2) { Benchmark.consume(DeepgramContracts.API.V1.Projects.Delete.route) }
            Self.record("DeepgramContracts.API.V1.Listen.TranscribeURL.route", expected: 2) { Benchmark.consume(DeepgramContracts.API.V1.Listen.TranscribeURL.route) }
            Self.record("DeepgramContracts.API.V1.Listen.TranscribeFile.route", expected: 2) { Benchmark.consume(DeepgramContracts.API.V1.Listen.TranscribeFile.route) }
            Self.record("DeepgramContracts.API.V1.Speak.Generate.route", expected: 2) { Benchmark.consume(DeepgramContracts.API.V1.Speak.Generate.route) }
            Self.record("DeepgramContracts.API.V1.Read.Analyze.route", expected: 2) { Benchmark.consume(DeepgramContracts.API.V1.Read.Analyze.route) }
            Self.record("DeepgramContracts.API.V1.Models.List.route", expected: 2) { Benchmark.consume(DeepgramContracts.API.V1.Models.List.route) }
            Self.record("DeepgramContracts.API.V1.Models.Get.route", expected: 2) { Benchmark.consume(DeepgramContracts.API.V1.Models.Get.route) }
            Self.record("DeepgramContracts.API.V1.Auth.Grant.Create.route", expected: 2) { Benchmark.consume(DeepgramContracts.API.V1.Auth.Grant.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DeepgramContracts.API.V2.Speak.Generate.route", expected: 2) { Benchmark.consume(DeepgramContracts.API.V2.Speak.Generate.route) }
        }
    }
#endif
