{aspect-utils, ...}: {
  includes = with aspect-utils.self; [niri mango sway];
  provides.to-users.includes = [aspect-utils.self.desktop-apps];
}
