{ ... }:
{
  den.aspects.codex-micro-access.nixos =
    {
      config,
      hostname,
      pkgs,
      username,
      ...
    }:
    if hostname == "lanix" then
      {
        # Codex Micro input synthesis must not depend on a dictation app.
        programs.ydotool.enable = true;
        hardware.uinput.enable = true;
        users.users.${username}.extraGroups = [ config.programs.ydotool.group ];
        environment.systemPackages = [ pkgs.wtype ];

        services.udev.packages = [
          (pkgs.writeTextFile {
            name = "herdr-codex-micro-udev-rules";
            destination = "/lib/udev/rules.d/70-herdr-codex-micro.rules";
            text = ''
              # Work Louder Codex Micro vendor HID channel (USB interface 00).
              SUBSYSTEM=="hidraw", KERNEL=="hidraw*", IMPORT{builtin}="usb_id", ENV{ID_VENDOR_ID}=="303a", ENV{ID_MODEL_ID}=="8360", ENV{ID_USB_INTERFACE_NUM}=="00", TAG+="uaccess", MODE="0660"
              # BlueZ exposes the same vendor HID channel through UHID.
              SUBSYSTEM=="hidraw", KERNEL=="hidraw*", KERNELS=="0005:303A:8360.*", TAG+="uaccess", MODE="0660"
            '';
          })
        ];
      }
    else
      { };
}
