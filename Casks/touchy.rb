cask "touchy" do
  version "0.1.0"
  sha256 "d2119a14b0a00f3504883f9ce1c5f05d2ee2c96213aa4d9736823c1d75674f64"

  url "https://github.com/rubyroobs/touchy/releases/download/v#{version}/touchy-#{version}.zip"
  name "touchy"
  desc "Native ssh-askpass/pinentry replacement for a better security key experience"
  homepage "https://github.com/rubyroobs/touchy"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "touchy.app"
  binary "#{appdir}/touchy.app/Contents/MacOS/touchy-askpass"
  binary "#{appdir}/touchy.app/Contents/MacOS/touchy-pinentry"

  uninstall quit: "sh.ruby.touchy"

  zap trash: [
    "~/.config/touchy",
    "~/Library/Caches/touchy",
    "~/Library/Preferences/sh.ruby.touchy.plist",
  ]

  caveats <<~EOS
    Thanks for installing touchy.

    To complete setup, set SSH_ASKPASS to use touchy and SSH_ASKPASS_REQUIRE
    to prefer to use the touchy modal to enter your security key PIN.

    For zsh (the default macOS shell), add these lines to your ~/.zshrc:
      export SSH_ASKPASS="#{HOMEBREW_PREFIX}/bin/touchy-askpass"
      export SSH_ASKPASS_REQUIRE=prefer

    If you use gpg, set your gpg-agent to use touchy as your pinentry
    program in ~/.gnupg/gpg-agent.conf:
      pinentry-program #{HOMEBREW_PREFIX}/bin/touchy-pinentry

    Then reload it with:
      gpgconf --kill gpg-agent
  EOS
end
