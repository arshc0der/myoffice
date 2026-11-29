#pragma once
#include <QHash>
#include <QLineEdit>

class QAction;
class QCompleter;

// "Tell me what you want to do" box: type part of a command name, pick it from the list and it runs.
// It searches every action registered on the host workspace (Workspace::makeAction adds them all).
class CommandSearch : public QLineEdit
{
    Q_OBJECT
public:
    explicit CommandSearch(QWidget *host, QWidget *parent = nullptr);
    void activate(); // focus + select all (Alt+Q)

protected:
    void focusInEvent(QFocusEvent *e) override;

private:
    void rebuild();
    void run(const QString &text);
    QWidget *m_host;
    QCompleter *m_completer;
    QHash<QString, QAction *> m_actions;
};
