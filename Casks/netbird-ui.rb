# Kept up to date by .github/workflows/bump-netbird.yml.
cask "netbird-ui" do
  version "0.75.0-rc.6"

  if Hardware::CPU.intel?
    url "https://github.com/netbirdio/netbird/releases/download/v#{version}/netbird-ui_#{version}_darwin_amd64_signed.zip"
    sha256 "750167607ba4528184c5c6345bacf77a2bd5ac17b95b12cdcfa2bdf49a01f9d8"
    app "netbird_ui_darwin", target: "Netbird UI.app"
  else
    url "https://github.com/netbirdio/netbird/releases/download/v#{version}/netbird-ui_#{version}_darwin_arm64_signed.zip"
    sha256 "6b1f1461d06e61d370c6a6cd4b76c2acb4f85e46ef8c4a375343e2dc91d81985"
    app "netbird_ui_darwin", target: "Netbird UI.app"
  end

  depends_on formula: "netbird"

  postflight do
    set_permissions "/Applications/Netbird UI.app/installer.sh", "0755"
    set_permissions "/Applications/Netbird UI.app/uninstaller.sh", "0755"
  end

  postflight do
    system_command "#{appdir}/Netbird UI.app/installer.sh",
                   args: [version.to_s],
                   sudo: true
  end

  uninstall_preflight do
    system_command "#{appdir}/Netbird UI.app/uninstaller.sh",
                   sudo: false
  end

  name "Netbird UI"
  desc "Netbird UI Client"
  homepage "https://www.netbird.io/"
end
