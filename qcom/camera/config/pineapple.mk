dtbo-$(CONFIG_ARCH_PINEAPPLE)	:= pineapple-camera.dtbo pineapple-camera-v2.dtbo
ifneq ($(CONFIG_OPLUS_DEVICE_DTBS), y)
dtbo-$(CONFIG_ARCH_PINEAPPLE)	+= \
									pineapple-camera-sensor-cdp.dtbo \
									pineapple-camera-sensor-hdk.dtbo \
									pineapple-camera-sensor-qrd.dtbo
endif
dtbo-$(CONFIG_WAFFLE_DTB) += oplus/waffle-camera-overlay.dtbo \
                             oplus/waffle-camera-overlay-evb.dtbo
dtbo-$(CONFIG_CAIHONG_DTB) += oplus/caihong-camera-overlay.dtbo
dtbo-$(CONFIG_CORVETTE_DTB) += oplus/corvette-camera-overlay.dtbo
dtbo-$(CONFIG_GIULIA_DTB) += oplus/giulia-camera-overlay.dtbo
dtbo-$(CONFIG_GIULIAC_DTB) += oplus/giuliaC-camera-overlay.dtbo
