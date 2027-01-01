# SPDX-License-Identifier: GPL-2.0
vendor := $(src)

# Inline build: soc-repo's dt-bindings from the KCONFIG_EXT_PREFIX tree,
# and symbols so the overlays can be merged.
ifneq ($(KCONFIG_EXT_PREFIX),)
export DTC_INCLUDE += $(abspath $(srctree)/$(KCONFIG_EXT_PREFIX)include)
export DTC_FLAGS += -@
endif

ifneq "$(wildcard $(vendor)/qcom)" ""
	subdir-y += qcom
endif
#OPLUS_DTS_OVERLAY start
subdir-y += oplus
#OPLUS_DTS_OVERLAY end
