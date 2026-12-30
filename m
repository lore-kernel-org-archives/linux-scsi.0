Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627402;
	b=jKw1KdldM8qLxgpU++t1fJ/epBs4Noi9mkwsI51rDfsqiI2o4qIV3+FN4i9spvV1JX5S
	 lCs1gbtCcsuo2QwlkYZWfyl8ukv3tPbM0/FB/H2Kmu0Zizu1CD7NCmSr+Xqdail2dJb7q
	 6Ypv5G/7LckwcSTZlIsJ+U2vGE1fC/iKSepI9aKT23EIFelwB6IRF4xNxO9ObGX+DxiL6
	 IKyq6baeTgPkykMHDvjsN5rT9lNz5Tvl8uqAW5y6QoiexLqSKI15fklSb9yQYnNAOIOLw
	 j8caHC6m3uStWJ0wGvRND4NYUALPi4AARyifOXWGvVeFWXNrIifDSGkSo7Dpo0Ikmrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nptScW2PC5JNCZ4+LjPxGuTYwfyDYOu7ChxYfZDAjj8=;
	b=KB8HRdez1iwCnMRfzONTxX/9cVAErKrgdnFo8iHAMLDxRxtOtyfGDbG9f7kLrMJ8A0na
	 B4+m0gbAM0zj/qFBDpRrl0zggqu0CKpNlGlX+ibXWGxNtDtpC8VUVt8iZg0sZO1HrKUQ6
	 vrkzCxVYPNJOJEZEVi6mjanUWhcfoXnFwWwVCX8H+1BByTngmW3lEjTBXS3b3kz/UzXoC
	 0anvMqCkmhWY99jgKkiZ7/vVntcsXEsOnS9THy9tYykhSJxysFYdTFPzcfTicmQCWYZhp
	 TXBkJDC1X0krUQ7qBaRiI+cmrlo2WrAt1VXKapxsEACi9ub6zjk9LL2bn968ggyAAzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Wgb88DHw;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDA7606A335
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDA7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Wgb88DHw
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5a89895a31so92455366b.3
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627400; x=1799232200; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nptScW2PC5JNCZ4+LjPxGuTYwfyDYOu7ChxYfZDAjj8=;
        b=Wgb88DHwhfRvZg3ql7fLeZpvZtt+cchb33UBcd7NavBlAqOkBJp9HS2Pzhn1841JOm
         3ZSfdWAvFyqne50p9aAgkpUycC4OkC4baemqKtyQm46G/NYffqao37Y/WQ1w3vpvH46Z
         6Lr247xbR8do0nw5pKmJZPRC5Se5lzLLCQG/0sJz2WS2PvFAUJCQGZENshgoXxhSy+jz
         mEtMhMycg4FSczu0G9V+BTIgq9vnU+/5RCJGa/eFNeJJTvVbU76rWi7f4ahbvG4NF7GA
         u2x71dC5RFSgfvvAR0Y79u/cqjeUAcKeqy9ntXg4SSsdSx/VWMGXjGUF1s0YH1mUydK7
         R4Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627400; x=1799232200;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nptScW2PC5JNCZ4+LjPxGuTYwfyDYOu7ChxYfZDAjj8=;
        b=YiyNDNi5sX/Qw1mlrPEDUGru9yirE5y8erg4lJY/M1E6fJF1wvs3SN73pp+XaB5FZW
         jKa+oj2LCq2Hlx97yPsD+chUFwdhRlzFxsMEuof55bJmmOoxSqjVgTJbG62cY/FFkmVN
         mV3THtl5jmqZuOAUaPKmc76TWhBWprjTaul52DoodfNi9AH4wmpgJ7Se4o3LfUnrTd64
         TTNM++nqE7NlSzl5eBXqr//30Vp8G5zWWwHj82K6p7IbKl+T0NtHxLsMMo5jAPJ5SF7l
         XhskmbjjFOVW3ZH6Nn3jVmOkPwgihNb66DNzZw/9oepu7ZeTDPSR4qEXiC2NeTCEKjjA
         HiLg==
X-Forwarded-Encrypted: i=1; AL+hErE+SYg29HSyQ8aqbLPa9YwTsG2mV8WSrdRp34Vc4RJ/08OfR5wgHznsePmRw8Xua/P44desfO8Lr+OI@vger.kernel.org
X-Gm-Message-State: AB4q+uF21Vf55AqfHmENl/ssOVcYUDMuVNEy6lQQaHoG4+1F2BiG2WXH
	SUAD3VMVO5xnlv6K23VtcRG5Q/ogvbqSZpDC8mQzFnQGUz53h4c10a7ZWHARlv+aqP8=
X-Gm-Gg: AZFdTZc8AOLNFCsS8RBQmEsnvgvJSh/hvFm4BcQSV0fy+y7YQcu9yUCOd++dLvuslH5
	0ltKESCR23I5xkJXKX8uQLuRojfnAenlSZpWoh96wYFvA3lNBIQU1uBbVcSKZFrWblTXMAPLFZ8
	MPgWTnN+Y3UmXSuWuGLfw1p4B2T6C8+ZImKAwMv0Nre3kdHzNDhxos6s23ruOcESYcRglzUx5j9
	YZno9OCXj+2uqmQqeZwgXHUONFcqebfdD2do1nuxevCKuFqGQcLsaeF87YbDu+kniONZEiKDjQ/
	+gaOyZ46bPWkrSReKnAGnyI+rC77X4YgdIpA4hT1uWzjaq4qAHPIT0yhQjJTO63skUw/NQ/7Fjz
	2ye/LZTE9oKUXvyCoaWi+T2k0hunuN/GgehK1J6XrAJhL57i8aZk0268E37fWYD2NZ1RuuKRF/R
	MursmCrJRC7zc4hCHkrq6i3Iymj9FA3+muHqWieLwhzfbd6NBcOXluomBLvmOyZ8AMxgg3L7dbG
	CbCWxco6RwqmHgoQT0Ky/DR9BovMYlXNrvuKwThr0EBPId7gqVe56hzg/meQC7OMWB9By+G/cZw
	uhJjQQ+yNMErbyYQsFmIAJtRfOup/Eb1nFK87me2qNIzF4wc6cqHBGhDQ7tTsiea0XGhWbCSbk/
	I+I04VZKbYvcGUei2Y+WQBH5IZczyATxFdSr3SfM=
X-Received: by 2002:a17:906:7953:b0:c59:90be:1896 with SMTP id a640c23a62f3a-c59ea82f14dmr1552604866b.40.1798627400302;
        Wed, 30 Dec 2026 02:43:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:16 +0000
Subject: [PATCH v2 11/15] scsi: ufs: dwc-google: add Tensor G5 glue driver
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-11-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Add the ufs-dwc-google platform glue driver for the Google Tensor G5
(Laguna) UFS host controller, supporting 36-bit DMA, HS-G5 2-lane
FAST_MODE rate-B negotiation, device reset via reset-gpios, controller
link-startup and CPort configuration, and MCQ register layout setup.

Honor DT lanes-per-direction, limit-hs-gear (capped at UFS_HS_G5), and
limit-gear-rate via ufshcd_parse_gear_limits(), forcing Rate B with a
one-time warning if Rate A is requested because Rate A is uncalibrated
on this platform.

The SoC integrates a Synopsys DesignWare UFS 4.0 host controller behind
a Google wrapper. It cannot use ufshcd_dwc_link_startup_notify() because
that helper writes HCLKDIV=125 to offset 0xfc, which on this controller
is EXTND_VENDOR_REG_POINTER (HCLKDIV is at 0xf8 and needs 200), and
marks the host's N_DeviceID invalid.

The controller issues DME_RESET and DME_ENABLE itself during HCE
initialization, so UFSHCI_QUIRK_BROKEN_HCE stays unset. It also
mishandles requests whose task tag, LUN, and initiator ID are all zero,
requiring UFSHCD_QUIRK_SET_IID_TO_ONE.

The bootloader initializes the M-PHY, and that state is only retained
while the HSIO_S_UFS power domain stays on. Because full M-PHY firmware
patching and calibration is not implemented yet, the driver keeps the
M-PHY reset released without asserting it and vetoes
GENPD_NOTIFY_PRE_OFF via a genpd notifier.

Auto-Hibern8 stays disabled until the required quirks and Hibern8
handling are in place.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 MAINTAINERS                       |   1 +
 drivers/ufs/host/Kconfig          |  12 ++
 drivers/ufs/host/Makefile         |   1 +
 drivers/ufs/host/ufs-dwc-google.c | 412 ++++++++++++++++++++++++++++++++++++++
 drivers/ufs/host/ufshci-dwc.h     |   5 +
 5 files changed, 431 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9bc4a17418f7..954026c46816 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11624,6 +11624,7 @@ F:	drivers/mailbox/goog-mba*
 F:	drivers/phy/phy-google-usb.c
 F:	drivers/soc/samsung/gs101-pmu.c
 F:	drivers/phy/samsung/phy-gs101-ufs.c
+F:	drivers/ufs/host/ufs-dwc-google.c
 F:	drivers/usb/dwc3/dwc3-google.c
 F:	include/dt-bindings/clock/google,gs101*
 F:	include/linux/mailbox/goog-mba-message.h
diff --git a/drivers/ufs/host/Kconfig b/drivers/ufs/host/Kconfig
index 9d96f5bb92ef..a30267882da6 100644
--- a/drivers/ufs/host/Kconfig
+++ b/drivers/ufs/host/Kconfig
@@ -181,3 +181,15 @@ config SCSI_UFS_STARFIVE
 
 	  Select this if you have UFS controller on StarFive chipset.
 	  If unsure, say N.
+
+config SCSI_UFS_DWC_GOOGLE
+	tristate "Google Tensor glue for the DesignWare UFS host controller"
+	depends on SCSI_UFSHCD_PLATFORM && (ARCH_GOOGLE || COMPILE_TEST)
+	help
+	  This selects the Google Tensor glue for the Synopsys DesignWare
+	  UFS host controller on top of UFSHCD DWC and the UFSHCD platform
+	  driver, adding wrapper control, reset, link startup, power mode
+	  negotiation, and Multi Circular Queue (MCQ) register layout setup.
+
+	  Select this if you have a UFS host controller on a Google Tensor SoC.
+	  If unsure, say N.
diff --git a/drivers/ufs/host/Makefile b/drivers/ufs/host/Makefile
index 9c6c2897692d..a9e91cea3fda 100644
--- a/drivers/ufs/host/Makefile
+++ b/drivers/ufs/host/Makefile
@@ -17,3 +17,4 @@ obj-$(CONFIG_SCSI_UFS_SPRD) += ufs-sprd.o
 obj-$(CONFIG_SCSI_UFS_TI_J721E) += ti-j721e-ufs.o
 obj-$(CONFIG_SCSI_UFS_AMD_VERSAL2) += ufs-amd-versal2.o ufshcd-dwc.o
 obj-$(CONFIG_SCSI_UFS_STARFIVE) += ufs-starfive.o ufshcd-dwc.o
+obj-$(CONFIG_SCSI_UFS_DWC_GOOGLE) += ufs-dwc-google.o ufshcd-dwc.o
diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
new file mode 100644
index 000000000000..a78cca5f4054
--- /dev/null
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -0,0 +1,412 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Google Tensor glue for the Synopsys DesignWare UFS host controller
+ *
+ * Copyright 2021 Google LLC
+ * Copyright 2026 Linaro Ltd.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/dev_printk.h>
+#include <linux/device.h>
+#include <linux/dma-mapping.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/gpio/consumer.h>
+#include <linux/io.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/notifier.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/pm_domain.h>
+#include <linux/regulator/consumer.h>
+#include <linux/reset.h>
+#include <linux/types.h>
+
+#include <ufs/ufshcd.h>
+#include <ufs/ufshci.h>
+#include <ufs/unipro.h>
+
+#include "ufshcd-dwc.h"
+#include "ufshcd-pltfrm.h"
+#include "ufshci-dwc.h"
+
+#define REG_HSIOS_UFS_AWUSER_VC		0x200
+#define UFS_AWUSER_VC_MASK		GENMASK(2, 0)
+#define UFS_ARUSER_VC_MASK		GENMASK(10, 8)
+
+/*
+ * On this M-PHY, 0x8118 is CBULPH8 rather than CBCREGWRLSB, so
+ * ufshcd_dwc_phy_reg_read() and ufshcd_dwc_phy_reg_write() must not be used.
+ */
+#define MPHY_CBULPH8			0x8118
+
+#define MCQ_SQD_OFFSET			0x4000
+#define MCQ_SQIS_OFFSET			0x4200
+#define MCQ_CQD_OFFSET			0x4400
+#define MCQ_CQIS_OFFSET			0x4600
+#define MCQ_SQD_STRIDE			0x14
+#define MCQ_SQIS_STRIDE			0x8
+#define MCQ_CQD_STRIDE			0x8
+#define MCQ_CQIS_STRIDE			0xc
+
+struct ufs_dwc_google_host {
+	void __iomem *top_mmio;
+	struct gpio_desc *reset;
+	struct notifier_block genpd_nb;
+};
+
+static int ufs_dwc_google_genpd_notify(struct notifier_block *nb,
+				       unsigned long action, void *data)
+{
+	if (action == GENPD_NOTIFY_PRE_OFF)
+		return NOTIFY_BAD;
+
+	return NOTIFY_OK;
+}
+
+static void ufs_dwc_google_remove_genpd_notifier(void *dev)
+{
+	dev_pm_genpd_remove_notifier(dev);
+}
+
+static void ufs_dwc_google_disable_clk(void *clk)
+{
+	clk_disable_unprepare(clk);
+}
+
+static int ufs_dwc_google_enable_clk(struct device *dev, struct clk *clk)
+{
+	int ret;
+
+	ret = clk_prepare_enable(clk);
+	if (ret)
+		return ret;
+
+	return devm_add_action_or_reset(dev, ufs_dwc_google_disable_clk, clk);
+}
+
+static int ufs_dwc_google_init_mphy(struct device *dev)
+{
+	static const char * const supplies[] = { "vdd-mphy", "vddh-mphy" };
+	struct reset_control *rst;
+	int ret;
+
+	/*
+	 * The bootloader initializes the M-PHY, which this driver cannot
+	 * redo. Release its reset, but never assert it.
+	 */
+	rst = devm_reset_control_get_exclusive(dev, "phy");
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst),
+				     "failed to get M-PHY reset\n");
+
+	ret = devm_regulator_bulk_get_enable(dev,
+					     ARRAY_SIZE(supplies), supplies);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable M-PHY supplies\n");
+
+	ret = reset_control_deassert(rst);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to release M-PHY reset\n");
+
+	return 0;
+}
+
+static int ufs_dwc_google_init(struct ufs_hba *hba)
+{
+	struct platform_device *pdev = to_platform_device(hba->dev);
+	struct ufs_dwc_google_host *host;
+	struct device *dev = hba->dev;
+	struct clk *ref, *aux;
+	int ret;
+
+	host = devm_kzalloc_obj(dev, *host);
+	if (!host)
+		return -ENOMEM;
+
+	host->top_mmio = devm_platform_ioremap_resource_byname(pdev, "top");
+	if (IS_ERR(host->top_mmio))
+		return PTR_ERR(host->top_mmio);
+
+	host->reset = devm_gpiod_get(dev, "reset", GPIOD_ASIS);
+	if (IS_ERR(host->reset))
+		return dev_err_probe(dev, PTR_ERR(host->reset),
+				     "failed to get reset gpio\n");
+
+	ref = devm_clk_get(dev, "ref");
+	if (IS_ERR(ref))
+		return dev_err_probe(dev, PTR_ERR(ref),
+				     "failed to get ref clock\n");
+
+	aux = devm_clk_get(dev, "aux");
+	if (IS_ERR(aux))
+		return dev_err_probe(dev, PTR_ERR(aux),
+				     "failed to get aux clock\n");
+
+	ret = ufs_dwc_google_init_mphy(dev);
+	if (ret)
+		return ret;
+
+	ret = gpiod_direction_output(host->reset, 1);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to assert reset gpio\n");
+
+	ret = ufs_dwc_google_enable_clk(dev, ref);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to enable ref clock\n");
+
+	/* Let the reference clock stabilize before deasserting reset. */
+	usleep_range(300, 310);
+
+	ret = ufs_dwc_google_enable_clk(dev, aux);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable aux clock\n");
+
+	/*
+	 * Keep the UFS power domain on across runtime and system sleep so
+	 * bootloader M-PHY initialization is retained (M-PHY init is not
+	 * implemented).
+	 */
+	host->genpd_nb.notifier_call = ufs_dwc_google_genpd_notify;
+	ret = dev_pm_genpd_add_notifier(dev, &host->genpd_nb);
+	if (!ret) {
+		ret = devm_add_action_or_reset(dev,
+					       ufs_dwc_google_remove_genpd_notifier,
+					       dev);
+		if (ret)
+			return ret;
+	} else if (ret != -ENODEV && ret != -EOPNOTSUPP) {
+		return dev_err_probe(dev, ret,
+				     "failed to register genpd notifier\n");
+	}
+
+	ufshcd_set_variant(hba, host);
+	hba->quirks |= UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8 |
+		       UFSHCD_QUIRK_SET_IID_TO_ONE;
+
+	return 0;
+}
+
+static void ufs_dwc_google_exit(struct ufs_hba *hba)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	gpiod_set_value_cansleep(host->reset, 1);
+}
+
+static int ufs_dwc_google_device_reset(struct ufs_hba *hba)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	gpiod_set_value_cansleep(host->reset, 1);
+	usleep_range(200, 300);
+	gpiod_set_value_cansleep(host->reset, 0);
+
+	return 0;
+}
+
+static int ufs_dwc_google_set_dma_mask(struct ufs_hba *hba)
+{
+	return dma_set_mask_and_coherent(hba->dev, DMA_BIT_MASK(36));
+}
+
+static int ufs_dwc_google_link_startup_pre(struct ufs_hba *hba)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	ufshcd_writel(hba, DWC_UFS_REG_HCLKDIV_DIV_200, DWC_UFS40_REG_HCLKDIV);
+	writel(FIELD_PREP(UFS_AWUSER_VC_MASK, 1) |
+	       FIELD_PREP(UFS_ARUSER_VC_MASK, 1),
+	       host->top_mmio + REG_HSIOS_UFS_AWUSER_VC);
+
+	return 0;
+}
+
+static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
+{
+	u32 tactivate, val;
+	int ret;
+
+	usleep_range(500, 600);
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_TACTIVATE), &tactivate);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB(PA_TACTIVATE), tactivate + 1);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dwc_connection_setup(hba, true);
+	if (ret)
+		return ret;
+
+	val = ufshcd_readl(hba, REG_BUSTHRTL);
+	val &= ~(LP_AH8_POWER_GATING_EN | LP_POWER_GATING_EN);
+	ufshcd_writel(hba, val, REG_BUSTHRTL);
+
+	return 0;
+}
+
+static int
+ufs_dwc_google_link_startup_notify(struct ufs_hba *hba,
+				   enum ufs_notify_change_status status)
+{
+	switch (status) {
+	case PRE_CHANGE:
+		return ufs_dwc_google_link_startup_pre(hba);
+	case POST_CHANGE:
+		return ufs_dwc_google_link_startup_post(hba);
+	default:
+		return -EINVAL;
+	}
+}
+
+static int
+ufs_dwc_google_negotiate_pwr_mode(struct ufs_hba *hba,
+				  const struct ufs_pa_layer_attr *dev_max_params,
+				  struct ufs_pa_layer_attr *dev_req_params)
+{
+	struct ufs_host_params host_params;
+
+	ufshcd_init_host_params(&host_params);
+	host_params.tx_lanes = hba->lanes_per_direction;
+	host_params.rx_lanes = hba->lanes_per_direction;
+	host_params.hs_tx_gear = UFS_HS_G5;
+	host_params.hs_rx_gear = UFS_HS_G5;
+	ufshcd_parse_gear_limits(hba, &host_params);
+	host_params.hs_tx_gear = min_t(u32, host_params.hs_tx_gear, UFS_HS_G5);
+	host_params.hs_rx_gear = min_t(u32, host_params.hs_rx_gear, UFS_HS_G5);
+	if (host_params.hs_rate != PA_HS_MODE_B) {
+		dev_warn_once(hba->dev,
+			      "HS Rate A is not supported, using Rate B\n");
+		host_params.hs_rate = PA_HS_MODE_B;
+	}
+
+	return ufshcd_negotiate_pwr_params(&host_params, dev_max_params,
+					   dev_req_params);
+}
+
+static int
+ufs_dwc_google_pwr_change_notify(struct ufs_hba *hba,
+				 enum ufs_notify_change_status status,
+				 struct ufs_pa_layer_attr *dev_req_params)
+{
+	int adapt_val, ret;
+
+	if (!dev_req_params)
+		return status == POST_CHANGE ? 0 : -EINVAL;
+
+	switch (status) {
+	case PRE_CHANGE:
+		if (dev_req_params->pwr_rx != dev_req_params->pwr_tx ||
+		    dev_req_params->gear_rx != dev_req_params->gear_tx)
+			return -EINVAL;
+
+		if (dev_req_params->pwr_tx == FAST_MODE ||
+		    dev_req_params->pwr_tx == FASTAUTO_MODE)
+			adapt_val = PA_INITIAL_ADAPT;
+		else
+			adapt_val = PA_NO_ADAPT;
+
+		ret = ufshcd_dme_configure_adapt(hba, dev_req_params->gear_tx,
+						 adapt_val);
+		if (ret)
+			dev_warn(hba->dev, "failed to configure ADAPT (%d)\n",
+				 ret);
+		return ret;
+	case POST_CHANGE:
+		/* Keep M-PHY power gating in Hibern8 disabled. */
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB(MPHY_CBULPH8), 0);
+		if (ret)
+			return ret;
+
+		return ufshcd_dme_set(hba, UIC_ARG_MIB(VS_MPHYCFGUPDT), 1);
+	default:
+		return -EINVAL;
+	}
+}
+
+static int ufs_dwc_google_mcq_config_resource(struct ufs_hba *hba)
+{
+	hba->mcq_base = hba->mmio_base + ufshcd_mcq_queue_cfg_addr(hba);
+
+	return 0;
+}
+
+static int ufs_dwc_google_op_runtime_config(struct ufs_hba *hba)
+{
+	static const struct {
+		unsigned long offset;
+		unsigned long stride;
+	} opr_cfg[OPR_MAX] = {
+		[OPR_SQD]  = { MCQ_SQD_OFFSET,  MCQ_SQD_STRIDE },
+		[OPR_SQIS] = { MCQ_SQIS_OFFSET, MCQ_SQIS_STRIDE },
+		[OPR_CQD]  = { MCQ_CQD_OFFSET,  MCQ_CQD_STRIDE },
+		[OPR_CQIS] = { MCQ_CQIS_OFFSET, MCQ_CQIS_STRIDE },
+	};
+	struct ufshcd_mcq_opr_info_t *opr;
+	int i;
+
+	for (i = 0; i < OPR_MAX; i++) {
+		opr = &hba->mcq_opr[i];
+		opr->offset = opr_cfg[i].offset;
+		opr->stride = opr_cfg[i].stride;
+		opr->base = hba->mmio_base + opr->offset;
+	}
+
+	return 0;
+}
+
+static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
+	.name			= "ufs-dwc-google",
+	.init			= ufs_dwc_google_init,
+	.exit			= ufs_dwc_google_exit,
+	.set_dma_mask		= ufs_dwc_google_set_dma_mask,
+	.link_startup_notify	= ufs_dwc_google_link_startup_notify,
+	.negotiate_pwr_mode	= ufs_dwc_google_negotiate_pwr_mode,
+	.pwr_change_notify	= ufs_dwc_google_pwr_change_notify,
+	.device_reset		= ufs_dwc_google_device_reset,
+	.mcq_config_resource	= ufs_dwc_google_mcq_config_resource,
+	.op_runtime_config	= ufs_dwc_google_op_runtime_config,
+};
+
+static int ufs_dwc_google_probe(struct platform_device *pdev)
+{
+	return ufshcd_pltfrm_init(pdev, &ufs_dwc_google_hba_vops);
+}
+
+static const struct dev_pm_ops ufs_dwc_google_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(ufshcd_system_suspend, ufshcd_system_resume)
+	RUNTIME_PM_OPS(ufshcd_runtime_suspend, ufshcd_runtime_resume, NULL)
+	.prepare	= pm_sleep_ptr(ufshcd_suspend_prepare),
+	.complete	= pm_sleep_ptr(ufshcd_resume_complete),
+};
+
+static const struct of_device_id ufs_dwc_google_of_match[] = {
+	{ .compatible = "google,lga-ufs" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ufs_dwc_google_of_match);
+
+static struct platform_driver ufs_dwc_google_driver = {
+	.probe	= ufs_dwc_google_probe,
+	.remove	= ufshcd_pltfrm_remove,
+	.driver	= {
+		.name		= "ufs-dwc-google",
+		.pm		= pm_ptr(&ufs_dwc_google_pm_ops),
+		.of_match_table	= ufs_dwc_google_of_match,
+	},
+};
+module_platform_driver(ufs_dwc_google_driver);
+
+MODULE_AUTHOR("André Draszik <andre.draszik@linaro.org>");
+MODULE_DESCRIPTION("Google Tensor glue for the Synopsys DesignWare UFS host controller");
+MODULE_LICENSE("GPL");
diff --git a/drivers/ufs/host/ufshci-dwc.h b/drivers/ufs/host/ufshci-dwc.h
index 6c290e272106..f37b436e7526 100644
--- a/drivers/ufs/host/ufshci-dwc.h
+++ b/drivers/ufs/host/ufshci-dwc.h
@@ -12,6 +12,11 @@
 
 /* DWC HC UFSHCI specific Registers */
 enum dwc_specific_registers {
+	/*
+	 * On the DesignWare UFS 4.0 host controller (release 1.01a), HCLKDIV
+	 * is at 0xF8 and 0xFC is EXTND_VENDOR_REG_POINTER.
+	 */
+	DWC_UFS40_REG_HCLKDIV	= 0xF8,
 	DWC_UFS_REG_HCLKDIV	= 0xFC,
 };
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

