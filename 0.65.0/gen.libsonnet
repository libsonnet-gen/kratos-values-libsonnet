{
  // Horizontal pod autoscaling configuration
  autoscaling: {
    // Transforms each element using the function f.
    mapExtraMetrics(f): { autoscaling+: { extraMetrics: std.map(f, super.extraMetrics) } },
    // Set custom behavior https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/#configurable-scaling-behavior
    withBehavior(behavior): { autoscaling+: { behavior: behavior } },
    // Set custom behavior https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/#configurable-scaling-behavior
    //
    // **Note:** This function merges passed data with existing values
    withBehaviorMixin(behavior): { autoscaling+: { behavior+: behavior } },
    // Default: `false`
    withEnabled(enabled): { autoscaling+: { enabled: enabled } },
    // Add extraContainer container resource metrics https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/#container-resource-metrics
    withExtraMetrics(extraMetrics): { autoscaling+: { extraMetrics: if std.isArray(v=extraMetrics) then extraMetrics else [extraMetrics] } },
    // Add extraContainer container resource metrics https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/#container-resource-metrics
    //
    // **Note:** This function appends passed data to existing values
    withExtraMetricsMixin(extraMetrics): { autoscaling+: { extraMetrics+: if std.isArray(v=extraMetrics) then extraMetrics else [extraMetrics] } },
    // Default: `3`
    withMaxReplicas(maxReplicas): { autoscaling+: { maxReplicas: maxReplicas } },
    // Default: `1`
    withMinReplicas(minReplicas): { autoscaling+: { minReplicas: minReplicas } },
    withTargetCPU(targetCPU): { autoscaling+: { targetCPU: targetCPU } },
    // **Note:** This function merges passed data with existing values
    withTargetCPUMixin(targetCPU): { autoscaling+: { targetCPU+: targetCPU } },
    withTargetMemory(targetMemory): { autoscaling+: { targetMemory: targetMemory } },
    // **Note:** This function merges passed data with existing values
    withTargetMemoryMixin(targetMemory): { autoscaling+: { targetMemory+: targetMemory } },
  },
  // SQL cleanup cron job configuration
  cleanup: {
    // Configure how many records are cleaned per run
    //
    // Default: `100`
    withBatchSize(batchSize): { cleanup+: { batchSize: batchSize } },
    // Enable cleanup of stale database rows by periodically running the cleanup sql command
    //
    // Default: `false`
    withEnabled(enabled): { cleanup+: { enabled: enabled } },
    // Configure the youngest records to keep
    //
    // Default: `"6h"`
    withKeepLast(keepLast): { cleanup+: { keepLast: keepLast } },
    // Configure how long to wait between each table cleanup
    //
    // Default: `"1m0s"`
    withSleepTables(sleepTables): { cleanup+: { sleepTables: sleepTables } },
  },
  configmap: {
    // If you do want to specify annotations for configmap, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'annotations:'.
    withAnnotations(annotations): { configmap+: { annotations: annotations } },
    // If you do want to specify annotations for configmap, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'annotations:'.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { configmap+: { annotations+: annotations } },
    // switch to false to prevent checksum annotations being maintained and propogated to the pods
    //
    // Default: `true`
    withHashSumEnabled(hashSumEnabled): { configmap+: { hashSumEnabled: hashSumEnabled } },
  },
  // Configuration of the courier
  courier: {
    // Default: `true`
    withEnabled(enabled): { courier+: { enabled: enabled } },
  },
  // CronJob configuration
  cronjob: {
    cleanup: {
      // Transforms each element using the function f.
      mapCustomArgs(f): { cronjob+: { cleanup+: { customArgs: std.map(f, super.customArgs) } } },
      // Transforms each element using the function f.
      mapExtraContainers(f): { cronjob+: { cleanup+: { extraContainers: std.map(f, super.extraContainers) } } },
      // Transforms each element using the function f.
      mapExtraEnv(f): { cronjob+: { cleanup+: { extraEnv: std.map(f, super.extraEnv) } } },
      // Transforms each element using the function f.
      mapTolerations(f): { cronjob+: { cleanup+: { tolerations: std.map(f, super.tolerations) } } },
      // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
      podMetadata: {
        // Extra pod level annotations
        withAnnotations(annotations): { cronjob+: { cleanup+: { podMetadata+: { annotations: annotations } } } },
        // Extra pod level annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { cronjob+: { cleanup+: { podMetadata+: { annotations+: annotations } } } },
        // Extra pod level labels
        withLabels(labels): { cronjob+: { cleanup+: { podMetadata+: { labels: labels } } } },
        // Extra pod level labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { cronjob+: { cleanup+: { podMetadata+: { labels+: labels } } } },
      },
      // We usually recommend not to specify default resources and to leave this as a conscious choice for the user. This also increases chances charts run on environments with little resources, such as Minikube. If you do want to specify resources, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'resources:'. limits: cpu: 100m memory: 128Mi requests: cpu: 100m memory: 128Mi
      resources: {
        withLimits(limits): { cronjob+: { cleanup+: { resources+: { limits: limits } } } },
        // **Note:** This function merges passed data with existing values
        withLimitsMixin(limits): { cronjob+: { cleanup+: { resources+: { limits+: limits } } } },
        withRequests(requests): { cronjob+: { cleanup+: { resources+: { requests: requests } } } },
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { cronjob+: { cleanup+: { resources+: { requests+: requests } } } },
      },
      // Specify the serviceAccountName value. Sometime you need to provide specific permissions for the cleanup cronjob. For example installing Kratos on a cluster with a PosSecurityPolicy and Istio. Uncomment if you need to provide a ServiceAccount for the cleanup cronjob.
      serviceAccount: {
        // Annotations to add to the service account
        annotations: {
          // Default: `"pre-install, pre-upgrade"`
          withHelmShHook(helmShHook): { cronjob+: { cleanup+: { serviceAccount+: { annotations+: { 'helm.sh/hook': helmShHook } } } } },
          // Default: `"before-hook-creation"`
          withHelmShHookDeletePolicy(helmShHookDeletePolicy): { cronjob+: { cleanup+: { serviceAccount+: { annotations+: { 'helm.sh/hook-delete-policy': helmShHookDeletePolicy } } } } },
          // Default: `"0"`
          withHelmShHookWeight(helmShHookWeight): { cronjob+: { cleanup+: { serviceAccount+: { annotations+: { 'helm.sh/hook-weight': helmShHookWeight } } } } },
        },
        // Annotations to add to the service account
        withAnnotations(annotations): { cronjob+: { cleanup+: { serviceAccount+: { annotations: annotations } } } },
        // Annotations to add to the service account
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { cronjob+: { cleanup+: { serviceAccount+: { annotations+: annotations } } } },
        // Set automounting of the SA token
        //
        // Default: `true`
        withAutomountServiceAccountToken(automountServiceAccountToken): { cronjob+: { cleanup+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } } },
        // Specifies whether a service account should be created
        //
        // Default: `true`
        withCreate(create): { cronjob+: { cleanup+: { serviceAccount+: { create: create } } } },
        // The name of the service account to use. If not set and create is true, a name is generated using the fullname template
        //
        // Default: `""`
        withName(name): { cronjob+: { cleanup+: { serviceAccount+: { name: name } } } },
      },
      // Configure node affinity
      withAffinity(affinity): { cronjob+: { cleanup+: { affinity: affinity } } },
      // Configure node affinity
      //
      // **Note:** This function merges passed data with existing values
      withAffinityMixin(affinity): { cronjob+: { cleanup+: { affinity+: affinity } } },
      // Set custom cron job level annotations
      withAnnotations(annotations): { cronjob+: { cleanup+: { annotations: annotations } } },
      // Set custom cron job level annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { cronjob+: { cleanup+: { annotations+: annotations } } },
      // Set automounting of the SA token in job's pod
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { cronjob+: { cleanup+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Configure the arguments of the entrypoint, overriding the default value
      withCustomArgs(customArgs): { cronjob+: { cleanup+: { customArgs: if std.isArray(v=customArgs) then customArgs else [customArgs] } } },
      // Configure the arguments of the entrypoint, overriding the default value
      //
      // **Note:** This function appends passed data to existing values
      withCustomArgsMixin(customArgs): { cronjob+: { cleanup+: { customArgs+: if std.isArray(v=customArgs) then customArgs else [customArgs] } } },
      // If you want to add extra sidecar containers.
      withExtraContainers(extraContainers): { cronjob+: { cleanup+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } } },
      // If you want to add extra sidecar containers.
      //
      // **Note:** This function appends passed data to existing values
      withExtraContainersMixin(extraContainers): { cronjob+: { cleanup+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } } },
      // Array of extra envs to be passed to the cronjob. This takes precedence over deployment variables. Kubernetes format is expected. Value is processed with Helm `tpl` - name: FOO value: BAR
      withExtraEnv(extraEnv): { cronjob+: { cleanup+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      // Array of extra envs to be passed to the cronjob. This takes precedence over deployment variables. Kubernetes format is expected. Value is processed with Helm `tpl` - name: FOO value: BAR
      //
      // **Note:** This function appends passed data to existing values
      withExtraEnvMixin(extraEnv): { cronjob+: { cleanup+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      // If you want to add extra init containers.
      //
      // Default: `""`
      withExtraInitContainers(extraInitContainers): { cronjob+: { cleanup+: { extraInitContainers: extraInitContainers } } },
      // Set custom cron job level labels
      withLabels(labels): { cronjob+: { cleanup+: { labels: labels } } },
      // Set custom cron job level labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { cronjob+: { cleanup+: { labels+: labels } } },
      // Configure node labels for pod assignment
      withNodeSelector(nodeSelector): { cronjob+: { cleanup+: { nodeSelector: nodeSelector } } },
      // Configure node labels for pod assignment
      //
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { cronjob+: { cleanup+: { nodeSelector+: nodeSelector } } },
      // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
      withPodMetadata(podMetadata): { cronjob+: { cleanup+: { podMetadata: podMetadata } } },
      // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
      //
      // **Note:** This function merges passed data with existing values
      withPodMetadataMixin(podMetadata): { cronjob+: { cleanup+: { podMetadata+: podMetadata } } },
      // We usually recommend not to specify default resources and to leave this as a conscious choice for the user. This also increases chances charts run on environments with little resources, such as Minikube. If you do want to specify resources, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'resources:'. limits: cpu: 100m memory: 128Mi requests: cpu: 100m memory: 128Mi
      withResources(resources): { cronjob+: { cleanup+: { resources: resources } } },
      // We usually recommend not to specify default resources and to leave this as a conscious choice for the user. This also increases chances charts run on environments with little resources, such as Minikube. If you do want to specify resources, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'resources:'. limits: cpu: 100m memory: 128Mi requests: cpu: 100m memory: 128Mi
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { cronjob+: { cleanup+: { resources+: resources } } },
      // Configure how often the cron job is ran
      //
      // Default: `"0 */1 * * *"`
      withSchedule(schedule): { cronjob+: { cleanup+: { schedule: schedule } } },
      // Specify the serviceAccountName value. Sometime you need to provide specific permissions for the cleanup cronjob. For example installing Kratos on a cluster with a PosSecurityPolicy and Istio. Uncomment if you need to provide a ServiceAccount for the cleanup cronjob.
      withServiceAccount(serviceAccount): { cronjob+: { cleanup+: { serviceAccount: serviceAccount } } },
      // Specify the serviceAccountName value. Sometime you need to provide specific permissions for the cleanup cronjob. For example installing Kratos on a cluster with a PosSecurityPolicy and Istio. Uncomment if you need to provide a ServiceAccount for the cleanup cronjob.
      //
      // **Note:** This function merges passed data with existing values
      withServiceAccountMixin(serviceAccount): { cronjob+: { cleanup+: { serviceAccount+: serviceAccount } } },
      // Set sharing process namespace
      //
      // Default: `false`
      withShareProcessNamespace(shareProcessNamespace): { cronjob+: { cleanup+: { shareProcessNamespace: shareProcessNamespace } } },
      // Configure node tolerations
      withTolerations(tolerations): { cronjob+: { cleanup+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // Configure node tolerations
      //
      // **Note:** This function appends passed data to existing values
      withTolerationsMixin(tolerations): { cronjob+: { cleanup+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
    },
    withCleanup(cleanup): { cronjob+: { cleanup: cleanup } },
    // **Note:** This function merges passed data with existing values
    withCleanupMixin(cleanup): { cronjob+: { cleanup+: cleanup } },
  },
  // Configuration options for the k8s deployment
  deployment: {
    // Parameters for the automigration initContainer
    automigration: {
      // Transforms each element using the function f.
      mapExtraEnv(f): { deployment+: { automigration+: { extraEnv: std.map(f, super.extraEnv) } } },
      // Array of extra envs to be passed to the initContainer. Kubernetes format is expected. Value is processed with Helm `tpl` - name: FOO value: BAR
      withExtraEnv(extraEnv): { deployment+: { automigration+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
      // Array of extra envs to be passed to the initContainer. Kubernetes format is expected. Value is processed with Helm `tpl` - name: FOO value: BAR
      //
      // **Note:** This function appends passed data to existing values
      withExtraEnvMixin(extraEnv): { deployment+: { automigration+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { deployment+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { deployment+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { deployment+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { deployment+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapTolerations(f): { deployment+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { deployment+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
    podMetadata: {
      // Extra pod level annotations
      withAnnotations(annotations): { deployment+: { podMetadata+: { annotations: annotations } } },
      // Extra pod level annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { deployment+: { podMetadata+: { annotations+: annotations } } },
      // Extra pod level labels
      withLabels(labels): { deployment+: { podMetadata+: { labels: labels } } },
      // Extra pod level labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { deployment+: { podMetadata+: { labels+: labels } } },
    },
    // Pod level security context
    podSecurityContext: {
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { deployment+: { podSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `65534`
      withFsGroup(fsGroup): { deployment+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Default: `"OnRootMismatch"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { deployment+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Default: `65534`
      withRunAsGroup(runAsGroup): { deployment+: { podSecurityContext+: { runAsGroup: runAsGroup } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { deployment+: { podSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `65534`
      withRunAsUser(runAsUser): { deployment+: { podSecurityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { deployment+: { podSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { deployment+: { podSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    // Configure the readinessProbe parameters
    readinessProbe: {
      // Default: `5`
      withFailureThreshold(failureThreshold): { deployment+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { deployment+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { deployment+: { readinessProbe+: { periodSeconds: periodSeconds } } },
    },
    // Specify the serviceAccountName value. In some situations it is needed to provide specific permissions to Kratos deployments. Like for example installing Kratos on a cluster with a PosSecurityPolicy and Istio. Uncomment if it is needed to provide a ServiceAccount for the Kratos deployment.
    serviceAccount: {
      // Annotations to add to the service account
      withAnnotations(annotations): { deployment+: { serviceAccount+: { annotations: annotations } } },
      // Annotations to add to the service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { deployment+: { serviceAccount+: { annotations+: annotations } } },
      // Specifies whether a service account should be created
      //
      // Default: `true`
      withCreate(create): { deployment+: { serviceAccount+: { create: create } } },
      // The name of the service account to use. If not set and create is true, a name is generated using the fullname template
      //
      // Default: `""`
      withName(name): { deployment+: { serviceAccount+: { name: name } } },
    },
    // Configure the startupProbe parameters
    startupProbe: {
      // Default: `5`
      withFailureThreshold(failureThreshold): { deployment+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Default: `1`
      withInitialDelaySeconds(initialDelaySeconds): { deployment+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `1`
      withPeriodSeconds(periodSeconds): { deployment+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { deployment+: { startupProbe+: { successThreshold: successThreshold } } },
      // Default: `2`
      withTimeoutSeconds(timeoutSeconds): { deployment+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Configure node affinity
    withAffinity(affinity): { deployment+: { affinity: affinity } },
    // Configure node affinity
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { deployment+: { affinity+: affinity } },
    withAnnotations(annotations): { deployment+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { deployment+: { annotations+: annotations } },
    // Parameters for the automigration initContainer
    withAutomigration(automigration): { deployment+: { automigration: automigration } },
    // Parameters for the automigration initContainer
    //
    // **Note:** This function merges passed data with existing values
    withAutomigrationMixin(automigration): { deployment+: { automigration+: automigration } },
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { deployment+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Configure a custom livenessProbe. This overwrites the default object
    withCustomLivenessProbe(customLivenessProbe): { deployment+: { customLivenessProbe: customLivenessProbe } },
    // Configure a custom livenessProbe. This overwrites the default object
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { deployment+: { customLivenessProbe+: customLivenessProbe } },
    // Configure a custom readinessProbe. This overwrites the default object. The default probe sends an HTTP GET to kratos.config.serve.admin.port on the pod IP, so it fails when serve.admin.host binds the admin API to 127.0.0.1 (e.g. behind a sidecar). Set this probe in that case.
    withCustomReadinessProbe(customReadinessProbe): { deployment+: { customReadinessProbe: customReadinessProbe } },
    // Configure a custom readinessProbe. This overwrites the default object. The default probe sends an HTTP GET to kratos.config.serve.admin.port on the pod IP, so it fails when serve.admin.host binds the admin API to 127.0.0.1 (e.g. behind a sidecar). Set this probe in that case.
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { deployment+: { customReadinessProbe+: customReadinessProbe } },
    // Configure a custom startupProbe. This overwrites the default object. The default probe sends an HTTP GET to kratos.config.serve.admin.port on the pod IP, so it fails when serve.admin.host binds the admin API to 127.0.0.1 (e.g. behind a sidecar). Set this probe in that case.
    withCustomStartupProbe(customStartupProbe): { deployment+: { customStartupProbe: customStartupProbe } },
    // Configure a custom startupProbe. This overwrites the default object. The default probe sends an HTTP GET to kratos.config.serve.admin.port on the pod IP, so it fails when serve.admin.host binds the admin API to 127.0.0.1 (e.g. behind a sidecar). Set this probe in that case.
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { deployment+: { customStartupProbe+: customStartupProbe } },
    // Configure pod dnsConfig.
    withDnsConfig(dnsConfig): { deployment+: { dnsConfig: dnsConfig } },
    // Configure pod dnsConfig.
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { deployment+: { dnsConfig+: dnsConfig } },
    // Array of extra arguments to be passed down to the deployment. Kubernetes args format is expected - --foo - --sqa-opt-out
    withExtraArgs(extraArgs): { deployment+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Array of extra arguments to be passed down to the deployment. Kubernetes args format is expected - --foo - --sqa-opt-out
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { deployment+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // If you want to add extra sidecar containers.
    //
    // Default: `""`
    withExtraContainers(extraContainers): { deployment+: { extraContainers: extraContainers } },
    // Array of extra envs to be passed to the deployment. Kubernetes format is expected. Value is processed with Helm `tpl` - name: FOO value: BAR
    withExtraEnv(extraEnv): { deployment+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Array of extra envs to be passed to the deployment. Kubernetes format is expected. Value is processed with Helm `tpl` - name: FOO value: BAR
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { deployment+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // If you want to add extra init containers. These are processed before the migration init container.
    //
    // Default: `""`
    withExtraInitContainers(extraInitContainers): { deployment+: { extraInitContainers: extraInitContainers } },
    withExtraVolumeMounts(extraVolumeMounts): { deployment+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { deployment+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // If you want to mount external volume For example, mount a secret containing Certificate root CA to verify database TLS connection.
    withExtraVolumes(extraVolumes): { deployment+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // If you want to mount external volume For example, mount a secret containing Certificate root CA to verify database TLS connection.
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { deployment+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withLabels(labels): { deployment+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { deployment+: { labels+: labels } },
    withLifecycle(lifecycle): { deployment+: { lifecycle: lifecycle } },
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { deployment+: { lifecycle+: lifecycle } },
    // Node labels for pod assignment.
    withNodeSelector(nodeSelector): { deployment+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { deployment+: { nodeSelector+: nodeSelector } },
    // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
    withPodMetadata(podMetadata): { deployment+: { podMetadata: podMetadata } },
    // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
    //
    // **Note:** This function merges passed data with existing values
    withPodMetadataMixin(podMetadata): { deployment+: { podMetadata+: podMetadata } },
    // Pod level security context
    withPodSecurityContext(podSecurityContext): { deployment+: { podSecurityContext: podSecurityContext } },
    // Pod level security context
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { deployment+: { podSecurityContext+: podSecurityContext } },
    // Pod priority https://kubernetes.io/docs/concepts/configuration/pod-priority-preemption/
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { deployment+: { priorityClassName: priorityClassName } },
    // Configure the readinessProbe parameters
    withReadinessProbe(readinessProbe): { deployment+: { readinessProbe: readinessProbe } },
    // Configure the readinessProbe parameters
    //
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { deployment+: { readinessProbe+: readinessProbe } },
    // Set desired resource parameters We usually recommend not to specify default resources and to leave this as a conscious choice for the user. This also increases chances charts run on environments with little resources, such as Minikube. If you do want to specify resources, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'resources:'.
    withResources(resources): { deployment+: { resources: resources } },
    // Set desired resource parameters We usually recommend not to specify default resources and to leave this as a conscious choice for the user. This also increases chances charts run on environments with little resources, such as Minikube. If you do want to specify resources, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'resources:'.
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { deployment+: { resources+: resources } },
    // Number of revisions kept in history
    //
    // Default: `5`
    withRevisionHistoryLimit(revisionHistoryLimit): { deployment+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Specify the serviceAccountName value. In some situations it is needed to provide specific permissions to Kratos deployments. Like for example installing Kratos on a cluster with a PosSecurityPolicy and Istio. Uncomment if it is needed to provide a ServiceAccount for the Kratos deployment.
    withServiceAccount(serviceAccount): { deployment+: { serviceAccount: serviceAccount } },
    // Specify the serviceAccountName value. In some situations it is needed to provide specific permissions to Kratos deployments. Like for example installing Kratos on a cluster with a PosSecurityPolicy and Istio. Uncomment if it is needed to provide a ServiceAccount for the Kratos deployment.
    //
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { deployment+: { serviceAccount+: serviceAccount } },
    // Configure the startupProbe parameters
    withStartupProbe(startupProbe): { deployment+: { startupProbe: startupProbe } },
    // Configure the startupProbe parameters
    //
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { deployment+: { startupProbe+: startupProbe } },
    // Default: `60`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { deployment+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Configure node tolerations.
    withTolerations(tolerations): { deployment+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Configure node tolerations.
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { deployment+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Configure pod topologySpreadConstraints.
    withTopologySpreadConstraints(topologySpreadConstraints): { deployment+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Configure pod topologySpreadConstraints.
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { deployment+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
  },
  // Global setting, passed down to all pods
  global: {
    // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
    podMetadata: {
      // Extra pod level annotations
      withAnnotations(annotations): { global+: { podMetadata+: { annotations: annotations } } },
      // Extra pod level annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { global+: { podMetadata+: { annotations+: annotations } } },
      // Extra pod level labels
      withLabels(labels): { global+: { podMetadata+: { labels: labels } } },
      // Extra pod level labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { global+: { podMetadata+: { labels+: labels } } },
    },
    // Overrides the Docker registry globally for all images
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
    // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
    withPodMetadata(podMetadata): { global+: { podMetadata: podMetadata } },
    // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
    //
    // **Note:** This function merges passed data with existing values
    withPodMetadataMixin(podMetadata): { global+: { podMetadata+: podMetadata } },
  },
  image: {
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // ORY KRATOS image registry
    //
    // Default: `"docker.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // ORY KRATOS image
    //
    // Default: `"oryd/kratos"`
    withRepository(repository): { image+: { repository: repository } },
    // ORY KRATOS VERSION Alternative format: image: oryd/kratos:v0.6.3-alpha.1
    //
    // Default: `"v26.2.0"`
    withTag(tag): { image+: { tag: tag } },
  },
  // Ingress definition
  ingress: {
    admin: {
      // Helpers to construct a single item of `hosts`.
      hosts: {
        // Transforms each element using the function f.
        mapPaths(f): { paths: std.map(f, super.paths) },
        // Helpers to construct a single item of `paths`.
        paths: {
          // Default: `"/"`
          withPath(path): { path: path },
          // Default: `"ImplementationSpecific"`
          withPathType(pathType): { pathType: pathType },
        },
        // Default: `"kratos.admin.local.com"`
        withHost(host): { host: host },
        withPaths(paths): { paths: if std.isArray(v=paths) then paths else [paths] },
        // **Note:** This function appends passed data to existing values
        withPathsMixin(paths): { paths+: if std.isArray(v=paths) then paths else [paths] },
      },
      // Transforms each element using the function f.
      mapHosts(f): { ingress+: { admin+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { ingress+: { admin+: { tls: std.map(f, super.tls) } } },
      withAnnotations(annotations): { ingress+: { admin+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ingress+: { admin+: { annotations+: annotations } } },
      // Default: `""`
      withClassName(className): { ingress+: { admin+: { className: className } } },
      // Default: `false`
      withEnabled(enabled): { ingress+: { admin+: { enabled: enabled } } },
      withHosts(hosts): { ingress+: { admin+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { ingress+: { admin+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      withTls(tls): { ingress+: { admin+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { ingress+: { admin+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    public: {
      // Helpers to construct a single item of `hosts`.
      hosts: {
        // Transforms each element using the function f.
        mapPaths(f): { paths: std.map(f, super.paths) },
        // Helpers to construct a single item of `paths`.
        paths: {
          // Default: `"/"`
          withPath(path): { path: path },
          // Default: `"ImplementationSpecific"`
          withPathType(pathType): { pathType: pathType },
        },
        // Default: `"kratos.public.local.com"`
        withHost(host): { host: host },
        withPaths(paths): { paths: if std.isArray(v=paths) then paths else [paths] },
        // **Note:** This function appends passed data to existing values
        withPathsMixin(paths): { paths+: if std.isArray(v=paths) then paths else [paths] },
      },
      // Transforms each element using the function f.
      mapHosts(f): { ingress+: { public+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { ingress+: { public+: { tls: std.map(f, super.tls) } } },
      withAnnotations(annotations): { ingress+: { public+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ingress+: { public+: { annotations+: annotations } } },
      // Default: `""`
      withClassName(className): { ingress+: { public+: { className: className } } },
      // Default: `false`
      withEnabled(enabled): { ingress+: { public+: { enabled: enabled } } },
      withHosts(hosts): { ingress+: { public+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { ingress+: { public+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      withTls(tls): { ingress+: { public+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { ingress+: { public+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    withAdmin(admin): { ingress+: { admin: admin } },
    // **Note:** This function merges passed data with existing values
    withAdminMixin(admin): { ingress+: { admin+: admin } },
    withPublic(public): { ingress+: { public: public } },
    // **Note:** This function merges passed data with existing values
    withPublicMixin(public): { ingress+: { public+: public } },
  },
  // Values for initialization job
  job: {
    // If you do want to specify annotations, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'annotations:'.
    annotations: {
      // Default: `"pre-install, pre-upgrade"`
      withHelmShHook(helmShHook): { job+: { annotations+: { 'helm.sh/hook': helmShHook } } },
      // Default: `"before-hook-creation,hook-succeeded"`
      withHelmShHookDeletePolicy(helmShHookDeletePolicy): { job+: { annotations+: { 'helm.sh/hook-delete-policy': helmShHookDeletePolicy } } },
      // Default: `"1"`
      withHelmShHookWeight(helmShHookWeight): { job+: { annotations+: { 'helm.sh/hook-weight': helmShHookWeight } } },
    },
    // Transforms each element using the function f.
    mapExtraEnv(f): { job+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapTolerations(f): { job+: { tolerations: std.map(f, super.tolerations) } },
    // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
    podMetadata: {
      // Extra pod level annotations
      withAnnotations(annotations): { job+: { podMetadata+: { annotations: annotations } } },
      // Extra pod level annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { job+: { podMetadata+: { annotations+: annotations } } },
      // Extra pod level labels
      withLabels(labels): { job+: { podMetadata+: { labels: labels } } },
      // Extra pod level labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { job+: { podMetadata+: { labels+: labels } } },
    },
    // Specify the serviceAccountName value. In some situations it is needed to provide specific permissions to Kratos deployments Like for example installing Kratos on a cluster with a PosSecurityPolicy and Istio. Uncomment if it is needed to provide a ServiceAccount for the Kratos deployment.
    serviceAccount: {
      // Annotations to add to the service account
      annotations: {
        // Default: `"pre-install, pre-upgrade"`
        withHelmShHook(helmShHook): { job+: { serviceAccount+: { annotations+: { 'helm.sh/hook': helmShHook } } } },
        // Default: `"before-hook-creation"`
        withHelmShHookDeletePolicy(helmShHookDeletePolicy): { job+: { serviceAccount+: { annotations+: { 'helm.sh/hook-delete-policy': helmShHookDeletePolicy } } } },
        // Default: `"0"`
        withHelmShHookWeight(helmShHookWeight): { job+: { serviceAccount+: { annotations+: { 'helm.sh/hook-weight': helmShHookWeight } } } },
      },
      // Annotations to add to the service account
      withAnnotations(annotations): { job+: { serviceAccount+: { annotations: annotations } } },
      // Annotations to add to the service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { job+: { serviceAccount+: { annotations+: annotations } } },
      // Specifies whether a service account should be created
      //
      // Default: `true`
      withCreate(create): { job+: { serviceAccount+: { create: create } } },
      // The name of the service account to use. If not set and create is true, a name is generated using the fullname template
      //
      // Default: `""`
      withName(name): { job+: { serviceAccount+: { name: name } } },
    },
    spec: {
      // Set job back off limit
      //
      // Default: `10`
      withBackoffLimit(backoffLimit): { job+: { spec+: { backoffLimit: backoffLimit } } },
    },
    // If you do want to specify annotations, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'annotations:'.
    withAnnotations(annotations): { job+: { annotations: annotations } },
    // If you do want to specify annotations, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'annotations:'.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { job+: { annotations+: annotations } },
    // Set automounting of the SA token
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { job+: { automountServiceAccountToken: automountServiceAccountToken } },
    // If you want to add extra sidecar containers.
    //
    // Default: `""`
    withExtraContainers(extraContainers): { job+: { extraContainers: extraContainers } },
    // Array of extra envs to be passed to the job. This takes precedence over deployment variables. Kubernetes format is expected. Value is processed with Helm `tpl` - name: FOO value: BAR
    withExtraEnv(extraEnv): { job+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Array of extra envs to be passed to the job. This takes precedence over deployment variables. Kubernetes format is expected. Value is processed with Helm `tpl` - name: FOO value: BAR
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { job+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // If you want to add extra init containers.
    //
    // Default: `""`
    withExtraInitContainers(extraInitContainers): { job+: { extraInitContainers: extraInitContainers } },
    // If you want to add lifecycle hooks.
    //
    // Default: `""`
    withLifecycle(lifecycle): { job+: { lifecycle: lifecycle } },
    // Node labels for pod assignment.
    withNodeSelector(nodeSelector): { job+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { job+: { nodeSelector+: nodeSelector } },
    // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
    withPodMetadata(podMetadata): { job+: { podMetadata: podMetadata } },
    // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
    //
    // **Note:** This function merges passed data with existing values
    withPodMetadataMixin(podMetadata): { job+: { podMetadata+: podMetadata } },
    // resource requests and limits for the job
    withResources(resources): { job+: { resources: resources } },
    // resource requests and limits for the job
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { job+: { resources+: resources } },
    // Specify the serviceAccountName value. In some situations it is needed to provide specific permissions to Kratos deployments Like for example installing Kratos on a cluster with a PosSecurityPolicy and Istio. Uncomment if it is needed to provide a ServiceAccount for the Kratos deployment.
    withServiceAccount(serviceAccount): { job+: { serviceAccount: serviceAccount } },
    // Specify the serviceAccountName value. In some situations it is needed to provide specific permissions to Kratos deployments Like for example installing Kratos on a cluster with a PosSecurityPolicy and Istio. Uncomment if it is needed to provide a ServiceAccount for the Kratos deployment.
    //
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { job+: { serviceAccount+: serviceAccount } },
    // Set sharing process namespace
    //
    // Default: `false`
    withShareProcessNamespace(shareProcessNamespace): { job+: { shareProcessNamespace: shareProcessNamespace } },
    withSpec(spec): { job+: { spec: spec } },
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { job+: { spec+: spec } },
    // Configure node tolerations.
    withTolerations(tolerations): { job+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Configure node tolerations.
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { job+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  // Application specific config
  kratos: {
    // Enables database migration
    automigration: {
      // Transforms each element using the function f.
      mapCustomArgs(f): { kratos+: { automigration+: { customArgs: std.map(f, super.customArgs) } } },
      // Transforms each element using the function f.
      mapCustomCommand(f): { kratos+: { automigration+: { customCommand: std.map(f, super.customCommand) } } },
      // Ability to override arguments of the entrypoint. Can be used in-depended of customCommand eg: - sleep 5; - kratos
      withCustomArgs(customArgs): { kratos+: { automigration+: { customArgs: if std.isArray(v=customArgs) then customArgs else [customArgs] } } },
      // Ability to override arguments of the entrypoint. Can be used in-depended of customCommand eg: - sleep 5; - kratos
      //
      // **Note:** This function appends passed data to existing values
      withCustomArgsMixin(customArgs): { kratos+: { automigration+: { customArgs+: if std.isArray(v=customArgs) then customArgs else [customArgs] } } },
      // Ability to override the entrypoint of the automigration container (e.g. to source dynamic secrets or export environment dynamic variables)
      withCustomCommand(customCommand): { kratos+: { automigration+: { customCommand: if std.isArray(v=customCommand) then customCommand else [customCommand] } } },
      // Ability to override the entrypoint of the automigration container (e.g. to source dynamic secrets or export environment dynamic variables)
      //
      // **Note:** This function appends passed data to existing values
      withCustomCommandMixin(customCommand): { kratos+: { automigration+: { customCommand+: if std.isArray(v=customCommand) then customCommand else [customCommand] } } },
      // Default: `false`
      withEnabled(enabled): { kratos+: { automigration+: { enabled: enabled } } },
      // resource requests and limits for the automigration initcontainer
      withResources(resources): { kratos+: { automigration+: { resources: resources } } },
      // resource requests and limits for the automigration initcontainer
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { kratos+: { automigration+: { resources+: resources } } },
      // Configure the way to execute database migration. Possible values: job, initContainer When set to job, the migration will be executed as a job on release or upgrade. When set to initContainer, the migration will be executed when Kratos pod is created Defaults to job
      //
      // Default: `"job"`
      withType(type): { kratos+: { automigration+: { type: type } } },
    },
    config: {
      courier: {
        withSmtp(smtp): { kratos+: { config+: { courier+: { smtp: smtp } } } },
        // **Note:** This function merges passed data with existing values
        withSmtpMixin(smtp): { kratos+: { config+: { courier+: { smtp+: smtp } } } },
      },
      serve: {
        admin: {
          // Default: `4434`
          withPort(port): { kratos+: { config+: { serve+: { admin+: { port: port } } } } },
        },
        public: {
          // Default: `4433`
          withPort(port): { kratos+: { config+: { serve+: { public+: { port: port } } } } },
        },
        withAdmin(admin): { kratos+: { config+: { serve+: { admin: admin } } } },
        // **Note:** This function merges passed data with existing values
        withAdminMixin(admin): { kratos+: { config+: { serve+: { admin+: admin } } } },
        withPublic(public): { kratos+: { config+: { serve+: { public: public } } } },
        // **Note:** This function merges passed data with existing values
        withPublicMixin(public): { kratos+: { config+: { serve+: { public+: public } } } },
      },
      withCourier(courier): { kratos+: { config+: { courier: courier } } },
      // **Note:** This function merges passed data with existing values
      withCourierMixin(courier): { kratos+: { config+: { courier+: courier } } },
      withSecrets(secrets): { kratos+: { config+: { secrets: secrets } } },
      // **Note:** This function merges passed data with existing values
      withSecretsMixin(secrets): { kratos+: { config+: { secrets+: secrets } } },
      withServe(serve): { kratos+: { config+: { serve: serve } } },
      // **Note:** This function merges passed data with existing values
      withServeMixin(serve): { kratos+: { config+: { serve+: serve } } },
    },
    customMigrations: {
      jobs: {
        // Example of custom migration job
        exampleJob: {
          // Transforms each element using the function f.
          mapCustomArgs(f): { kratos+: { customMigrations+: { jobs+: { 'example-job'+: { customArgs: std.map(f, super.customArgs) } } } } },
          // Transforms each element using the function f.
          mapExtraEnv(f): { kratos+: { customMigrations+: { jobs+: { 'example-job'+: { extraEnv: std.map(f, super.extraEnv) } } } } },
          withCustomArgs(customArgs): { kratos+: { customMigrations+: { jobs+: { 'example-job'+: { customArgs: if std.isArray(v=customArgs) then customArgs else [customArgs] } } } } },
          // **Note:** This function appends passed data to existing values
          withCustomArgsMixin(customArgs): { kratos+: { customMigrations+: { jobs+: { 'example-job'+: { customArgs+: if std.isArray(v=customArgs) then customArgs else [customArgs] } } } } },
          // Default: `false`
          withEnabled(enabled): { kratos+: { customMigrations+: { jobs+: { 'example-job'+: { enabled: enabled } } } } },
          withExtraEnv(extraEnv): { kratos+: { customMigrations+: { jobs+: { 'example-job'+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } } } },
          // **Note:** This function appends passed data to existing values
          withExtraEnvMixin(extraEnv): { kratos+: { customMigrations+: { jobs+: { 'example-job'+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } } } } },
          withNodeSelector(nodeSelector): { kratos+: { customMigrations+: { jobs+: { 'example-job'+: { nodeSelector: nodeSelector } } } } },
          // **Note:** This function merges passed data with existing values
          withNodeSelectorMixin(nodeSelector): { kratos+: { customMigrations+: { jobs+: { 'example-job'+: { nodeSelector+: nodeSelector } } } } },
          withResources(resources): { kratos+: { customMigrations+: { jobs+: { 'example-job'+: { resources: resources } } } } },
          // **Note:** This function merges passed data with existing values
          withResourcesMixin(resources): { kratos+: { customMigrations+: { jobs+: { 'example-job'+: { resources+: resources } } } } },
        },
        // Example of custom migration job
        withExampleJob(exampleJob): { kratos+: { customMigrations+: { jobs+: { 'example-job': exampleJob } } } },
        // Example of custom migration job
        //
        // **Note:** This function merges passed data with existing values
        withExampleJobMixin(exampleJob): { kratos+: { customMigrations+: { jobs+: { 'example-job'+: exampleJob } } } },
      },
      withJobs(jobs): { kratos+: { customMigrations+: { jobs: jobs } } },
      // **Note:** This function merges passed data with existing values
      withJobsMixin(jobs): { kratos+: { customMigrations+: { jobs+: jobs } } },
    },
    // Transforms each element using the function f.
    mapCommand(f): { kratos+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapCustomArgs(f): { kratos+: { customArgs: std.map(f, super.customArgs) } },
    // Enables database migration
    withAutomigration(automigration): { kratos+: { automigration: automigration } },
    // Enables database migration
    //
    // **Note:** This function merges passed data with existing values
    withAutomigrationMixin(automigration): { kratos+: { automigration+: automigration } },
    // Ability to override the entrypoint of the kratos container (e.g. to wrap the process for file-based log shipping, or source dynamic secrets)
    withCommand(command): { kratos+: { command: if std.isArray(v=command) then command else [command] } },
    // Ability to override the entrypoint of the kratos container (e.g. to wrap the process for file-based log shipping, or source dynamic secrets)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { kratos+: { command+: if std.isArray(v=command) then command else [command] } },
    withConfig(config): { kratos+: { config: config } },
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { kratos+: { config+: config } },
    // Ability to override arguments of the entrypoint. Can be used independently of command. When set, replaces the default serve args (deployment.extraArgs is then ignored).
    withCustomArgs(customArgs): { kratos+: { customArgs: if std.isArray(v=customArgs) then customArgs else [customArgs] } },
    // Ability to override arguments of the entrypoint. Can be used independently of command. When set, replaces the default serve args (deployment.extraArgs is then ignored).
    //
    // **Note:** This function appends passed data to existing values
    withCustomArgsMixin(customArgs): { kratos+: { customArgs+: if std.isArray(v=customArgs) then customArgs else [customArgs] } },
    withCustomMigrations(customMigrations): { kratos+: { customMigrations: customMigrations } },
    // **Note:** This function merges passed data with existing values
    withCustomMigrationsMixin(customMigrations): { kratos+: { customMigrations+: customMigrations } },
    // Default: `false`
    withDevelopment(development): { kratos+: { development: development } },
    // You can customize the emails Kratos is sending (also uncomment config.courier.template_override_path below)
    withEmailTemplates(emailTemplates): { kratos+: { emailTemplates: emailTemplates } },
    // You can customize the emails Kratos is sending (also uncomment config.courier.template_override_path below)
    //
    // **Note:** This function merges passed data with existing values
    withEmailTemplatesMixin(emailTemplates): { kratos+: { emailTemplates+: emailTemplates } },
    // You can add multiple identity schemas here. You can pass JSON schema using `--set-file` Helm CLI argument.
    withIdentitySchemas(identitySchemas): { kratos+: { identitySchemas: identitySchemas } },
    // You can add multiple identity schemas here. You can pass JSON schema using `--set-file` Helm CLI argument.
    //
    // **Note:** This function merges passed data with existing values
    withIdentitySchemasMixin(identitySchemas): { kratos+: { identitySchemas+: identitySchemas } },
  },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // PodDistributionBudget configuration
  pdb: {
    spec: {
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { pdb+: { spec+: { maxUnavailable: maxUnavailable } } },
      // Default: `""`
      withMinAvailable(minAvailable): { pdb+: { spec+: { minAvailable: minAvailable } } },
    },
    // Default: `false`
    withEnabled(enabled): { pdb+: { enabled: enabled } },
    withSpec(spec): { pdb+: { spec: spec } },
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { pdb+: { spec+: spec } },
  },
  // Secret configuration
  secret: {
    // Annotations to be added to secret. Annotations are added only when secret is being created. Existing secret will not be modified.
    secretAnnotations: {
      // Default: `"pre-install, pre-upgrade"`
      withHelmShHook(helmShHook): { secret+: { secretAnnotations+: { 'helm.sh/hook': helmShHook } } },
      // Default: `"before-hook-creation"`
      withHelmShHookDeletePolicy(helmShHookDeletePolicy): { secret+: { secretAnnotations+: { 'helm.sh/hook-delete-policy': helmShHookDeletePolicy } } },
      // Default: `"0"`
      withHelmShHookWeight(helmShHookWeight): { secret+: { secretAnnotations+: { 'helm.sh/hook-weight': helmShHookWeight } } },
      // Default: `"keep"`
      withHelmShResourcePolicy(helmShResourcePolicy): { secret+: { secretAnnotations+: { 'helm.sh/resource-policy': helmShResourcePolicy } } },
    },
    // enableDefaultAnnotations set to `true` will add default annotations to the secret. As such the Secret will be managed by helm hooks.
    //
    // Default: `true`
    withEnableDefaultAnnotations(enableDefaultAnnotations): { secret+: { enableDefaultAnnotations: enableDefaultAnnotations } },
    // switch to false to prevent creating the secret
    //
    // Default: `true`
    withEnabled(enabled): { secret+: { enabled: enabled } },
    // extraAnnotations to be added to secret.
    withExtraAnnotations(extraAnnotations): { secret+: { extraAnnotations: extraAnnotations } },
    // extraAnnotations to be added to secret.
    //
    // **Note:** This function merges passed data with existing values
    withExtraAnnotationsMixin(extraAnnotations): { secret+: { extraAnnotations+: extraAnnotations } },
    // switch to false to prevent checksum annotations being maintained and propogated to the pods
    //
    // Default: `true`
    withHashSumEnabled(hashSumEnabled): { secret+: { hashSumEnabled: hashSumEnabled } },
    // Provide custom name of existing secret, or custom name of secret to be created
    //
    // Default: `""`
    withNameOverride(nameOverride): { secret+: { nameOverride: nameOverride } },
    // Annotations to be added to secret. Annotations are added only when secret is being created. Existing secret will not be modified.
    withSecretAnnotations(secretAnnotations): { secret+: { secretAnnotations: secretAnnotations } },
    // Annotations to be added to secret. Annotations are added only when secret is being created. Existing secret will not be modified.
    //
    // **Note:** This function merges passed data with existing values
    withSecretAnnotationsMixin(secretAnnotations): { secret+: { secretAnnotations+: secretAnnotations } },
  },
  // Container level security context
  securityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      withDrop(drop): { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    seLinuxOptions: {
      // Default: `"s0:c123,c456"`
      withLevel(level): { securityContext+: { seLinuxOptions+: { level: level } } },
    },
    seccompProfile: {
      // Default: `"RuntimeDefault"`
      withType(type): { securityContext+: { seccompProfile+: { type: type } } },
    },
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { securityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { securityContext+: { capabilities+: capabilities } },
    // Default: `false`
    withPrivileged(privileged): { securityContext+: { privileged: privileged } },
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // Default: `65534`
    withRunAsGroup(runAsGroup): { securityContext+: { runAsGroup: runAsGroup } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
    // Default: `65534`
    withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
    withSeLinuxOptions(seLinuxOptions): { securityContext+: { seLinuxOptions: seLinuxOptions } },
    // **Note:** This function merges passed data with existing values
    withSeLinuxOptionsMixin(seLinuxOptions): { securityContext+: { seLinuxOptions+: seLinuxOptions } },
    withSeccompProfile(seccompProfile): { securityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { securityContext+: { seccompProfile+: seccompProfile } },
  },
  // Service definitions
  service: {
    admin: {
      // If you do want to specify annotations, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'annotations:'.
      withAnnotations(annotations): { service+: { admin+: { annotations: annotations } } },
      // If you do want to specify annotations, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'annotations:'.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { service+: { admin+: { annotations+: annotations } } },
      // Default: `true`
      withEnabled(enabled): { service+: { admin+: { enabled: enabled } } },
      // https://kubernetes.io/docs/reference/networking/virtual-ips/#traffic-policies
      //
      // Default: `""`
      withExternalTrafficPolicy(externalTrafficPolicy): { service+: { admin+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // https://kubernetes.io/docs/reference/networking/virtual-ips/#traffic-policies
      //
      // Default: `""`
      withInternalTrafficPolicy(internalTrafficPolicy): { service+: { admin+: { internalTrafficPolicy: internalTrafficPolicy } } },
      // Provide custom labels. Use the same syntax as for annotations.
      withLabels(labels): { service+: { admin+: { labels: labels } } },
      // Provide custom labels. Use the same syntax as for annotations.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { service+: { admin+: { labels+: labels } } },
      // Load balancer IP
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { service+: { admin+: { loadBalancerIP: loadBalancerIP } } },
      // Path to the metrics endpoint
      //
      // Default: `"/admin/metrics/prometheus"`
      withMetricsPath(metricsPath): { service+: { admin+: { metricsPath: metricsPath } } },
      // The service port name. Useful to set a custom service port name if it must follow a scheme (e.g. Istio)
      //
      // Default: `"http"`
      withName(name): { service+: { admin+: { name: name } } },
      // Default: `""`
      withNodePort(nodePort): { service+: { admin+: { nodePort: nodePort } } },
      // Default: `80`
      withPort(port): { service+: { admin+: { port: port } } },
      // The pod port the Service forwards to, as a port name or number. Set it to a port declared by a container in deployment.extraContainers to put a sidecar (e.g. an authenticating proxy) in front of this API. The admin ServiceMonitor then scrapes metricsPath through that sidecar too.
      //
      // Default: `"http-admin"`
      withTargetPort(targetPort): { service+: { admin+: { targetPort: targetPort } } },
      // Default: `"ClusterIP"`
      withType(type): { service+: { admin+: { type: type } } },
    },
    courier: {
      // Provide custom annotations.
      withAnnotations(annotations): { service+: { courier+: { annotations: annotations } } },
      // Provide custom annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { service+: { courier+: { annotations+: annotations } } },
      // Container Port
      //
      // Default: `4434`
      withContainerPort(containerPort): { service+: { courier+: { containerPort: containerPort } } },
      // Default: `true`
      withEnabled(enabled): { service+: { courier+: { enabled: enabled } } },
      // Provide custom labels. Use the same syntax as for annotations.
      withLabels(labels): { service+: { courier+: { labels: labels } } },
      // Provide custom labels. Use the same syntax as for annotations.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { service+: { courier+: { labels+: labels } } },
      // Path to the metrics endpoint
      //
      // Default: `"/metrics/prometheus"`
      withMetricsPath(metricsPath): { service+: { courier+: { metricsPath: metricsPath } } },
      // The service port name. Useful to set a custom service port name if it must follow a scheme (e.g. Istio)
      //
      // Default: `"http-metrics"`
      withName(name): { service+: { courier+: { name: name } } },
      // Service Port
      //
      // Default: `80`
      withPort(port): { service+: { courier+: { port: port } } },
      // Default: `"ClusterIP"`
      withType(type): { service+: { courier+: { type: type } } },
    },
    public: {
      // If you do want to specify annotations, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'annotations:'.
      withAnnotations(annotations): { service+: { public+: { annotations: annotations } } },
      // If you do want to specify annotations, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'annotations:'.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { service+: { public+: { annotations+: annotations } } },
      // Default: `true`
      withEnabled(enabled): { service+: { public+: { enabled: enabled } } },
      // https://kubernetes.io/docs/reference/networking/virtual-ips/#traffic-policies
      //
      // Default: `""`
      withExternalTrafficPolicy(externalTrafficPolicy): { service+: { public+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // https://kubernetes.io/docs/reference/networking/virtual-ips/#traffic-policies
      //
      // Default: `""`
      withInternalTrafficPolicy(internalTrafficPolicy): { service+: { public+: { internalTrafficPolicy: internalTrafficPolicy } } },
      // Provide custom labels. Use the same syntax as for annotations.
      withLabels(labels): { service+: { public+: { labels: labels } } },
      // Provide custom labels. Use the same syntax as for annotations.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { service+: { public+: { labels+: labels } } },
      // Load balancer IP
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { service+: { public+: { loadBalancerIP: loadBalancerIP } } },
      // The service port name. Useful to set a custom service port name if it must follow a scheme (e.g. Istio)
      //
      // Default: `"http"`
      withName(name): { service+: { public+: { name: name } } },
      // Default: `""`
      withNodePort(nodePort): { service+: { public+: { nodePort: nodePort } } },
      // Default: `80`
      withPort(port): { service+: { public+: { port: port } } },
      // The pod port the Service forwards to, as a port name or number. Set it to a port declared by a container in deployment.extraContainers to put a sidecar (e.g. an authenticating proxy) in front of this API.
      //
      // Default: `"http-public"`
      withTargetPort(targetPort): { service+: { public+: { targetPort: targetPort } } },
      // Default: `"ClusterIP"`
      withType(type): { service+: { public+: { type: type } } },
    },
    withAdmin(admin): { service+: { admin: admin } },
    // **Note:** This function merges passed data with existing values
    withAdminMixin(admin): { service+: { admin+: admin } },
    withCourier(courier): { service+: { courier: courier } },
    // **Note:** This function merges passed data with existing values
    withCourierMixin(courier): { service+: { courier+: courier } },
    withPublic(public): { service+: { public: public } },
    // **Note:** This function merges passed data with existing values
    withPublicMixin(public): { service+: { public+: public } },
  },
  // Parameters for the Prometheus ServiceMonitor objects. Reference: https://docs.openshift.com/container-platform/4.6/rest_api/monitoring_apis/servicemonitor-monitoring-coreos-com-v1.html
  serviceMonitor: {
    // Transforms each element using the function f.
    mapMetricRelabelings(f): { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } },
    // Transforms each element using the function f.
    mapRelabelings(f): { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } },
    // Transforms each element using the function f.
    mapTargetLabels(f): { serviceMonitor+: { targetLabels: std.map(f, super.targetLabels) } },
    // switch to true to enable creating the ServiceMonitor
    //
    // Default: `false`
    withEnabled(enabled): { serviceMonitor+: { enabled: enabled } },
    // Provide additional labels to the ServiceMonitor ressource metadata
    withLabels(labels): { serviceMonitor+: { labels: labels } },
    // Provide additional labels to the ServiceMonitor ressource metadata
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { serviceMonitor+: { labels+: labels } },
    // Metric relabeling is applied to samples as the last step before ingestion. Reference: https://prometheus.io/docs/prometheus/latest/configuration/configuration/#metric_relabel_configs
    withMetricRelabelings(metricRelabelings): { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    // Metric relabeling is applied to samples as the last step before ingestion. Reference: https://prometheus.io/docs/prometheus/latest/configuration/configuration/#metric_relabel_configs
    //
    // **Note:** This function appends passed data to existing values
    withMetricRelabelingsMixin(metricRelabelings): { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    // Relabeling is a powerful tool to dynamically rewrite the label set of a target before it gets scraped. Reference: https://prometheus.io/docs/prometheus/latest/configuration/configuration/#relabel_config
    withRelabelings(relabelings): { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    // Relabeling is a powerful tool to dynamically rewrite the label set of a target before it gets scraped. Reference: https://prometheus.io/docs/prometheus/latest/configuration/configuration/#relabel_config
    //
    // **Note:** This function appends passed data to existing values
    withRelabelingsMixin(relabelings): { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    // HTTP scheme to use for scraping.
    //
    // Default: `"http"`
    withScheme(scheme): { serviceMonitor+: { scheme: scheme } },
    // Interval at which metrics should be scraped
    //
    // Default: `"60s"`
    withScrapeInterval(scrapeInterval): { serviceMonitor+: { scrapeInterval: scrapeInterval } },
    // Timeout after which the scrape is ended
    //
    // Default: `"30s"`
    withScrapeTimeout(scrapeTimeout): { serviceMonitor+: { scrapeTimeout: scrapeTimeout } },
    // Additional metric labels
    withTargetLabels(targetLabels): { serviceMonitor+: { targetLabels: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } },
    // Additional metric labels
    //
    // **Note:** This function appends passed data to existing values
    withTargetLabelsMixin(targetLabels): { serviceMonitor+: { targetLabels+: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } },
    // TLS configuration to use when scraping the endpoint
    withTlsConfig(tlsConfig): { serviceMonitor+: { tlsConfig: tlsConfig } },
    // TLS configuration to use when scraping the endpoint
    //
    // **Note:** This function merges passed data with existing values
    withTlsConfigMixin(tlsConfig): { serviceMonitor+: { tlsConfig+: tlsConfig } },
  },
  // Configuration options for the k8s statefulSet
  statefulSet: {
    log: {
      // Default: `"json"`
      withFormat(format): { statefulSet+: { log+: { format: format } } },
      // Default: `"trace"`
      withLevel(level): { statefulSet+: { log+: { level: level } } },
    },
    // Transforms each element using the function f.
    mapCustomArgs(f): { statefulSet+: { customArgs: std.map(f, super.customArgs) } },
    // Transforms each element using the function f.
    mapCustomCommand(f): { statefulSet+: { customCommand: std.map(f, super.customCommand) } },
    // Transforms each element using the function f.
    mapExtraArgs(f): { statefulSet+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { statefulSet+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { statefulSet+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { statefulSet+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapTolerations(f): { statefulSet+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { statefulSet+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    podMetadata: {
      // Extra pod level annotations
      withAnnotations(annotations): { statefulSet+: { podMetadata+: { annotations: annotations } } },
      // Extra pod level annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { statefulSet+: { podMetadata+: { annotations+: annotations } } },
      // Extra pod level labels
      withLabels(labels): { statefulSet+: { podMetadata+: { labels: labels } } },
      // Extra pod level labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { statefulSet+: { podMetadata+: { labels+: labels } } },
    },
    // Pod level security context
    podSecurityContext: {
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { statefulSet+: { podSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `65534`
      withFsGroup(fsGroup): { statefulSet+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Default: `"OnRootMismatch"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { statefulSet+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Default: `65534`
      withRunAsGroup(runAsGroup): { statefulSet+: { podSecurityContext+: { runAsGroup: runAsGroup } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { statefulSet+: { podSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `65534`
      withRunAsUser(runAsUser): { statefulSet+: { podSecurityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { statefulSet+: { podSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { statefulSet+: { podSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    // Configure node affinity
    withAffinity(affinity): { statefulSet+: { affinity: affinity } },
    // Configure node affinity
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { statefulSet+: { affinity+: affinity } },
    withAnnotations(annotations): { statefulSet+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { statefulSet+: { annotations+: annotations } },
    // Ability to override arguments of the courier entrypoint. Can be used independently of customCommand. When set, replaces the default courier watch args (statefulSet.extraArgs is then ignored).
    withCustomArgs(customArgs): { statefulSet+: { customArgs: if std.isArray(v=customArgs) then customArgs else [customArgs] } },
    // Ability to override arguments of the courier entrypoint. Can be used independently of customCommand. When set, replaces the default courier watch args (statefulSet.extraArgs is then ignored).
    //
    // **Note:** This function appends passed data to existing values
    withCustomArgsMixin(customArgs): { statefulSet+: { customArgs+: if std.isArray(v=customArgs) then customArgs else [customArgs] } },
    // Ability to override the entrypoint of the courier container (e.g. to wrap the process for file-based log shipping)
    withCustomCommand(customCommand): { statefulSet+: { customCommand: if std.isArray(v=customCommand) then customCommand else [customCommand] } },
    // Ability to override the entrypoint of the courier container (e.g. to wrap the process for file-based log shipping)
    //
    // **Note:** This function appends passed data to existing values
    withCustomCommandMixin(customCommand): { statefulSet+: { customCommand+: if std.isArray(v=customCommand) then customCommand else [customCommand] } },
    // Configure pod dnsConfig.
    withDnsConfig(dnsConfig): { statefulSet+: { dnsConfig: dnsConfig } },
    // Configure pod dnsConfig.
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { statefulSet+: { dnsConfig+: dnsConfig } },
    // Array of extra arguments to be passed down to the StatefulSet. Kubernetes args format is expected
    withExtraArgs(extraArgs): { statefulSet+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Array of extra arguments to be passed down to the StatefulSet. Kubernetes args format is expected
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { statefulSet+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // If you want to add extra sidecar containers.
    //
    // Default: `""`
    withExtraContainers(extraContainers): { statefulSet+: { extraContainers: extraContainers } },
    // Array of extra envs to be passed to the StatefulSet. This takes precedence over deployment variables. Kubernetes format is expected. Value is processed with Helm `tpl` - name: FOO value: BAR
    withExtraEnv(extraEnv): { statefulSet+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Array of extra envs to be passed to the StatefulSet. This takes precedence over deployment variables. Kubernetes format is expected. Value is processed with Helm `tpl` - name: FOO value: BAR
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { statefulSet+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // If you want to add extra init containers. These are processed before the migration init container.
    //
    // Default: `""`
    withExtraInitContainers(extraInitContainers): { statefulSet+: { extraInitContainers: extraInitContainers } },
    withExtraVolumeMounts(extraVolumeMounts): { statefulSet+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { statefulSet+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // If you want to mount external volume For example, mount a secret containing Certificate root CA to verify database TLS connection.
    withExtraVolumes(extraVolumes): { statefulSet+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // If you want to mount external volume For example, mount a secret containing Certificate root CA to verify database TLS connection.
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { statefulSet+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // The secret specified here will be used to load environment variables with envFrom. This allows arbitrary environment variables to be provided to the application which is useful for sensitive values which should not be in a configMap. This secret is not created by the helm chart and must already exist in the namespace. https://kubernetes.io/docs/tasks/inject-data-application/distribute-credentials-secure/#configure-all-key-value-pairs-in-a-secret-as-container-environment-variables environmentSecretsName:
    withLabels(labels): { statefulSet+: { labels: labels } },
    // The secret specified here will be used to load environment variables with envFrom. This allows arbitrary environment variables to be provided to the application which is useful for sensitive values which should not be in a configMap. This secret is not created by the helm chart and must already exist in the namespace. https://kubernetes.io/docs/tasks/inject-data-application/distribute-credentials-secure/#configure-all-key-value-pairs-in-a-secret-as-container-environment-variables environmentSecretsName:
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { statefulSet+: { labels+: labels } },
    withLog(log): { statefulSet+: { log: log } },
    // **Note:** This function merges passed data with existing values
    withLogMixin(log): { statefulSet+: { log+: log } },
    // Node labels for pod assignment.
    withNodeSelector(nodeSelector): { statefulSet+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { statefulSet+: { nodeSelector+: nodeSelector } },
    withPodMetadata(podMetadata): { statefulSet+: { podMetadata: podMetadata } },
    // **Note:** This function merges passed data with existing values
    withPodMetadataMixin(podMetadata): { statefulSet+: { podMetadata+: podMetadata } },
    // Pod level security context
    withPodSecurityContext(podSecurityContext): { statefulSet+: { podSecurityContext: podSecurityContext } },
    // Pod level security context
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { statefulSet+: { podSecurityContext+: podSecurityContext } },
    // Pod priority https://kubernetes.io/docs/concepts/configuration/pod-priority-preemption/
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { statefulSet+: { priorityClassName: priorityClassName } },
    withResources(resources): { statefulSet+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { statefulSet+: { resources+: resources } },
    // Number of revisions kept in history
    //
    // Default: `5`
    withRevisionHistoryLimit(revisionHistoryLimit): { statefulSet+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Default: `60`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { statefulSet+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Configure node tolerations.
    withTolerations(tolerations): { statefulSet+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Configure node tolerations.
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { statefulSet+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Configure pod topologySpreadConstraints.
    withTopologySpreadConstraints(topologySpreadConstraints): { statefulSet+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Configure pod topologySpreadConstraints.
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { statefulSet+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
  },
  // Deployment update strategy
  strategy: {
    rollingUpdate: {
      // Default: `"25%"`
      withMaxSurge(maxSurge): { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } },
      // Default: `"25%"`
      withMaxUnavailable(maxUnavailable): { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } },
    },
    withRollingUpdate(rollingUpdate): { strategy+: { rollingUpdate: rollingUpdate } },
    // **Note:** This function merges passed data with existing values
    withRollingUpdateMixin(rollingUpdate): { strategy+: { rollingUpdate+: rollingUpdate } },
    // Default: `"RollingUpdate"`
    withType(type): { strategy+: { type: type } },
  },
  test: {
    // use a busybox image from another repository
    busybox: {
      // Default: `"docker.io"`
      withRegistry(registry): { test+: { busybox+: { registry: registry } } },
      // Default: `"busybox"`
      withRepository(repository): { test+: { busybox+: { repository: repository } } },
      // Default: `"stable"`
      withTag(tag): { test+: { busybox+: { tag: tag } } },
    },
    // use a busybox image from another repository
    withBusybox(busybox): { test+: { busybox: busybox } },
    // use a busybox image from another repository
    //
    // **Note:** This function merges passed data with existing values
    withBusyboxMixin(busybox): { test+: { busybox+: busybox } },
  },
  // Configuration of the watcher sidecar
  watcher: {
    // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
    podMetadata: {
      // Extra pod level annotations
      withAnnotations(annotations): { watcher+: { podMetadata+: { annotations: annotations } } },
      // Extra pod level annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { watcher+: { podMetadata+: { annotations+: annotations } } },
      // Extra pod level labels
      withLabels(labels): { watcher+: { podMetadata+: { labels: labels } } },
      // Extra pod level labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { watcher+: { podMetadata+: { labels+: labels } } },
    },
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { watcher+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Default: `false`
    withEnabled(enabled): { watcher+: { enabled: enabled } },
    // Default: `"oryd/k8s-toolbox:v0.0.11"`
    withImage(image): { watcher+: { image: image } },
    // Path to mounted file, which wil be monitored for changes. eg: /etc/secrets/my-secret/foo
    //
    // Default: `""`
    withMountFile(mountFile): { watcher+: { mountFile: mountFile } },
    // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
    withPodMetadata(podMetadata): { watcher+: { podMetadata: podMetadata } },
    // Specify pod metadata, this metadata is added directly to the pod, and not higher objects
    //
    // **Note:** This function merges passed data with existing values
    withPodMetadataMixin(podMetadata): { watcher+: { podMetadata+: podMetadata } },
    withResources(resources): { watcher+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { watcher+: { resources+: resources } },
    // Number of revisions kept in history
    //
    // Default: `5`
    withRevisionHistoryLimit(revisionHistoryLimit): { watcher+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Label key used for managing applications
    //
    // Default: `"ory.sh/watcher"`
    withWatchLabelKey(watchLabelKey): { watcher+: { watchLabelKey: watchLabelKey } },
  },
  // Horizontal pod autoscaling configuration
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // Horizontal pod autoscaling configuration
  //
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  // SQL cleanup cron job configuration
  withCleanup(cleanup): { cleanup: cleanup },
  // SQL cleanup cron job configuration
  //
  // **Note:** This function merges passed data with existing values
  withCleanupMixin(cleanup): { cleanup+: cleanup },
  withConfigmap(configmap): { configmap: configmap },
  // **Note:** This function merges passed data with existing values
  withConfigmapMixin(configmap): { configmap+: configmap },
  // Configuration of the courier
  withCourier(courier): { courier: courier },
  // Configuration of the courier
  //
  // **Note:** This function merges passed data with existing values
  withCourierMixin(courier): { courier+: courier },
  // CronJob configuration
  withCronjob(cronjob): { cronjob: cronjob },
  // CronJob configuration
  //
  // **Note:** This function merges passed data with existing values
  withCronjobMixin(cronjob): { cronjob+: cronjob },
  // Configuration options for the k8s deployment
  withDeployment(deployment): { deployment: deployment },
  // Configuration options for the k8s deployment
  //
  // **Note:** This function merges passed data with existing values
  withDeploymentMixin(deployment): { deployment+: deployment },
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // Global setting, passed down to all pods
  withGlobal(global): { global: global },
  // Global setting, passed down to all pods
  //
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Ingress definition
  withIngress(ingress): { ingress: ingress },
  // Ingress definition
  //
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  // Values for initialization job
  withJob(job): { job: job },
  // Values for initialization job
  //
  // **Note:** This function merges passed data with existing values
  withJobMixin(job): { job+: job },
  // Application specific config
  withKratos(kratos): { kratos: kratos },
  // Application specific config
  //
  // **Note:** This function merges passed data with existing values
  withKratosMixin(kratos): { kratos+: kratos },
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Values of the `ory` subchart.
  withOry(ory): { ory: ory },
  // Values of the `ory` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withOryMixin(ory): { ory+: ory },
  // PodDistributionBudget configuration
  withPdb(pdb): { pdb: pdb },
  // PodDistributionBudget configuration
  //
  // **Note:** This function merges passed data with existing values
  withPdbMixin(pdb): { pdb+: pdb },
  // Number of replicas in deployment
  //
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  // Secret configuration
  withSecret(secret): { secret: secret },
  // Secret configuration
  //
  // **Note:** This function merges passed data with existing values
  withSecretMixin(secret): { secret+: secret },
  // Container level security context
  withSecurityContext(securityContext): { securityContext: securityContext },
  // Container level security context
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  // Service definitions
  withService(service): { service: service },
  // Service definitions
  //
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  // Parameters for the Prometheus ServiceMonitor objects. Reference: https://docs.openshift.com/container-platform/4.6/rest_api/monitoring_apis/servicemonitor-monitoring-coreos-com-v1.html
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // Parameters for the Prometheus ServiceMonitor objects. Reference: https://docs.openshift.com/container-platform/4.6/rest_api/monitoring_apis/servicemonitor-monitoring-coreos-com-v1.html
  //
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  // Configuration options for the k8s statefulSet
  withStatefulSet(statefulSet): { statefulSet: statefulSet },
  // Configuration options for the k8s statefulSet
  //
  // **Note:** This function merges passed data with existing values
  withStatefulSetMixin(statefulSet): { statefulSet+: statefulSet },
  // Deployment update strategy
  withStrategy(strategy): { strategy: strategy },
  // Deployment update strategy
  //
  // **Note:** This function merges passed data with existing values
  withStrategyMixin(strategy): { strategy+: strategy },
  withTest(test): { test: test },
  // **Note:** This function merges passed data with existing values
  withTestMixin(test): { test+: test },
  // Configuration of the watcher sidecar
  withWatcher(watcher): { watcher: watcher },
  // Configuration of the watcher sidecar
  //
  // **Note:** This function merges passed data with existing values
  withWatcherMixin(watcher): { watcher+: watcher },
}
