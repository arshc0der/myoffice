#include "menustyle.h"

#include <QGuiApplication>
#include <QMenu>

#include "core/iconprovider.h"
#include "core/thememanager.h"

namespace MenuStyle {

QString sheet()
{
    const Palette &p = ThemeManager::instance().palette();
    return QStringLiteral(
               "QMenu{background:%1;border:1px solid %2;border-radius:10px;padding:6px;}"
               "QMenu::item{padding:7px 32px 7px 10px;border-radius:6px;margin:1px 2px;color:%3;}"
               "QMenu::item:selected{background:%4;}"
               "QMenu::item:disabled{color:%5;}"
               "QMenu::icon{padding-left:6px;}"
               "QMenu::separator{height:1px;background:%2;margin:6px 10px;}"
               "QMenu::indicator{width:16px;height:16px;padding-left:6px;}"
               "QMenu::right-arrow{width:10px;height:10px;margin-right:8px;}")
        .arg(p.surface.name(), p.border.name(), p.text.name(), p.surfaceHover.name(), p.textSecondary.name());
}

void apply(QMenu *menu)
{
    if (!menu || menu->property("myofficeStyled").toBool()) return;
    menu->setProperty("myofficeStyled", true);
    menu->setWindowFlags(menu->windowFlags() | Qt::FramelessWindowHint | Qt::NoDropShadowWindowHint);
    menu->setAttribute(Qt::WA_TranslucentBackground); // lets the rounded corners show through
    menu->setStyleSheet(sheet());
    QObject::connect(&ThemeManager::instance(), &ThemeManager::themeChanged, menu, [menu] { menu->setStyleSheet(sheet()); });
}

QIcon icon(const QString &name)
{
    return QIcon(Icons::pixmap(name, ThemeManager::instance().palette().text, 18, qGuiApp->devicePixelRatio()));
}

}
