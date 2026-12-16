{ ... }:

{
  # Work NetBird network. First connect (run once by hand, setup key kept out of git):
  #   sudo netbird-work up --setup-key-file /var/lib/secrets/netbird-work.key
  services.netbird.clients.work = {
    autoStart = true;
    port = 51820;
  };
}
