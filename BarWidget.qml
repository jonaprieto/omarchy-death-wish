import QtQuick
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "jonaprieto.death-wish"
  implicitWidth: icon.implicitWidth
  implicitHeight: icon.implicitHeight

  Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  WidgetButton {
    id: icon
    anchors.fill: parent
    bar: root.bar
    text: "󰚌"
    tooltipText: strings.t("tooltip")
    onPressed: function(button) {
      if (button === Qt.LeftButton)
        root.bar.run("omarchy games vibes launch death-wish")
      else if (button === Qt.RightButton)
        root.bar.run("omarchy games vibes launch")
    }
  }
}
