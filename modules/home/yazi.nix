{
  programs.yazi = {
    enable = true;
    shellWrapperName = "y";
    settings.opener.edit = [
      {
        run = "hx %s";
        block = true;
        for = "unix";
      }
    ];
  };
}
