# TrendStore Monitoring

## Monitoring Platform

TrendStore uses Amazon CloudWatch for centralized monitoring,
metrics collection, log management, dashboards, and alarms.

AWS services used:
- Amazon CloudWatch Container Insights
- Amazon CloudWatch Logs
- Amazon CloudWatch Metrics
- Amazon CloudWatch Alarms
- Amazon Simple Notification Service (SNS)

No additional open-source monitoring stack is required.

## Container Insights

The Amazon CloudWatch Observability EKS add-on is installed
on the `trendstore-eks` cluster.

The add-on deploys:
- CloudWatch Agent for metrics collection
- Fluent Bit for container log collection
- CloudWatch Observability controller

Metrics are collected from both EKS worker nodes and
the Kubernetes workloads.

## Monitoring Objectives

1. Monitor Kubernetes worker node health.
2. Monitor node CPU and memory utilization.
3. Monitor pod CPU and memory utilization.
4. Monitor cluster node count and running pods.
5. Monitor container restart counts and pod status.
6. Collect application, host, and Kubernetes logs.
7. Detect high resource utilization through CloudWatch alarms.
8. Send alarm notifications through Amazon SNS email subscriptions.

## CloudWatch Dashboard

Dashboard name:

`TrendStore-Monitoring-Dashboard`

Dashboard widgets and metrics:

| Widget | CloudWatch metric |
|---|---|
| Infrastructure CPU | node_cpu_utilization |
| Infrastructure Memory | node_memory_utilization |
| Cluster Overview | cluster_node_count |
| Cluster Overview | cluster_number_of_running_pods |
| Container Restarts | pod_number_of_container_restarts |
| Application CPU | pod_cpu_utilization |
| Application Memory | pod_memory_utilization |

## CloudWatch Alarms

Four alarms monitor the two EKS worker nodes.

| Alarm | Metric | Threshold |
|---|---|---|
| TrendStore-Worker1-High-CPU | node_cpu_utilization | Greater than 80% |
| TrendStore-Worker2-High-CPU | node_cpu_utilization | Greater than 80% |
| TrendStore-Worker1-High-Memory | node_memory_utilization | Greater than 80% |
| TrendStore-Worker2-High-Memory | node_memory_utilization | Greater than 80% |

Alarm evaluation:
- Statistic: Average
- Period: 5 minutes
- Evaluation: 2 out of 2 datapoints

All four alarms were verified in the OK state.

## SNS Notifications

SNS topic:

`trendstore-cloudwatch-alerts`

An email subscription is configured and confirmed.
CloudWatch alarm actions publish notifications to this SNS topic
when an alarm enters the ALARM state.

## CloudWatch Log Groups

The following log groups are configured:

- /aws/containerinsights/trendstore-eks/application
- /aws/containerinsights/trendstore-eks/dataplane
- /aws/containerinsights/trendstore-eks/host
- /aws/containerinsights/trendstore-eks/performance
- /aws/eks/trendstore-eks/cluster

Application log streams from both EKS worker nodes were verified.

EKS control-plane logging is enabled for:
- API
- Audit
- Authenticator
- Controller Manager
- Scheduler

## Monitoring Architecture

1. TrendStore containers run as Kubernetes pods in Amazon EKS.
2. CloudWatch Agent collects infrastructure and workload metrics.
3. Fluent Bit collects container logs.
4. Container Insights sends monitoring data to CloudWatch.
5. CloudWatch dashboards display cluster and application metrics.
6. CloudWatch alarms evaluate CPU and memory thresholds.
7. SNS sends email notifications when configured alarms trigger.

## Verification

The following were verified:

- CloudWatch Observability EKS add-on is ACTIVE.
- CloudWatch Agent pods are running on both worker nodes.
- Fluent Bit pods are running on both worker nodes.
- Container Insights displays cluster performance metrics.
- Four CPU and memory alarms are in the OK state.
- SNS email subscription is confirmed.
- CloudWatch dashboard is created.
- Application log streams from both worker nodes are present.
