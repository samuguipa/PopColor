TARGET := iphone:clang:latest:15.0
ARCHS = arm64 arm64e
THEOS_PACKAGE_SCHEME = rootless
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = PopColor
PopColor_FILES = Tweak.x
PopColor_CFLAGS = -fobjc-arc
PopColor_FRAMEWORKS = UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
