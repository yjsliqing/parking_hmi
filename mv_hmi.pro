#-------------------------------------------------
#
# Project created by QtCreator 2022-08-24T00:38:51
#
#-------------------------------------------------

QT       += core gui

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

TARGET = mv_hmi
TEMPLATE = app

CONFIG += c++14
QMAKE_CXXFLAGS+= "-Wall -Wextra -Wnon-virtual-dtor -Werror=return-type -Werror=reorder -g -O2"

# The following define makes your compiler emit warnings if you use
# any feature of Qt which has been marked as deprecated (the exact warnings
# depend on your compiler). Please consult the documentation of the
# deprecated API in order to know how to port your code away from it.
DEFINES += QT_DEPRECATED_WARNINGS

# You can also make your code fail to compile if you use deprecated APIs.
# In order to do so, uncomment the following line.
# You can also select to disable deprecated APIs only up to a certain version of Qt.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0


SOURCES += \
    Data/DataControlObject.cpp \
    Main/main.cpp \
    MainWidget/MainWidget.cpp \
    TouchInfo/TouchInfo.cpp \
    CommTransfer/transfer/TransferManager.cpp \
    System/MvSystem.cpp \
    Log/Log.cpp \
    Common/MessageQueue.cpp \
    Common/QueueFuncs.cpp \
    Common/Sem.cpp \
    Common/Thread.cpp \
    Common/ManualCalButton.cpp \ 
    TouchInfo/UinputTouch.cpp \
    Common/Function.cpp \
    Common/MvWidget.cpp \
    Common/ButtonSound.cpp \
    MainWidget/AVMCommon.cpp \
    StateContext/state_context.cpp \
    MainWidget/dragbutton.cpp \
    MainWidget/CameraError.cpp \
    MainWidget/SettingWidget.cpp \
    MainWidget/RadarWarnningWidget.cpp \
    MainWidget/offlinecalwidget.cpp \
    MainWidget/ApaDialogWidget.cpp \
    MainWidget/QRoundProgressBar.cpp \
    MainWidget/Developer.cpp \
    MainWidget/ApaControlWidget.cpp \
    MainWidget/ViewPartWidget.cpp \
    MainWidget/Camera2DWidget.cpp \
    MainWidget/Camera3DWidget.cpp \
    MainWidget/geometry.cpp \
    SyncStatus/syncsts.cpp \
    MainWidget/radardistance.cpp \
    MainWidget/Apatutoial.cpp \
    MainWidget/slidebutton.cpp \
    MainWidget/Parkingtutorialwidget.cpp \
    MainWidget/Abortredlightwidget.cpp \
    MainWidget/AvmMainViewWidget.cpp

HEADERS += \
    Common/WidgetCommon.h \
    Data/DataControlObject.h \
    MainWidget/MainWidget.h \
    TouchInfo/TouchInfo.h \
    CommTransfer/transfer/TransferManager.h \
    System/MvSystem.h \
    Log/Log.h \
    Log/trace_log.h \
    Log/trace_public.h \
    Common/CircleMessage.hpp \
    Common/Guard.hpp \
    Common/MessageQueue.hpp \
    Common/Mutex.hpp \
    Common/QueueCommon.h \
    Common/QueueFuncs.hpp \
    Common/Sem.hpp \
    Common/Thread.hpp \
    Common/ManualCalButton.h \
    TouchInfo/UinputTouch.h \
    Common/Function.h \
    Common/MvWidget.h \
    Common/ButtonSound.h \
    Common/CustomerButton.h \
    MainWidget/AVMCommon.h \
    StateContext/myutils.h \
    StateContext/state_context.h \
    MainWidget/dragbutton.h \
    MainWidget/CameraError.h \
    MainWidget/SettingWidget.h \
    MainWidget/RadarWarnningWidget.h \
    MainWidget/offlinecalwidget.h \
    MainWidget/QRoundProgressBar.h \
    MainWidget/Developer.h \
    MainWidget/ApaControlWidget.h \
    MainWidget/ApaDialogWidget.h \
    MainWidget/ViewPartWidget.h \
    MainWidget/Camera2DWidget.h \
    MainWidget/Camera3DWidget.h \
    MainWidget/geometry.h \
    SyncStatus/syncsts.h \
    MainWidget/radardistance.h \
    MainWidget/Apatutoial.h \
    MainWidget/slidebutton.h \
    MainWidget/Parkingtutorialwidget.h \
    MainWidget/Abortredlightwidget.h \
    MainWidget/AvmMainViewWidget.h

FORMS    += \
    topviewwidget.ui \
    camera_error.ui \
    apadialogwidget.ui \
    offlinecalwidget.ui \
    apacontrolwidget.ui \
    viewpartwidget.ui \
    setting.ui \
    developer.ui \
    radardistance.ui \
    apatutoial.ui \
    parkingtutorialwidget.ui \
    abortredlightwidget.ui \
    avmmainviewwidget.ui


RESOURCES += \
    pngs.qrc \
    qss.qrc
    
contains(QT_ARCH, arm64){
    message("arm64") #在这里处理arm64所需
}else{
message("x86")
DEFINES += UBUNTU_PC
}

#if(!contains(DEFINES,UBUNTU_PC)){
#SOURCES += \
#    TouchInfo/TouchInfo.cpp \
#    System/MvSystem.cpp \
#    Common/Function.cpp \
#    TouchInfo/UinputTouch.cpp
#
#HEADERS += \
#    TouchInfo/Touch \
#    TouchInfo/UinputTouch.h \
#   Common/Function.h \
#    System/MvSystem.h
#}
if(contains(DEFINES,UBUNTU_PC_bak)){
INCLUDEPATH += Common/ \
            += Data/  \
            += MainWidget/ \
            += TouchInfo/ \
            += CommTransfer/common/ \
            += ../../common_base/install/include/ \
            += ../common/ \
            += ../depends/api/BaseApi/ \
            += System/ \
            += StateContext/
}else{
INCLUDEPATH += Common/ \
            += Data/  \
            += MainWidget/ \
            += TouchInfo/ \
            += SyncStatus/ \
            += CommTransfer/common/ \
            += ../../thirdparty/appfw_ipc/include/ \
            += ../../thirdparty/appfw_ipc/iceoryx/include/iceoryx \
            += ../../common_base/install/include/ \
            += ../../thirdparty/yaml-cpp-0.8.0/yaml-cpp-install-zu2/include/ \
            += ../../thirdparty/mlog/include/ \
            += ../../thirdparty/mlog/thirdparty/spdlog/include \
            += ../../thirdparty/mlog/thirdparty/yaml-cpp/include \
            += ../common/ \
            += ../mv_pilot/include/proto/ \
            += ../depends/api/BaseApi/ \
            += CommTransfer/transfer/ \
            += CommTransfer/thirdparty/log4cplus/include/ \
            += Log/ \
            += System/ \
            += StateContext/ \
            += ../../common_base/ \
	        += thirdparty/GSL/include/
}

if(contains(DEFINES,UBUNTU_PC)){
    LIBS += -L$$PWD/CommTransfer/thirdparty/linux/lib/
    DEPENDPATH  += $$PWD/CommTransfer/thirdparty/linux/lib
    SOURCES += ../../thirdparty/mlog/src/mlog_impl.cpp
    LIBS += -L$$PWD/../../thirdparty/yaml-cpp-0.8.0/yaml-cpp-install-x86/lib -lyaml-cpp -lpthread
    DEPENDPATH  += $$PWD/../../thirdparty/yaml-cpp-0.8.0/yaml-cpp-install-x86/lib
    LIBS += -L$$PWD/../../common_base/install/lib_x86/ -lcommon_base
    DEPENDPATH  += $$PWD/../../common_base/install/lib_x86/
}else{


    LIBS += -L$$PWD/../../thirdparty/appfw_ipc/lib/  -lappfw_ipc
    DEPENDPATH  += $$PWD/../../thirdparty/appfw_ipc/lib/

    LIBS += -L$$PWD/../../thirdparty/appfw_ipc/iceoryx/lib/  -liceoryx_posh -liceoryx_hoofs -liceoryx_platform \
            -liceoryx_posh_gateway -liceoryx_posh_roudi -liceoryx_posh_config -liceoryx_binding_c
    DEPENDPATH  += $$PWD/../../thirdparty/appfw_ipc/iceoryx/lib/

    LIBS += -L$$PWD/../../thirdparty/yaml-cpp-0.8.0/yaml-cpp-install-zu2/lib -lyaml-cpp
    DEPENDPATH  += $$PWD/../../thirdparty/yaml-cpp-0.8.0/yaml-cpp-install-zu2/lib

    LIBS += -L$$PWD/../../common_base/install/lib_zu2/ -lcommon_base
    DEPENDPATH  += $$PWD/../../common_base/install/lib_zu2/

    LIBS += -L$$PWD/../../thirdparty/mlog/lib/ -llogger
    DEPENDPATH  += $$PWD/../../thirdparty/mlog/lib
}

TRANSLATIONS = language/english.ts \
               language/russian.ts \
               language/arabic.ts \
               language/portuguese.ts \
               language/spanish.ts \
               language/persian.ts \
               language/polish.ts \
               language/turkish.ts \
               language/italian.ts \
               language/thai.ts \
               language/indonesian.ts \
               language/german.ts \
               language/french.ts \
               language/dutch.ts \
               language/swedish.ts \
               language/hebrew.ts \
               language/brazil.ts \
               language/euspanish.ts  \
               language/uzbek.ts \
               language/kazakh.ts \
               language/ukenglish.ts \
               language/chinese.ts








