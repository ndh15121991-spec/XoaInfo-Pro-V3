ARCHS = arm64
TARGET = iphone:clang:latest:15.0
THEOS_PACKAGE_SCHEME = rootless
include $(THEOS)/makefiles/common.mk
APPLICATION_NAME = XoaInfo
XoaInfo_FILES = main.m
XoaInfo_FRAMEWORKS = UIKit
XoaInfo_CFLAGS = -fobjc-arc
XoaInfo_INSTALL_PATH = /Applications
include $(THEOS_MAKE_PATH)/application.mk
