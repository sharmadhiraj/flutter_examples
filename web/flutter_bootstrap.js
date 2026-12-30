{{flutter_js}}
{{flutter_build_config}}

_flutter.loader.load({
  config: { hostElement: document.querySelector("#app") },
  serviceWorkerSettings: { serviceWorkerVersion: {{flutter_service_worker_version}} },
});
