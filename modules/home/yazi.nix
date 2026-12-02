{
  programs.yazi = {
    enable = true;

    settings.opener.edit = [
      {
        run = "hx %s";
        block = true;
        for = "unix";
      }
    ];
  };
}
