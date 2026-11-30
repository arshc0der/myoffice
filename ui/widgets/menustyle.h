#pragma once
#include <QIcon>
#include <QString>

class QMenu;

// Modern look for every pop-up menu (ribbon drop-downs and context menus): rounded corners,
// theme colours, comfortable spacing. The stylesheet is rebuilt when the theme changes.
namespace MenuStyle {
QString sheet();
void apply(QMenu *menu);              // idempotent
QIcon icon(const QString &name);      // SVG icon tinted with the current text colour
}
