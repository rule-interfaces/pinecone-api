public import JSON

extension Pinecone.Nexus {
    public enum QueryEvent: Hashable, Sendable, JSON.Coded {
        indirect case queryCreatedEvent(Pinecone.Nexus.QueryCreatedEvent)
        indirect case queryStepEvent(Pinecone.Nexus.QueryStepEvent)
        indirect case queryOutputTextDeltaEvent(Pinecone.Nexus.QueryOutputTextDeltaEvent)
        indirect case turnRollup(Pinecone.Nexus.TurnRollup)
        indirect case querySynthesis(Pinecone.Nexus.QuerySynthesis)
        indirect case queryTraceEvent(Pinecone.Nexus.QueryTraceEvent)
        indirect case queryTerminalEvent(Pinecone.Nexus.QueryTerminalEvent)
        case other(JSON)
    }
}

extension Pinecone.Nexus.QueryEvent {
    public static var coder: Pinecone.Nexus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Pinecone.Nexus.has(json, ["step_id", "status", "commentary"]) { return .queryStepEvent(try Pinecone.Nexus.QueryStepEvent.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .queryCreatedEvent(try Pinecone.Nexus.QueryCreatedEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .queryOutputTextDeltaEvent(try Pinecone.Nexus.QueryOutputTextDeltaEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .turnRollup(try Pinecone.Nexus.TurnRollup.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .querySynthesis(try Pinecone.Nexus.QuerySynthesis.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .queryTraceEvent(try Pinecone.Nexus.QueryTraceEvent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .queryTerminalEvent(try Pinecone.Nexus.QueryTerminalEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queryCreatedEvent(let value): try Pinecone.Nexus.QueryCreatedEvent.coder.json(value)
                case .queryStepEvent(let value): try Pinecone.Nexus.QueryStepEvent.coder.json(value)
                case .queryOutputTextDeltaEvent(let value): try Pinecone.Nexus.QueryOutputTextDeltaEvent.coder.json(value)
                case .turnRollup(let value): try Pinecone.Nexus.TurnRollup.coder.json(value)
                case .querySynthesis(let value): try Pinecone.Nexus.QuerySynthesis.coder.json(value)
                case .queryTraceEvent(let value): try Pinecone.Nexus.QueryTraceEvent.coder.json(value)
                case .queryTerminalEvent(let value): try Pinecone.Nexus.QueryTerminalEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
