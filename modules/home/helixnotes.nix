{ config, ... }:

let
  vaultPath = "${config.home.homeDirectory}/Documents/notes";

  settings = {
    vaults = [
      {
        path = vaultPath;
        name = "notes";
        sync_provider = "webdav";
        webdav_url = "https://webdav.apps.husovich.com/notes/";
        webdav_username = "calebh";
        sync_on_change = true;
        sync_interval_minutes = 5;
      }
    ];
    active_vault = vaultPath;
    theme = "tokyo-night";
    accent_color = "#7aa2f7";
    autostart = true;
    new_notes_in_source_mode = true;
  };
in
{
  # HelixNotes atomically replaces this file when saving; Home Manager restores these settings on
  # activation. Keep credentials out because generated text is stored in the world-readable Nix store.
  xdg.configFile."helixnotes/config.json" = {
    text = builtins.toJSON settings;
    # Adopt the existing config and restore the declarative version on activation.
    force = true;
  };
}
