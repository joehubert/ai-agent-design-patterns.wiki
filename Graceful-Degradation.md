[Home](Home)::[Overview of Patterns](Overview-of-Patterns)

## Classification
[Resilience Pattern](Resilience-Patterns)

## Intent
Enable AI systems to maintain basic functionality when optimal resources are unavailable by implementing tiered capability models that scale back features rather than failing completely.

## Also Known As
- Graceful Fallback
- Degradation of Service
- Progressive Reduction
- Capability Scaling

## Motivation
AI applications, especially those powered by LLMs, often depend on high-performance, resource-intensive models to deliver their full range of capabilities. However, these systems may face constraints such as:

- Network outages or high latency connections
- Rate limiting from underlying model providers
- Cost constraints during usage spikes
- Hardware failures or resource limitations
- Model unavailability due to maintenance

Traditional approaches that rely solely on single-model architectures typically result in complete service failure when the primary model becomes unavailable. The Graceful Degradation pattern ensures continued operation even under suboptimal conditions by providing alternative pathways with reduced but acceptable capabilities.

Consider a customer service AI agent that normally uses a powerful LLM to handle complex queries. During peak loads or outages, rather than going offline completely, it can switch to lighter models for handling simple queries, use cached responses for common questions, or fall back to structured decision trees for the most basic interactions.

## Applicability
Use the Graceful Degradation pattern when:

- Your system depends on external API services with potential availability issues
- Cost optimization is important during usage spikes
- You need high reliability even when optimal resources are unavailable
- You have a mix of simple and complex operations that could be routed differently
- You serve users with varying internet connectivity or device capabilities
- Your application has critical functions that must remain available even during partial system failures
- You want to implement resource conservation measures during high demand periods

## Structure
To do...

## Components

- **Service Level Manager**: Monitors system health, resource availability, and performance metrics to determine the current operational tier.

- **Capability Registry**: Maintains a catalog of available functions with their resource requirements, importance ratings, and degradation options.

- **Routing Controller**: Directs requests to appropriate processing pathways based on current service level and request complexity.

- **Tiered Model Access**: Provides interfaces to models of varying capabilities and resource requirements, from high-performance to lightweight alternatives.

- **Caching Layer**: Stores and retrieves previous responses for common queries to reduce dependence on live model inference.

- **Fallback Processors**: Implements simpler, rule-based solutions for essential functions when AI processing is limited or unavailable.

- **User Communication Module**: Provides appropriate notifications to users about current service levels and capability limitations.

## Interactions

1. The Service Level Manager continuously assesses system conditions, determining the current operational tier based on resource availability, latency, error rates, and cost constraints.

2. When a request arrives, the Routing Controller consults both the current service level and the Capability Registry to determine the appropriate processing pathway.

3. Under optimal conditions, requests are routed to the primary, high-capability models and processing systems.

4. As conditions degrade, the system progressively shifts to more resource-efficient alternatives:
   - Routing simpler queries to lightweight models
   - Leveraging cached responses for common questions
   - Activating rule-based fallback processors for essential functions
   - Temporarily disabling non-critical features

5. The User Communication Module informs users about current limitations and expected service levels, managing expectations appropriately.

6. As system conditions improve, the Service Level Manager signals a return to higher capability tiers, restoring full functionality progressively.

## Consequences

### Benefits
- **Increased Resilience**: The system continues functioning even during resource constraints or failures.
- **Cost Management**: Enables dynamic scaling of resource usage based on demand and availability.
- **Improved User Experience**: Provides partial functionality rather than complete failure.
- **Graceful User Communication**: Sets appropriate expectations during degraded operation.

### Limitations
- **Implementation Complexity**: Requires maintaining multiple processing pathways and fallback mechanisms.
- **Feature Consistency**: Ensuring coherent behavior across different capability tiers can be challenging.
- **Testing Overhead**: Necessitates testing all degradation paths and transition scenarios.
- **Potential for Confusion**: Users may not understand why capability varies at different times.

### Performance Implications
- May increase system complexity and operational overhead
- Requires additional logic to determine appropriate service levels
- Cache management introduces memory considerations
- Multiple model options increase deployment complexity

## Implementation

1. **Map Critical Functions**:
   - Identify core vs. optional features in your application
   - Assign priority levels to different capabilities
   - Define minimum acceptable performance for essential functions

2. **Design Tiered Service Levels**:
   - Define distinct operational tiers (e.g., Full, Enhanced, Standard, Basic, Emergency)
   - Specify which features are available at each tier
   - Create transition rules between tiers

3. **Implement Health Monitoring**:
   - Track key metrics like error rates, latency, and resource utilization
   - Define thresholds that trigger service level changes
   - Build alerting for transitions between tiers

4. **Create Fallback Mechanisms**:
   - Develop lightweight model alternatives for critical functions
   - Implement rule-based systems for core operations
   - Build caching strategies for common queries

5. **Establish Communication Protocols**:
   - Design user notifications for service level changes
   - Provide clear expectations during degraded operation
   - Train support teams on explaining degraded functionality

6. **Test Degradation Scenarios**:
   - Simulate resource constraints and failures
   - Verify behavior at each service tier
   - Ensure smooth transitions between tiers

## Code Examples
To do...

## Variations

### **Time-Based Degradation**
Schedules different service levels based on time periods, such as reducing non-essential features during known peak usage hours to preserve resources for critical functions.

### **User-Tiered Degradation**
Applies different service levels to different user categories, maintaining higher capabilities for premium users or critical services while reducing functionality for others during resource constraints.

### **Progressive Feature Reduction**
Implements fine-grained, incremental removal of features rather than distinct service tiers, gradually reducing functionality as resources become constrained.

### **Context-Aware Degradation**
Adjusts capability levels based on the specific context of the interaction, maintaining full functionality for critical operations while degrading less important ones.

## Real-World Examples

- **Customer Service Chatbots**: During high traffic periods, chatbots may switch from using complex generative models for all queries to using them only for complex cases while handling common questions with retrieval-based approaches.

- **Content Moderation Systems**: When experiencing high volume, moderation systems might shift from comprehensive AI analysis to focusing on high-risk content while applying simpler rule-based checks to lower-risk material.

- **AI Writing Assistants**: During API outages, writing assistants can fall back to local spelling and grammar checking, cached suggestions, and simplified editing tools rather than going completely offline.

- **Recommendation Engines**: E-commerce platforms can degrade from personalized, real-time recommendations to category-based or popularity-based recommendations during system stress.

## Related Patterns

- **[Fallback Chains](Fallback-Chains)**: Complements Graceful Degradation by providing specific mechanisms for trying alternative processing approaches when primary methods fail.

- **[Complexity-Based Routing](Complexity‐Based-Routing)**: Often used within a Graceful Degradation strategy to direct requests to appropriate models based on both complexity and current resource availability.

- **[Semantic Caching](Semantic-Caching)**: Provides one mechanism for degradation by serving cached responses during resource constraints.

- **Circuit Breaker**: Protects system components from cascading failures by temporarily disabling operations when error rates exceed thresholds, often used alongside Graceful Degradation.

- **Bulkhead**: Isolates system components to contain failures, allowing parts of the system to remain functional even when others fail.