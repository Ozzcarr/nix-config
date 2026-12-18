{ pkgs, ... }:
let
  osuMime = pkgs.writeTextDir "share/mime/packages/osu.xml" ''
    <?xml version="1.0" encoding="UTF-8"?>
    <mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
      <mime-type type="application/x-osu-beatmap-archive">
        <comment>osu! beatmap archive</comment>
        <icon name="osu"/>
        <sub-class-of type="application/zip"/>
        <glob pattern="*.osz"/>
      </mime-type>
      <mime-type type="application/x-osu-skin-archive">
        <comment>osu! skin archive</comment>
        <icon name="osu"/>
        <sub-class-of type="application/zip"/>
        <glob pattern="*.osk"/>
      </mime-type>
      <mime-type type="application/x-osu-beatmap">
        <comment>osu! beatmap</comment>
        <icon name="osu"/>
        <sub-class-of type="text/plain"/>
        <glob pattern="*.osu"/>
      </mime-type>
      <mime-type type="application/x-osu-storyboard">
        <comment>osu! storyboard</comment>
        <icon name="osu"/>
        <sub-class-of type="text/plain"/>
        <glob pattern="*.osb"/>
      </mime-type>
      <mime-type type="application/x-osu-replay">
        <comment>osu! replay</comment>
        <icon name="osu"/>
        <glob pattern="*.osr"/>
      </mime-type>
    </mime-info>
  '';
in
{
  environment.systemPackages = [
    pkgs.osu-lazer-bin
    osuMime
  ];
}
