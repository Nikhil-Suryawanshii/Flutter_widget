{{flutter_js}}
{{flutter_build_config}}

_flutter.loader.load({
  serviceWorkerSettings: {
    serviceWorkerVersion: {{flutter_service_worker_version}},
  },
  onEntrypointLoaded: async function(engineInitializer) {
    const appRunner = await engineInitializer.initializeEngine({
      // Use 'skwasm' for best performance, or 'canvaskit' to avoid context-loss bugs
      renderer: "canvaskit",
      // Disable OffscreenCanvas to avoid the _handledContextLostEvent bug
      useColorEmoji: false,
    });
    await appRunner.runApp();
  }
});
