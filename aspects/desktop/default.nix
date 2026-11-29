{aspect-utils, ...}: {
  includes = with aspect-utils.self; [wm];
  provides.to-users.includes = [aspect-utils.self.desktop-apps];
}
