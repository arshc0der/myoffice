#include "commandsearch.h"

#include <QAction>
#include <QCompleter>
#include <QStringListModel>
#include <QTimer>
#include <QAbstractItemView>

#include "core/iconprovider.h"
#include "core/thememanager.h"

CommandSearch::CommandSearch(QWidget *host, QWidget *parent) : QLineEdit(parent), m_host(host)
{
    setPlaceholderText(tr("Tell me what you want to do…"));
    setClearButtonEnabled(true);
    setFixedSize(270, 28);
    setAccessibleName(tr("Search commands"));
    addAction(QIcon(Icons::pixmap(QStringLiteral("command"), ThemeManager::instance().palette().textSecondary, 16, devicePixelRatioF())), QLineEdit::LeadingPosition);

    m_completer = new QCompleter(this);
    m_completer->setModel(new QStringListModel(m_completer));
    m_completer->setCaseSensitivity(Qt::CaseInsensitive);
    m_completer->setFilterMode(Qt::MatchContains);
    m_completer->setCompletionMode(QCompleter::PopupCompletion);
    m_completer->setMaxVisibleItems(10);
    setCompleter(m_completer);
    connect(m_completer, qOverload<const QString &>(&QCompleter::activated), this, &CommandSearch::run);
    connect(this, &QLineEdit::returnPressed, this, [this] { if (m_completer->popup()->isVisible() || !m_completer->currentCompletion().isEmpty()) run(m_completer->currentCompletion()); });
    connect(&ThemeManager::instance(), &ThemeManager::themeChanged, this, [this] {
        // refresh the search icon colour after a theme change
        const auto acts = QLineEdit::actions();
        for (QAction *a : acts) if (!a->icon().isNull()) a->setIcon(QIcon(Icons::pixmap(QStringLiteral("command"), ThemeManager::instance().palette().textSecondary, 16, devicePixelRatioF())));
    });
}

void CommandSearch::rebuild()
{
    m_actions.clear();
    QStringList names;
    const auto acts = m_host->actions();
    for (QAction *a : acts) {
        QString t = a->text();
        t.replace(QLatin1Char('\n'), QLatin1Char(' ')).remove(QLatin1Char('&'));
        t = t.simplified();
        if (t.isEmpty() || !a->isEnabled() || m_actions.contains(t)) continue;
        m_actions.insert(t, a);
        names << t;
    }
    names.sort(Qt::CaseInsensitive);
    static_cast<QStringListModel *>(m_completer->model())->setStringList(names);
}

void CommandSearch::run(const QString &text)
{
    QAction *a = m_actions.value(text);
    clear();
    clearFocus();
    if (a && a->isEnabled()) QTimer::singleShot(0, a, [a] { a->trigger(); }); // run after the popup has closed
}

void CommandSearch::focusInEvent(QFocusEvent *e)
{
    rebuild();
    QLineEdit::focusInEvent(e);
}

void CommandSearch::activate()
{
    setFocus();
    selectAll();
}
