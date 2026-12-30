# frozen_string_literal: true

cask "keepalive" do
  version "0.11.0"
  sha256 "be3b316e1d4d78cdb89d0aa20b995c287a56dc24ccb9f014adea3a42ad62d399"

  # Keepalive's source is private. Public builds are releases of the Hesperia Labs tap.
  url "https://github.com/hesperialabs/homebrew-tap/releases/download/keepalive-v#{version}/Keepalive-#{version}.zip"
  name "Keepalive"
  desc "Menu bar utility to keep your Mac awake on a timer or schedule"
  homepage "https://github.com/hesperialabs/homebrew-tap#keepalive"

  livecheck do
    url "https://github.com/hesperialabs/homebrew-tap.git"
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

    Si instalaste Keepalive desde KaiCorpLabs, elige «Buscar actualizaciones…»
    en la taza para ver cómo pasar al tap de Hesperia Labs.
  EOS
end
