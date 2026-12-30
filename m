Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627402;
	b=CO7HgnUQrojqgEpoS/QgOdLFU7B2Qws9VgaPJz3/woTHchHIMKIm7b1hu7nuXOKhAqSN
	 2g9HsxCPtZ4rEk4bpxFJ/vMQLMdVfGgTuceI/bQi1xycPCV03GFTO6a4RG7g867mI/oKB
	 fBiUnKGj4e9vIhj/mLf0XCAC4Q0pc2DOzatBJT0Ez7uPeeMdJWGsAAWDzEcnocc90sVH+
	 lpXdtwo43tb01XkNiDzUobLfRmCYkm8uGujDutU9+GKBv224UZlBYttiTZIOc/TYvcDSE
	 pIAzAK57YmcZxoEtLgRTf5Gwo7j1+PGdijV7tl5zqVB1Og8+u6MwGa2mQFoCr5jTWPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xjaboELYonBtQtSGyeaenhTIgfFpPA/AOMkvl5E5iEk=;
	b=mO19BtRTjmaeumb0aE/wBD6O5M6griRu5wgyBGPYp8is6KG6rU0XkPElQHDpWUk90+aS
	 JT8gysmMt/EIG4Gt4sgzhxKaDtvgGVIBbiA6rMvUymyGcPL2z7PfEtL5o78A01pWG4j+g
	 WZEP2pokrqHqPvoV7AZFnUDK8aiqeffNWqsB0zwgMq0gou1VWnbgHt009zxBe3Jz6O88U
	 R++CgrznmLA2c22Hc1qdnjhq0mp3X2N4IHMthtdx8fmSOPzuwNaAE5AT7lom5P3rQRtoV
	 7D3I/zZo0jT3NNv6j2QAOzx4LPdk0/BT47qb+YCMIe3IKWseJSO7WcWWc2zkLgqgnKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wfQpVc5c;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E9C606A68E
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E9C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wfQpVc5c
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5a7fbba3ecso162269166b.3
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627401; x=1799232201; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xjaboELYonBtQtSGyeaenhTIgfFpPA/AOMkvl5E5iEk=;
        b=wfQpVc5cAIRPe5zA22ND8IP7UPLbTQv0mABK58b4cRcdmwAYMF/uitsDSy8MTqDy0D
         WoRlwzAzWAjRtExFbliWYg/88Ke6semTwr8yfZKeD7fD5rsrDtx+X4kwsMSYMScNbdwh
         0EJoEgXxTpH7gwzUY/WNqwqUiMZpk4QtgpEomevKw4UAsGloHulIfrs3c4BBysPKC15P
         zxFbD+DCHpQmBpjzR3zJmpNOn4Qp38axAHVjgBTvfTceF5jrAUsIii5QyuM4lIz2jGiQ
         Y2Ir0ViZhwMnTbRKJ0/+D0g7YUWFd62dP7i8B6dkiqxxsNTz7MH1yPFAgc4Hd2jsYSHN
         lEIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627401; x=1799232201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjaboELYonBtQtSGyeaenhTIgfFpPA/AOMkvl5E5iEk=;
        b=qrLiFJdVvahKGbr8vLeaQl93VB9PeTVn8YqXTvarDBIz8PorsWGF+LRJ1UuwrU15eS
         7uKUTaYpYq5FaSr6ioHtvhsM+O2zHjldNguTDLrrWUF+0vj9R9emZFuDb+8x6thb3Xdn
         kkmRMW4ePVmW3AkhXh7cFlDzHIs1YIkXZvN8tU8AQRTu7Vlo5Bt6uclaR2NCkOhS4Bgh
         gEcuLfyVqhpLAm5Duq1jMfvpGbzIUE712maj6poVZ+XGHhEH8IagGXzvHMAx26UWDccK
         TaQ5I/MgTUbA5bz13Hs699kyFeONtDUYtfmwh7XkipxO5r3IdYl1GYmPIHWrcYmpj4or
         WfHg==
X-Forwarded-Encrypted: i=1; AL+hErHiHbrf1xG1zgUQCKMiObyz2ioKWTHom1WO3QYzsAhO1iG3aMXlk66Qqhblvm4OQw/jhkwR9oEG/mVL@vger.kernel.org
X-Gm-Message-State: AB4q+uGG1anvPJttg8sNA7G6DaBTeljxDqttvv/d9l8OPOdYZrSFZUf8
	Th3kMSfRRNTi6yklMs5Ic/Xbxt314yxY5eWWevq+2z8+iVlm7lJQkXnJ+/CP4rg4TgY=
X-Gm-Gg: AZFdTZfoyZ9lv7re96fUypliAYZSJe2XvlUeQGzwD8DXpqBTSBdKGpstNyQgG/WqjBg
	WuPD/iZOME9ZQpKAaC1ak5vV6X4A3C8U9FLkCM0SVPw6k2Stc8fmP80NUC3BIxOqH4SXSffBHNJ
	DVdOMsHz0zTN42aWA3SSbXZ5iimWH4j6Tena2MtYMTEdZ96SXpsH4akxotI9N6nMWF9eCNX3ZlK
	D7Q42ZCOME2T3ExvgyB7LGh4ioIr5Y3w4P98FepG0T2tU9FawIMuV48gYGNRIFNtHgEvvmb9gcO
	/ay5tW2nV6BJIpCQ9OmmlzgsiVphqJwJavtiorWmZkKdAzlGGtzrp6iwRHt/3KuvjHpf8dg5/x7
	Jr4A4dhde7epBF+IRAPLpy+M+dXUShiF/lO0Jh8xIBAHpvqH2XmxouuGNFloIYvOB33T7z0MXFi
	MHw6M5TgAjxAy5yddEpSHY6u08inFcCvxBa+Sn+VejuCvG14qySXLyaFiDedfpYgbJf8e0guNaC
	mm74puwGJTCvOqAHGeGyuAG5KX7HqeCJ26ekwCM6eAAcSN3HISjA//lgHabjx3IUKRju+/Dk1NH
	Q/dpMiH7MQGMoaWU8gvBU9gcs01krY5n1skF8rBPt5LvlWbeFZh3B7a7SiI5w0Z8mc1+VTClUtu
	TRCdFN8ZGtxaI6vTD3kN+RR87z/14w7ZMnO0VgWU=
X-Received: by 2002:a17:907:da4:b0:c59:bdf2:c5d3 with SMTP id a640c23a62f3a-c59ea94435fmr1523929166b.43.1798627400761;
        Wed, 30 Dec 2026 02:43:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:17 +0000
Subject: [PATCH v2 12/15] scsi: ufs: dwc-google: enable Auto-Hibern8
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
Message-Id: <20261230-blazer-ufs-v2-12-e7a333deffb9@linaro.org>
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

Enable Auto-Hibern8 on the Tensor G5 UFS host controller so the UniPro
link enters Hibern8 automatically during idle periods to save power.

Enabling Auto-Hibern8 requires three workarounds on this controller:

- Atomic UIC command register writes when Auto-Hibern8 is active,
  because interrupting the register write sequence can break the
  command.
- Disabling Auto-Hibern8 and waking the link out of Hibern8 during
  submission queue abort, because submission queue cleanup does not
  complete while the controller idles in Hibern8 and clearing the idle
  timer alone does not exit Hibern8.
- Keeping Auto-Hibern8 disabled across software-initiated Hibern8
  transitions, following Synopsys guidance not to enter software Hibern8
  while Auto-Hibern8 is enabled.

Drop UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8 so the core programs its default
idle timer, set UFSHCD_QUIRK_AH8_BREAKS_DME and
UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT, and implement .hibern8_notify() to
pause Auto-Hibern8 from software Hibern8 entry until Hibern8 exit.

Track the pause with hba->ahit_mutex and hba->ahit_disable_depth so
concurrent sysfs idle-timer updates cannot re-enable Auto-Hibern8 in
between. Clear the paused state after link startup and on resume when
the link is already active, as failed Hibern8 transitions recover
without a Hibern8 exit notification.

Host controller and M-PHY power gating during Auto-Hibern8 remain
disabled.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 82 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 80 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index a78cca5f4054..04c4cd624236 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -9,7 +9,9 @@
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/compiler.h>
 #include <linux/delay.h>
 #include <linux/dev_printk.h>
 #include <linux/device.h>
@@ -20,6 +22,7 @@
 #include <linux/io.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
@@ -59,6 +62,7 @@ struct ufs_dwc_google_host {
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
 	struct notifier_block genpd_nb;
+	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
 static int ufs_dwc_google_genpd_notify(struct notifier_block *nb,
@@ -188,8 +192,9 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	}
 
 	ufshcd_set_variant(hba, host);
-	hba->quirks |= UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8 |
-		       UFSHCD_QUIRK_SET_IID_TO_ONE;
+	hba->quirks |= UFSHCD_QUIRK_SET_IID_TO_ONE |
+		       UFSHCD_QUIRK_AH8_BREAKS_DME |
+		       UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT;
 
 	return 0;
 }
@@ -217,6 +222,47 @@ static int ufs_dwc_google_set_dma_mask(struct ufs_hba *hba)
 	return dma_set_mask_and_coherent(hba->dev, DMA_BIT_MASK(36));
 }
 
+/*
+ * Keep Auto-Hibern8 off while the link is in software-initiated Hibern8. The
+ * nesting count blocks sysfs updates of the idle timer in the meantime.
+ */
+static void ufs_dwc_google_ah8_pause(struct ufs_hba *hba)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	if (!ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	guard(mutex)(&hba->ahit_mutex);
+	if (!host->ah8_paused) {
+		host->ah8_paused = true;
+		hba->ahit_disable_depth++;
+	}
+	ufshcd_writel(hba, 0, REG_AUTO_HIBERNATE_IDLE_TIMER);
+}
+
+static void ufs_dwc_google_ah8_unpause(struct ufs_hba *hba, bool restore_hw)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	if (!ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	guard(mutex)(&hba->ahit_mutex);
+	if (!host->ah8_paused)
+		return;
+
+	host->ah8_paused = false;
+	if (!--hba->ahit_disable_depth) {
+		bool skip = hba->ahit_skip_restore;
+
+		hba->ahit_skip_restore = false;
+		if (!skip && restore_hw)
+			ufshcd_writel(hba, READ_ONCE(hba->ahit),
+				      REG_AUTO_HIBERNATE_IDLE_TIMER);
+	}
+}
+
 static int ufs_dwc_google_link_startup_pre(struct ufs_hba *hba)
 {
 	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
@@ -252,6 +298,13 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
 	val &= ~(LP_AH8_POWER_GATING_EN | LP_POWER_GATING_EN);
 	ufshcd_writel(hba, val, REG_BUSTHRTL);
 
+	/*
+	 * A failed Hibern8 entry or exit is recovered by restarting the link,
+	 * without a Hibern8 exit notification. The core reprograms the
+	 * Auto-Hibern8 idle timer after link startup.
+	 */
+	ufs_dwc_google_ah8_unpause(hba, false);
+
 	return 0;
 }
 
@@ -334,6 +387,29 @@ ufs_dwc_google_pwr_change_notify(struct ufs_hba *hba,
 	}
 }
 
+static void ufs_dwc_google_hibern8_notify(struct ufs_hba *hba,
+					  enum uic_cmd_dme cmd,
+					  enum ufs_notify_change_status status)
+{
+	if (cmd == UIC_CMD_DME_HIBER_ENTER && status == PRE_CHANGE)
+		ufs_dwc_google_ah8_pause(hba);
+	else if (cmd == UIC_CMD_DME_HIBER_EXIT && status == POST_CHANGE)
+		ufs_dwc_google_ah8_unpause(hba, true);
+}
+
+static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
+{
+	/*
+	 * If an earlier resume rollback failed to re-enter Hibern8 after
+	 * PRE_CHANGE paused Auto-Hibern8, the link is already active and no
+	 * Hibern8 exit notification will follow.
+	 */
+	if (ufshcd_is_link_active(hba))
+		ufs_dwc_google_ah8_unpause(hba, false);
+
+	return 0;
+}
+
 static int ufs_dwc_google_mcq_config_resource(struct ufs_hba *hba)
 {
 	hba->mcq_base = hba->mmio_base + ufshcd_mcq_queue_cfg_addr(hba);
@@ -373,6 +449,8 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.link_startup_notify	= ufs_dwc_google_link_startup_notify,
 	.negotiate_pwr_mode	= ufs_dwc_google_negotiate_pwr_mode,
 	.pwr_change_notify	= ufs_dwc_google_pwr_change_notify,
+	.hibern8_notify		= ufs_dwc_google_hibern8_notify,
+	.resume			= ufs_dwc_google_resume,
 	.device_reset		= ufs_dwc_google_device_reset,
 	.mcq_config_resource	= ufs_dwc_google_mcq_config_resource,
 	.op_runtime_config	= ufs_dwc_google_op_runtime_config,

-- 
2.98.0.rc2.307.g244b56dba8-goog

