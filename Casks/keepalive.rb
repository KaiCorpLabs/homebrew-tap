# frozen_string_literal: true

cask "keepalive" do
  version "0.9.0"
  sha256 "c57ae18a2b44dfa2f47f10e50476f198413ceeb91d4b38d8eabe19dced4fe510"

  # The Keepalive repository is private, so each build is a release of this
  # tap (keepalive-v<version>), published by Scripts/release.sh in that repo.
  url "https://github.com/KaiCorpLabs/homebrew-tap/releases/download/keepalive-v#{version}/Keepalive-#{version}.zip"
  name "Keepalive"
  desc "Mantiene despierto el Mac con temporizador y actividad local opcional"
  homepage "https://github.com/KaiCorpLabs/homebrew-tap#keepalive"

  livecheck do
    url "https://github.com/KaiCorpLabs/homebrew-tap.git"
    regex(/^keepalive[-_]v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  depends_on macos: :sonoma # macOS 14

  app "Keepalive.app"

  uninstall quit: "com.ulzuhan.keepalive"

  zap trash: [
    "~/Library/Application Support/com.ulzuhan.keepalive",
    "~/Library/Preferences/com.ulzuhan.keepalive.plist",
  ]

  caveats <<~EOS
    Keepalive tiene firma ad hoc y se distribuye sin notarizar. Si macOS
    solicita confirmación, revisa la procedencia antes de autorizar la app
    en Ajustes del Sistema → Privacidad y seguridad.

    El modo básico y Descargas funcionan sin Accesibilidad. Solo hace falta
    concederla para la actividad local. La presencia en Teams depende del
    servicio. Si el permiso cambia tras actualizar, consulta la guía de la taza.
  EOS
end
