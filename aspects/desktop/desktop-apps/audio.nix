{
  nixos = {pkgs, ...}: {
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;

      extraLadspaPackages = [pkgs.rnnoise-plugin];
      extraConfig.pipewire."99-input-denoising" = {
        "context.modules" = [
          {
            name = "libpipewire-module-filter-chain";
            args = {
              "node.description" = "Noise Cancelling Source";
              "media.name" = "Noise Cancelling Source";
              "filter.graph".nodes = [
                {
                  type = "ladspa";
                  name = "rnnoise";
                  plugin = "librnnoise_ladspa";
                  label = "noise_suppressor_mono";
                  control = {
                    "VAD Threshold (%)" = 85.0;
                    "VAD Grace Period (ms)" = 200;
                    "Retroactive VAD Grace (ms)" = 0;
                    "Dry Mix" = 0;
                  };
                }
              ];
              "capture.props" = {
                "node.name" = "capture.rnnoise_source";
                "node.passive" = true;
                "audio.rate" = 48000;
                "audio.channels" = 1;
                "audio.position" = ["MONO"];
              };
              "playback.props" = {
                "node.name" = "rnnoise_source";
                "media.class" = "Audio/Source";
                "audio.rate" = 48000;
                "audio.channels" = 1;
                "audio.position" = ["MONO"];
              };
            };
          }
        ];
      };
    };
  };

  homeManager = {
    services.pipewire = {
      enable = true;
      wireplumber.enable = true;
    };
  };

  persist.home.directories = [".local/state/wireplumber"];
}
