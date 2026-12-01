TARGET = Simbox
TEMPLATE = app
QT += core gui multimedia

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

CONFIG += c++17

OBJECTS_DIR = build
MOC_DIR = build
UI_DIR = build

SOURCES += \
    src/Simbox.cpp \
    src/editform.cpp \
    src/optionsform.cpp \
    src/SimboxMain.cpp

HEADERS += \
    src/editform.h \
    src/optionsform.h \
    src/SimboxMain.h

FORMS += \
    src/forms/optionsform.ui \
    src/forms/editform.ui

RC_FILE = src/Simbox.rc

RESOURCES += \
    src/Simbox.qrc

# Default rules for deployment.
unix:!android {
    custom_install.target = install
    custom_install.commands = chmod +x $$PWD/install.sh && $$PWD/install.sh
    custom_install.depends = first

    QMAKE_EXTRA_TARGETS += custom_install
}
