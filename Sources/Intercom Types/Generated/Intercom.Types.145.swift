public import Intercom_Types_1
public import JSON

extension Intercom {
    public enum EventDetails: Hashable, Sendable, JSON.Coded {
        indirect case conversationAttributeUpdatedByWorkflow(Intercom.ConversationAttributeUpdatedByWorkflow)
        indirect case conversationAttributeUpdatedByAdmin(Intercom.ConversationAttributeUpdatedByAdmin)
        indirect case conversationAttributeUpdatedByUser(Intercom.ConversationAttributeUpdatedByUser)
        indirect case customActionStarted(Intercom.CustomActionStarted)
        indirect case customActionFinished(Intercom.CustomActionFinished)
        indirect case operatorWorkflowEvent(Intercom.OperatorWorkflowEvent)
        indirect case callSummary(Intercom.CallSummary)
        indirect case aiAgentEventOtpEmailVerificationFailed(Intercom.AiAgentEventOtpEmailVerificationFailed)
        indirect case standalonePlatformHandoff(Intercom.StandalonePlatformHandoff)
        case other(JSON)
    }
}

extension Intercom.EventDetails {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["workflow", "attribute"]) {
                    return .conversationAttributeUpdatedByWorkflow(try Intercom.ConversationAttributeUpdatedByWorkflow.coder.parse(json: json))
                }
                if json.isObject && Intercom.has(json, ["workflow", "event"]) { return .operatorWorkflowEvent(try Intercom.OperatorWorkflowEvent.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["attribute"]) {
                    do throws(JSON.Error) {
                        return .conversationAttributeUpdatedByAdmin(try Intercom.ConversationAttributeUpdatedByAdmin.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Intercom.has(json, ["attribute"]) { return .conversationAttributeUpdatedByUser(try Intercom.ConversationAttributeUpdatedByUser.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["action"]) {
                    do throws(JSON.Error) {
                        return .customActionStarted(try Intercom.CustomActionStarted.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Intercom.has(json, ["action"]) { return .customActionFinished(try Intercom.CustomActionFinished.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["call_id"]) { return .callSummary(try Intercom.CallSummary.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["event"]) { return .aiAgentEventOtpEmailVerificationFailed(try Intercom.AiAgentEventOtpEmailVerificationFailed.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["handoff"]) { return .standalonePlatformHandoff(try Intercom.StandalonePlatformHandoff.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .conversationAttributeUpdatedByWorkflow(let value): try Intercom.ConversationAttributeUpdatedByWorkflow.coder.json(value)
                case .conversationAttributeUpdatedByAdmin(let value): try Intercom.ConversationAttributeUpdatedByAdmin.coder.json(value)
                case .conversationAttributeUpdatedByUser(let value): try Intercom.ConversationAttributeUpdatedByUser.coder.json(value)
                case .customActionStarted(let value): try Intercom.CustomActionStarted.coder.json(value)
                case .customActionFinished(let value): try Intercom.CustomActionFinished.coder.json(value)
                case .operatorWorkflowEvent(let value): try Intercom.OperatorWorkflowEvent.coder.json(value)
                case .callSummary(let value): try Intercom.CallSummary.coder.json(value)
                case .aiAgentEventOtpEmailVerificationFailed(let value): try Intercom.AiAgentEventOtpEmailVerificationFailed.coder.json(value)
                case .standalonePlatformHandoff(let value): try Intercom.StandalonePlatformHandoff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
