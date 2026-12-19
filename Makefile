TARGET := iphone:clang:latest:15.0
INSTALL_TARGET_PROCESSES = SpringBoard Preferences Camera

ifeq ($(THEOS_PACKAGE_SCHEME),rootless)
	ARCHS = arm64 arm64e
else
	ARCHS = arm64 arm64e
endif

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = VCamSystem

VCamSystem_FILES = Sources/VCamConfig.mm Sources/VCamEngine.mm Sources/Tweak.xm
VCamSystem_CFLAGS = -fobjc-arc -Wno-deprecated-declarations
VCamSystem_CCFLAGS = -std=c++17 -fobjc-arc -Wno-deprecated-declarations
VCamSystem_FRAMEWORKS = Foundation UIKit AVFoundation CoreMedia CoreVideo CoreImage CoreGraphics QuartzCore ImageIO
VCamSystem_LIBRARIES = z

SUBPROJECTS += vcamsettings

include $(THEOS_MAKE_PATH)/tweak.mk
include $(THEOS_MAKE_PATH)/aggregate.mk
