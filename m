Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273174;
	b=srqhg4/Xb7z664O32rjEazxKJZkgfwKvLl7r6dgT1n0CalHSapwonfPWbKKn6/b9JLdw
	 s4G0eRdxqGE78Q4VnLyWyw2DrBUwQISy7hNVWkDghpqnZwUBO3GYRJAXNhPmZbeR/3YzQ
	 VQfcGAIxRwE99gzNgecrh5nJCEMuu9BSpMor8vMGNs55utzYY5Rj5pMp/xuEjCnbimjoM
	 R1yKbCQluo9lTd1MprN+QzLkIcwc8DUXb4QjPy/blTs4EMC48SzIg+1mCQDg33Hm5Zdp6
	 939ap8qZWaYS/LPzxNG9AaCE3cwp8yPj1/yrpuFhWHZTf8shCHOuk4yLYtvpSAVyEGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Kc5NxtbGHim1VmpufxE46mK5bFDFqHMAaKYdOexwEV8=;
	b=pnRAbrPX+D3D0FRb+qyMudeelzBautdPlTT/ymBwYZqaPPh7qzBzSDFhAR+kMRlKCa8o
	 /v/jySY7IUYuUPB0LSXibyAbATuBNdYGiWTjtFn2uOTQ9O/UdJi5qiIXY8VDyTjXMGSY5
	 JIeB6pRz8wxi0fp5Alqi3RooR2dex9LLGv6+vWcvv0nItMMV6d8Go93Jqp4mjcgO7h4b6
	 q2XGg5vyAR5J2XL7g+mnAn6bNq+t7BgwCkhBc4PXQkIFEjB7gnUCIN7cjYcTbLc+QJEV7
	 PNRn+TVib5yrS5ainZd4Mh6WEU7aDNo/JZxS+dYg1EWrrbjKNPCNzi3DDy1uPqbiRJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ucs+POdJ;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AD9606A334
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5AD9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ucs+POdJ
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so4981507a12.0
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273172; x=1798877972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kc5NxtbGHim1VmpufxE46mK5bFDFqHMAaKYdOexwEV8=;
        b=ucs+POdJhyJW7n4zNt/dSj2BT7qg9YGrCZ+mKGPd+I9bBZZStYCzn1Zpv3VtGQeGsu
         +S6rczHEMquEGX/Ui8dQUdgOPoO3wWfIupsB70IPjAdPnp2xAF+R89l66mEEf5aIqQwb
         Z+ZGZV/wYbzqX19HNrBJ3BIUwfrhdN4dbfC98DrpqDU44zHD99Cv/mY4AiLbx7WtXN3Y
         SeiRULB/7ZaOxzX8dhIEiyIaF1Ktblc0Q9KNonJbOHfIhRImnOElV0zRC3E13lgasnL7
         2iwCHR0BTTebjwLW0iGopjAWj21KfFEd3lmzSneWKhEhP0iRjtd+EED6vGjketEswt/R
         raqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273172; x=1798877972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kc5NxtbGHim1VmpufxE46mK5bFDFqHMAaKYdOexwEV8=;
        b=SIzRV31iwMwstxviRi7Lj8Ns/j0muvtXJMWmbFYp/kt1lgHTYu9VrGzI1BJLBK4eYL
         V+wNqzyET0EuMTlTnP97Tjo2gw/8wCYroy4CdZIKNMyJOEVntZrOC/nzHgRAAbw3Ktbw
         fCeRQEcAYvU5z4/v46oLd+2PR+/f6kUIq9BhKt711AoIg6HKEpM3uEioVn9Oej9L+pcs
         Cc5UTSm5gYL7O4+afukR7B/ZjwzkjyK7qTkP46cOFGEoLQgwvWpt47KVhz9/4dZ1Dt4+
         kIaucMXD89QQkjjptCr+twSL2gwU2Dkcmp8uxy0M4L9CP75BELHAWd+mNgYfzKzOWvWt
         nmoQ==
X-Forwarded-Encrypted: i=1; AL+hErELKUJ+jAnSjsWjXF4tA1wZwF/yFhNSm7as0rBkwofvRW/FtYQQ1Z0+p2C9IBMK25ZCpiJfZZy+0XHW@vger.kernel.org
X-Gm-Message-State: AB4q+uEOokUbLKQwA02CKIWypbO1slxwI+6lVu7Nwo+MpSDai9vbyVjV
	kRAEw0+Kg+BmfYFbiXO7su2KTHuGs2VbC9gnUC067IfWlqSxSK57WVHoDfI7EvhJZT4njHgGrgZ
	Vpfd5v70=
X-Gm-Gg: AZFdTZf3pr3zPiETqa/XGnj8tLj4+8ugQV5TAyjvlamINMQ+C39UzztkAYjf4hw/xXr
	+LHNBrdOUopvAvCgZupG5G2VVQg54m75YRpAngypJ3ANl1Ah1q3dMfX1jomF7ZE/qWmroELVqVK
	JJ743AnHIg51i8n4p0SygNmMlu9xGVq+grscvV8HTyFZqlgV+DhpfNkldUl8gmeKJqxYEc3kt46
	if1nUICR8zcmHkh4GpiFNKX13UISlxk6NaWXHH229v6JIuucQIaa93oCSXqxUWaPaPPCPaaKnR0
	AKCKg7uPWkARdKhVGwbaAp/NKuHnlBXcljBtVzOYbtXqk9hUBZdQC6ImOryHSrj9qEN/ZY3sxHd
	hivzQh5o8xK0GfnbRnnwepTpOVy9Anrmf084GhIKZ62Uc/UT1ZfPmVm9mFIO44lk5i+nxgrAXwt
	1oFIx+ZqoSUXMxOVCU32scXsc/RRtcuilYMdfa26FF123HTF65k3KiXaUktRKep6LsVATWx2dwW
	TbxD1XxaIbifHeMD+UyH9FfKvcr0InXpfin0h6+XRfebObK4a/PNnl3xAfytK4Q7vj0sOZT+XuN
	lMk0W6cS3tAdjQzLZTNJElRUtrTm2rzWZr/yAFBqmWYYKufMUIOuNWs+A5qKVa9u6mR/08a3aG8
	J06dJh9rG/580i1IP1g0m33aizBt4H5ZDOwzM4w2UizakhTmmF5Pxt4UVc65G
X-Received: by 2002:a05:6402:cd92:b0:6c2:89ac:db0f with SMTP id 4fb4d7f45d1cf-6d2fed37c9fmr5441253a12.6.1798273172141;
        Sat, 26 Dec 2026 00:19:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:11 +0000
Subject: [PATCH 13/15] scsi: ufs: dwc-google: enable runtime PM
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
Message-Id: <20261226-blazer-ufs-v1-13-b40144510d55@linaro.org>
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

Enable runtime PM, system PM, and power-down handling for the Tensor G5
UFS glue driver. Set UFSHCD_CAP_RPM_AUTOSUSPEND so the core enables
runtime autosuspend on SCSI logical units with its default UFS_PM_LVL_3
(device sleep with the link in Hibern8) and 2000 ms delay.

At UFS_PM_LVL_3 the core drops only vcc and leaves vccq enabled,
keeping coupled supply configurations powered. At UFS_PM_LVL_5 and on
shutdown the link enters UIC_LINK_OFF_STATE and both supplies are cut.
On shutdown, the child ufs_device_wlun driver's ufshcd_wl_shutdown()
invokes ufshcd_suspend() directly before the parent platform device's
.shutdown callback runs, bypassing dev_pm_ops.

Gate the auxiliary clock (aux) in runtime and system PM whenever the
link is not active, and in the platform .shutdown callback when
ufshcd_is_link_off(hba) and !hba->is_irq_enabled so a degraded shutdown
never gates aux while the shared main IRQ stays enabled.

Register a devm cleanup action in ufs_dwc_google_init() (which runs
before ufshcd_init() requests hba->irq) so devres LIFO disables aux
only after hba->irq is freed on probe failure or remove. Keep ref
enabled because software gating triggers CPM clock timeouts on Tensor
G5 and hardware reference clock auto-gating is not yet implemented.

Implement vops->suspend to assert RST_n on POST_CHANGE whenever the
link is off. Resuming from link-off deasserts it through
ufshcd_reset_and_restore() and ufshcd_device_reset().

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 166 +++++++++++++++++++++++++++++++++++---
 1 file changed, 153 insertions(+), 13 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index e6d184c32574..f43fb779b6c0 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -26,6 +26,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/pm_domain.h>
+#include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/types.h>
@@ -60,7 +61,9 @@
 struct ufs_dwc_google_host {
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
+	struct clk *aux;
 	struct notifier_block genpd_nb;
+	bool aux_enabled;
 	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
@@ -94,6 +97,36 @@ static int ufs_dwc_google_enable_clk(struct device *dev, struct clk *clk)
 	return devm_add_action_or_reset(dev, ufs_dwc_google_disable_clk, clk);
 }
 
+static int ufs_dwc_google_enable_aux(struct ufs_dwc_google_host *host)
+{
+	int ret;
+
+	if (host->aux_enabled)
+		return 0;
+
+	ret = clk_prepare_enable(host->aux);
+	if (ret)
+		return ret;
+
+	host->aux_enabled = true;
+
+	return 0;
+}
+
+static void ufs_dwc_google_disable_aux(struct ufs_dwc_google_host *host)
+{
+	if (!host->aux_enabled)
+		return;
+
+	clk_disable_unprepare(host->aux);
+	host->aux_enabled = false;
+}
+
+static void ufs_dwc_google_disable_aux_action(void *host)
+{
+	ufs_dwc_google_disable_aux(host);
+}
+
 static int ufs_dwc_google_init_mphy(struct device *dev)
 {
 	static const char * const supplies[] = { "vdd-mphy", "vddh-mphy" };
@@ -126,7 +159,7 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	struct platform_device *pdev = to_platform_device(hba->dev);
 	struct ufs_dwc_google_host *host;
 	struct device *dev = hba->dev;
-	struct clk *ref, *aux;
+	struct clk *ref;
 	int ret;
 
 	host = devm_kzalloc_obj(dev, *host);
@@ -147,9 +180,9 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 		return dev_err_probe(dev, PTR_ERR(ref),
 				     "failed to get ref clock\n");
 
-	aux = devm_clk_get(dev, "aux");
-	if (IS_ERR(aux))
-		return dev_err_probe(dev, PTR_ERR(aux),
+	host->aux = devm_clk_get(dev, "aux");
+	if (IS_ERR(host->aux))
+		return dev_err_probe(dev, PTR_ERR(host->aux),
 				     "failed to get aux clock\n");
 
 	ret = ufs_dwc_google_init_mphy(dev);
@@ -168,10 +201,6 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	/* Let the reference clock stabilize before deasserting reset. */
 	usleep_range(300, 310);
 
-	ret = ufs_dwc_google_enable_clk(dev, aux);
-	if (ret)
-		return dev_err_probe(dev, ret, "failed to enable aux clock\n");
-
 	/*
 	 * Keep the UFS power domain on across runtime and system sleep so
 	 * bootloader M-PHY initialization is retained (M-PHY init is not
@@ -190,7 +219,17 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 				     "failed to register genpd notifier\n");
 	}
 
+	ret = ufs_dwc_google_enable_aux(host);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable aux clock\n");
+
+	ret = devm_add_action_or_reset(dev, ufs_dwc_google_disable_aux_action,
+				       host);
+	if (ret)
+		return ret;
+
 	ufshcd_set_variant(hba, host);
+	hba->caps |= UFSHCD_CAP_RPM_AUTOSUSPEND;
 	hba->quirks |= UFSHCD_QUIRK_SET_IID_TO_ONE |
 		       UFSHCD_QUIRK_AH8_BREAKS_DME |
 		       UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT;
@@ -381,8 +420,29 @@ static void ufs_dwc_google_hibern8_notify(struct ufs_hba *hba,
 		ufs_dwc_google_ah8_unpause(hba, true);
 }
 
+static int ufs_dwc_google_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
+				  enum ufs_notify_change_status status)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	if (status != POST_CHANGE)
+		return 0;
+
+	if (ufshcd_is_link_off(hba))
+		gpiod_set_value_cansleep(host->reset, 1);
+
+	return 0;
+}
+
 static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 {
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	int ret;
+
+	ret = ufs_dwc_google_enable_aux(host);
+	if (ret)
+		return ret;
+
 	/*
 	 * If an earlier resume rollback failed to re-enter Hibern8 after
 	 * PRE_CHANGE paused Auto-Hibern8, the link is already active and no
@@ -434,6 +494,7 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.negotiate_pwr_mode	= ufs_dwc_google_negotiate_pwr_mode,
 	.pwr_change_notify	= ufs_dwc_google_pwr_change_notify,
 	.hibern8_notify		= ufs_dwc_google_hibern8_notify,
+	.suspend		= ufs_dwc_google_suspend,
 	.resume			= ufs_dwc_google_resume,
 	.device_reset		= ufs_dwc_google_device_reset,
 	.mcq_config_resource	= ufs_dwc_google_mcq_config_resource,
@@ -445,9 +506,87 @@ static int ufs_dwc_google_probe(struct platform_device *pdev)
 	return ufshcd_pltfrm_init(pdev, &ufs_dwc_google_hba_vops);
 }
 
+static void ufs_dwc_google_shutdown(struct platform_device *pdev)
+{
+	struct ufs_hba *hba = platform_get_drvdata(pdev);
+	struct ufs_dwc_google_host *host;
+
+	host = ufshcd_get_variant(hba);
+
+	if (ufshcd_is_link_off(hba) && !hba->is_irq_enabled)
+		ufs_dwc_google_disable_aux(host);
+}
+
+static int ufs_dwc_google_pm_suspend(struct device *dev,
+				     int (*suspend_fn)(struct device *dev))
+{
+	struct ufs_hba *hba = dev_get_drvdata(dev);
+	struct ufs_dwc_google_host *host;
+	int ret;
+
+	host = ufshcd_get_variant(hba);
+
+	ret = suspend_fn(dev);
+	if (ret)
+		return ret;
+
+	if (!ufshcd_is_link_active(hba))
+		ufs_dwc_google_disable_aux(host);
+
+	return 0;
+}
+
+static int ufs_dwc_google_pm_resume(struct device *dev,
+				    int (*resume_fn)(struct device *dev))
+{
+	struct ufs_hba *hba = dev_get_drvdata(dev);
+	struct ufs_dwc_google_host *host;
+	int ret;
+
+	host = ufshcd_get_variant(hba);
+
+	ret = ufs_dwc_google_enable_aux(host);
+	if (ret)
+		return ret;
+
+	ret = resume_fn(dev);
+	if (ret && !ufshcd_is_link_active(hba))
+		ufs_dwc_google_disable_aux(host);
+
+	return ret;
+}
+
+static int ufs_dwc_google_system_suspend(struct device *dev)
+{
+	if (pm_runtime_suspended(dev))
+		return ufshcd_system_suspend(dev);
+
+	return ufs_dwc_google_pm_suspend(dev, ufshcd_system_suspend);
+}
+
+static int ufs_dwc_google_system_resume(struct device *dev)
+{
+	if (pm_runtime_suspended(dev))
+		return ufshcd_system_resume(dev);
+
+	return ufs_dwc_google_pm_resume(dev, ufshcd_system_resume);
+}
+
+static int ufs_dwc_google_runtime_suspend(struct device *dev)
+{
+	return ufs_dwc_google_pm_suspend(dev, ufshcd_runtime_suspend);
+}
+
+static int ufs_dwc_google_runtime_resume(struct device *dev)
+{
+	return ufs_dwc_google_pm_resume(dev, ufshcd_runtime_resume);
+}
+
 static const struct dev_pm_ops ufs_dwc_google_pm_ops = {
-	SYSTEM_SLEEP_PM_OPS(ufshcd_system_suspend, ufshcd_system_resume)
-	RUNTIME_PM_OPS(ufshcd_runtime_suspend, ufshcd_runtime_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(ufs_dwc_google_system_suspend,
+			    ufs_dwc_google_system_resume)
+	RUNTIME_PM_OPS(ufs_dwc_google_runtime_suspend,
+		       ufs_dwc_google_runtime_resume, NULL)
 	.prepare	= pm_sleep_ptr(ufshcd_suspend_prepare),
 	.complete	= pm_sleep_ptr(ufshcd_resume_complete),
 };
@@ -459,9 +598,10 @@ static const struct of_device_id ufs_dwc_google_of_match[] = {
 MODULE_DEVICE_TABLE(of, ufs_dwc_google_of_match);
 
 static struct platform_driver ufs_dwc_google_driver = {
-	.probe	= ufs_dwc_google_probe,
-	.remove	= ufshcd_pltfrm_remove,
-	.driver	= {
+	.probe		= ufs_dwc_google_probe,
+	.remove		= ufshcd_pltfrm_remove,
+	.shutdown	= ufs_dwc_google_shutdown,
+	.driver		= {
 		.name		= "ufs-dwc-google",
 		.pm		= pm_ptr(&ufs_dwc_google_pm_ops),
 		.of_match_table	= ufs_dwc_google_of_match,

-- 
2.98.0.rc2.307.g244b56dba8-goog

