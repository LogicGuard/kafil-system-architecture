# Data Consistency and Integration Patterns

- Document ID: `KAFIL-ARCH-DATA-0002`
- Version: 0.1.0
- Status: Engineering baseline

## 1. Consistency boundaries

Strong consistency is required inside an aggregate and its authoritative context transaction where invariants demand it. Across bounded contexts, prefer asynchronous publication and eventual consistency unless a documented business invariant requires synchronous validation.

Do not create a platform-wide distributed transaction.

## 2. Transactional event publication

For state changes that must publish an event:
1. Validate command, actor authority and policy.
2. Apply the domain transaction and append an outbox record atomically.
3. Publish outbox event to the event backbone.
4. Mark publication status and preserve retry metadata.
5. Consumer validates schema, authorization context and idempotency key.
6. Consumer commits business state and inbox/idempotency record atomically.
7. Failed messages move to a governed dead-letter queue with alert and replay process.

## 3. Idempotency and replay

- Producers generate globally unique message IDs.
- Consumers maintain deduplication at the relevant aggregate/consumer boundary.
- Reprocessing must not duplicate business effects.
- Replay requires an authorized operator, bounded scope, rate limit, reason and audit record.
- Event-time and processing-time remain distinct.
- Corrections are represented as new versioned events or explicit correction records, not silent historical rewrites.

## 4. Ordering

Global ordering is not assumed. Ordering requirements must be declared per aggregate or partition key. If a workflow requires sequential state transitions, the owning context validates sequence/version before commit.

## 5. Sagas and process managers

Use a saga/process manager only for a long-running business process spanning multiple context owners. The process manager:
- owns process state and timeout policy;
- issues typed requests through published interfaces;
- records each step and outcome;
- supports timeout, compensation or safe stop;
- cannot bypass domain authorization or write to another context's database.

## 6. API versus event selection

Use synchronous API calls for:
- authenticated queries requiring immediate response;
- validation of a proposed state transition;
- retrieval of a bounded resource;
- policy decision requests where the caller must block pending a result.

Use asynchronous events for:
- publication of a completed fact;
- long-running ingestion, analysis or simulation;
- notifications and status transitions;
- data-product publication and downstream projections.

Do not use the event bus as a generic remote-procedure-call mechanism.

## 7. Error handling

- Bounded retries with exponential backoff and jitter.
- Circuit breakers for unstable dependencies.
- Explicit timeout and cancellation semantics.
- Dead-letter handling with owner and remediation path.
- Backpressure and per-consumer quotas.
- Graceful degradation for non-critical dependencies.
- Fail closed for protected state transitions when identity or policy services are unavailable.

## 8. Contract governance

Every interface must declare owner, consumer, schema/version, security classification, authentication, authorization, idempotency, ordering, timeout, retry, error model, retention, observability and compatibility policy.

Detailed schemas and topic/API names will be created after candidate service approval.
