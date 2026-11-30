# frozen_string_literal: true

cask "keepalive" do
  version "0.1.2"
  sha256 "7a9be0812beaa54e3e69f795325b320d04c1b1db042dab28d32829dbfd83f233"

  # The Keepalive repository is private, so each build is a release of this
  # tap (keepalive-v<version>), published by Scripts/release.sh in that repo.
  url "https://github.com/KaiCorpLabs/homebrew-tap/releases/download/keepalive-v#{version}/Keepalive-#{version}.zip"
  name "Keepalive"
  desc "Evita que Teams te ponga en Ausente y que el equipo se suspenda"
  homepage "https://github.com/KaiCorpLabs/homebrew-tap#keepalive"

  livecheck do
    url "https://github.com/KaiCorpLabs/homebrew-tap.git"
    regex(/^keepalive[-_]v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  depends_on macos: :sonoma # macOS 14

  app "Keepalive.app"

  uninstall quit: "com.ulzuhan.keepalive"

  zap trash: "~/Library/Preferences/com.ulzuhan.keepalive.plist"

  caveats <<~EOS
    Keepalive va firmada ad hoc, sin Developer ID ni notarización. La primera
    vez que abres cada versión, macOS la bloquea: ábrela y luego ve a
    Ajustes del Sistema → Privacidad y seguridad → «Abrir igualmente».

    Para que Teams no te ponga en "Ausente", Keepalive necesita el permiso de
    Accesibilidad (Ajustes del Sistema → Privacidad y seguridad →
    Accesibilidad). Tras cada actualización ese permiso deja de valer aunque
    siga activado: quita Keepalive de la lista con «–» y vuelve a añadirlo.
  EOS
end
