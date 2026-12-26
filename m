Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273173;
	b=VgEuZkYiByOgMgTdLi1MvxbYl33zQpPHSpzQiMIckRcix+LJ4PRZqaquiSAk3k1oEO62
	 AafXYWTwOXW3WqcFh0lqI1wrgcTFqWaDqDUU4ENYRuAXH+CW6mbp3QaaUXRyctEXNWMvU
	 HLbHd71goFSgSgn2/MDosTwuxE+xRjDjW+c1PdVA9jmXZGtCAx4F0mFjKwHwouheS55Ja
	 izfbSEfoR0HZnQe4lrBLBmamcbImp2oFrBcuCJxAjTfdR/7fg72E6Ap09PP72xnDf3FrU
	 uvyCyaWmIdrVI/EqT2NcjNEJDavMOZhyawm76tqDpRL/c5oNQyvU7ULmqyuYq5pu3lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AZAGIM60XbW0mYvxvLdQx0FxpfhGqhHfmZNPS5j+g6U=;
	b=0P4c8GjI0H0ZT7hja7DgNzYUfGk70WGTrEg7/vlwcK94vgwidj5sKNYHbvJhZR/wKROi
	 rjoerpwV1ezFwz15EhYdF4jvE2/EfzcynCzi76IQF7oA1rDeSLbNtsVby6o2SRQtpPatl
	 0wbQ6Drwiigd4VDvd0+qbD8qwIvsacSXSsEbuiSo0fkjSHVSxcvMH9MGtpD+perxNvXAg
	 0Ac79itmlxAtfp9bm3MVlUYtpf4OIgVG3bYmG4uzjcJC9nccFz+0bsaLR3g0J9NyiFgfT
	 L/kEwGJOfmJ1mXQ2cQnaPuZkdomIeK383QOk+2KdJf1fXsO7+0Ad760BtqjK40M67lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="KlLxeRK/";
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB105606A322
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB105606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KlLxeRK/
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so5510816a12.2
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273171; x=1798877971; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZAGIM60XbW0mYvxvLdQx0FxpfhGqhHfmZNPS5j+g6U=;
        b=KlLxeRK/c9IKShmZElIHjgJqNj2SWZVU9k3mbxk5wGwj2/IK8/OHpdFcufkjeshYX5
         4XihbJvQZFXmzesNhO340TQXxai80QCqaQZNSFFppyiOEdoe9PZJSYi+pVg7cWAZOSvU
         PInBBY3yNaRpNlV7S8tcHP/uYP6YGsEdvzJ4bu2z9KFyGJwccJegUg5NlTkZZHZQ+OA1
         Hh+P7JXWKla6Eq41aS1+v2c7y8hlVKPNDZutTNNeemhus0Tt0TA9phGPaY5O44TcVRo/
         nByIfIpU9Xu361pGGpMbe0+NZyj8gDelnu++sYaMJLntW41bKQ8JkSscw6My6GCfsnHu
         Ku5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273171; x=1798877971;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZAGIM60XbW0mYvxvLdQx0FxpfhGqhHfmZNPS5j+g6U=;
        b=o64nTI4S25+Ur/Md07a3mePDf7hWlKFRxL9Xvbk0bXsHlLMenNny6yhGBUNyU1etOS
         f6Kfk8pcocEnz7S6FKjuv8lzy8TQdkgIA5mEQwYXD16cz4lok64bkDlxT0DZLS921eIY
         S48TYXbJgruM30XMdfVU73nmF1Zc3+ufhIol5IAcDF+r1AIRP412nBM/7V/DIYMhOvmL
         Tl3fzUS0QqPca6WsBmj39Vtz8fc9SN8wy/WddCEQ6f9pfGgZZacZE8PklUPobRiKIaAv
         BmEXD/3erJXd0n0UTSrmh7TColnvTLokisxAWGQRdJ+JvpgCZGxTxUlXT/vnz7qkq3GP
         49aQ==
X-Forwarded-Encrypted: i=1; AL+hErEdeDW43PAYwWvpDkkQus3bHW35OL1/Xyvye+0rzb/lN0SCI1icKZ73rl1dcQEYpVTRUyoaO4ts0n7X@vger.kernel.org
X-Gm-Message-State: AB4q+uFKrqY3H4VKeMj4AVGDpBhcAtSMD0XhiHMjrxzLvHa7TYaLzyWG
	lp4CuhBuVeb3oxqvay582yFX0T9RHSq9oTmxJzCgaFZUCBuj+pLcgMd3vM1S4E0OA7EAyMbKzoC
	Mfs4bLzA=
X-Gm-Gg: AZFdTZdq9IiLx6MKGS3fG3vWpOHXnH8Ct8wxltVCmrYTOOWZpBSlBZzAXZ71mpVBo5o
	J5L0EkZcFzJU6bjMsFUSfqhYCGcErCXY6z77MW2lte+fOcKreu+Gyw7EzR56q4ryvicN3/TD/86
	eishTiswerS0nLEsHg4EY6gPE/wDgXsj8WI9LkdZeI6zKxafeODD0datys9CyGDosE89VejgMYz
	VZMVqb5ANjkBtWeypwzhqIfHc/ayttb8SDHoOtKMI9kp96sBHDcxc2KJe1xNS9FnvOx07XJ9ID8
	yMEVa2HPJ7Pd73I3Mjq1+eZCc+R4YnmCAiEIDn8pRlynF2lhwyROMcSKQF0dq82A/1k4nC2yLb9
	h2OcWXhamsqc3nCrg4OLfk7/FHg1zqlqx3kDYakZS1arhOOlBKwtRPQ/GiU1P4OzF2z6xeRLJE0
	4yW1ZXvV4VP5pxn1CYXUiecunpxcetWHJfFEFVpmX3E4Nx2Gwr0NzLbKUG0CPF1/nfoI3CM3ZTA
	P/xw4fuF2T+ekufbwsGUjdPm215XHMzCqIRB1itlESl+F3uEuVDtU+5Sj3oXwCfLSIBttsTghbR
	QHf0XMSvYt7Yz0GVorrC460vYtqJBWsB5Vl5lgZZhY7fZntUP57MOCLo4Ia1zur7AebSJ3jqNAy
	8428l6VacO0DqrgE5eO8fVkbFJLbc+/Ui/qtJ3Is=
X-Received: by 2002:a05:6402:4287:b0:6cc:db97:4d9b with SMTP id 4fb4d7f45d1cf-6d30055976fmr7737686a12.43.1798273170972;
        Sat, 26 Dec 2026 00:19:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:10 +0000
Subject: [PATCH 12/15] scsi: ufs: dwc-google: enable Auto-Hibern8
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
Message-Id: <20261226-blazer-ufs-v1-12-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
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
 drivers/ufs/host/ufs-dwc-google.c | 77 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 75 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index d48fc9f0ea72..e6d184c32574 100644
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
@@ -19,6 +21,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/io.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
@@ -58,6 +61,7 @@ struct ufs_dwc_google_host {
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
 	struct notifier_block genpd_nb;
+	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
 static int ufs_dwc_google_genpd_notify(struct notifier_block *nb,
@@ -187,8 +191,9 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	}
 
 	ufshcd_set_variant(hba, host);
-	hba->quirks |= UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8 |
-		       UFSHCD_QUIRK_SET_IID_TO_ONE;
+	hba->quirks |= UFSHCD_QUIRK_SET_IID_TO_ONE |
+		       UFSHCD_QUIRK_AH8_BREAKS_DME |
+		       UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT;
 
 	return 0;
 }
@@ -216,6 +221,42 @@ static int ufs_dwc_google_set_dma_mask(struct ufs_hba *hba)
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
+	if (!--hba->ahit_disable_depth && restore_hw)
+		ufshcd_writel(hba, READ_ONCE(hba->ahit),
+			      REG_AUTO_HIBERNATE_IDLE_TIMER);
+}
+
 static int ufs_dwc_google_link_startup_pre(struct ufs_hba *hba)
 {
 	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
@@ -233,6 +274,13 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
 	u32 tactivate, val;
 	int ret;
 
+	/*
+	 * A failed Hibern8 entry or exit is recovered by restarting the link,
+	 * without a Hibern8 exit notification. The core reprograms the
+	 * Auto-Hibern8 idle timer after link startup.
+	 */
+	ufs_dwc_google_ah8_unpause(hba, false);
+
 	usleep_range(500, 600);
 
 	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_TACTIVATE), &tactivate);
@@ -323,6 +371,29 @@ ufs_dwc_google_pwr_change_notify(struct ufs_hba *hba,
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
@@ -362,6 +433,8 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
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

