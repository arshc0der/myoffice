# Testing

MyOffice has **no automated tests yet**. Adding them is the most valuable thing a new contributor can do. This page shows how to start.

## What to test first

Start with code that has no UI and is easy to check:

| Area | Where | Good first tests |
|---|---|---|
| Formula engine | `myexcel/formula/formula.*` | arithmetic, each function, ranges, errors, reference shifting |
| CSV reader and writer | `myexcel/importexport/csvio.*` | quotes, commas, newlines, empty cells |
| Reference helpers | `Formula::parseRef`, `refName`, `colName` | round trips such as `B12` ↔ row 11, column 1 |

Later: DOCX, XLSX and PPTX round trips (write, read back, compare) and malformed-file handling (truncated ZIP, huge XML, wrong signature).

## Layout

Create a `tests/` folder with one small project per area, using [Qt Test](https://doc.qt.io/qt-6/qttest-index.html):

```
tests/
├── tests.pro                 TEMPLATE = subdirs
└── tst_formula/
    ├── tst_formula.pro
    └── tst_formula.cpp
```

`tests/tests.pro`

```qmake
TEMPLATE = subdirs
SUBDIRS += tst_formula
```

`tests/tst_formula/tst_formula.pro`

```qmake
QT += testlib
QT -= gui
CONFIG += qt console warn_on depend_includepath testcase c++17
CONFIG -= app_bundle

INCLUDEPATH += $$PWD/../..
SOURCES += tst_formula.cpp \
           $$PWD/../../myexcel/formula/formula.cpp
```

`tests/tst_formula/tst_formula.cpp`

```cpp
#include <QtTest>
#include <map>

#include "myexcel/formula/formula.h"

// A tiny in-memory sheet for the evaluator. Rows and columns are 0-based: A1 is (0, 0).
class MapProvider : public CellProvider
{
public:
    std::map<std::pair<int, int>, CellValue> cells;

    CellValue cellValue(int row, int col) override
    {
        auto it = cells.find({row, col});
        return it == cells.end() ? CellValue() : it->second;
    }
    void rangeValues(int r1, int c1, int r2, int c2, std::vector<CellValue> &out) override
    {
        for (int r = r1; r <= r2; ++r)
            for (int c = c1; c <= c2; ++c) {
                const CellValue v = cellValue(r, c);
                if (v.type != CellValue::Empty) out.push_back(v);
            }
    }
};

class FormulaTest : public QObject
{
    Q_OBJECT
private slots:
    void arithmetic()
    {
        MapProvider p;
        double n = 0;
        QVERIFY(Formula::evaluate(QStringLiteral("1+2*3"), p).toNumber(&n));
        QCOMPARE(n, 7.0);
    }

    void sumOverRange()
    {
        MapProvider p;
        p.cells[{0, 0}] = CellValue::number(1);
        p.cells[{1, 0}] = CellValue::number(2);
        p.cells[{2, 0}] = CellValue::number(3);
        double n = 0;
        QVERIFY(Formula::evaluate(QStringLiteral("SUM(A1:A3)"), p).toNumber(&n));
        QCOMPARE(n, 6.0);
    }

    void divisionByZeroIsAnError()
    {
        MapProvider p;
        QVERIFY(Formula::evaluate(QStringLiteral("1/0"), p).isError());
    }

    void referenceRoundTrip()
    {
        int row = -1, col = -1;
        QVERIFY(Formula::parseRef(QStringLiteral("B12"), &row, &col));
        QCOMPARE(row, 11);
        QCOMPARE(col, 1);
        QCOMPARE(Formula::refName(row, col), QStringLiteral("B12"));
    }
};

QTEST_APPLESS_MAIN(FormulaTest)
#include "tst_formula.moc"
```

## Run the tests

```bash
cd tests
qmake tests.pro && make -j"$(nproc)"
make check            # or run ./tst_formula/tst_formula directly
```

On Windows (MSVC) use `nmake` and run `tst_formula\release\tst_formula.exe`.

## Writing good tests

- One behaviour per test function, with a name that says what should happen.
- Test the **public behaviour**, not private details.
- Add a test for every bug you fix, so it stays fixed.
- Tests must not need a display, the network or files outside a temporary folder (`QTemporaryDir`).
- For file formats, write a file, read it back and compare the values.

## Continuous integration

When `tests/` exists, add a step to [`.github/workflows/ci.yml`](../.github/workflows/ci.yml) that builds and runs it. A pull request that adds the first tests *and* that step is a very welcome contribution.

> The example above follows the current API in `formula.h`. If the API changes, adjust it.
