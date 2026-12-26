Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273176;
	b=UBT9iC+gA5hmLoh7QOP/1uOk+wIaKTQfPArBvDcly9Y5Z8KacVC7vpxQZR3xD/zaxZg5
	 rskpbTmY9JJJBjq8Q2vzM/Mtl/gc9BHTyy4d9TFd3UfKMq5BqtBHyWeJZmH65yFTDfGhC
	 9Zr4o2PEBu1hzaXbQ1LCEVHiPmGmW6geg+qd1O9uzk0D7VwhrRC86JpYyRsetc7fr4zuC
	 T9XC3jRrMPKnVKmtkiR+3izPOOndMHb6THtEOnsBfWK6svs0C27y2aNxdxAkV/nCLBumH
	 NNHWlwB7G6feJUvvqhPGXf+fKWGJ6dNjD8SX9F+EB7Awmt88gL6NDTeryH4gHu/NXtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PpXpBr1o0mUI+Mk4SqXyjYmJV6hPomSaSuhtYAGc5go=;
	b=PjD3xwjc2ngV0q1y3A84vj7to2JWkWzaKpKM8XySo9eAI53rRuVab/Q2ZwWX2BD6zfYQ
	 uTgqi/lzU+cjNftqAp3gXMvvuYjUqHjPBbneuAdSZfpUE5B8icpGO/GkVXD6tQRgFpXhO
	 +NNxGOtNWr5EP99vZrKK7fYmZ2QCWAgnZckcyEzYRYHKClJopwqdeR9hTEEMerTOolqU+
	 1lzr30J2wb6ovqQQJllEyr5TptQgWtpDtl5EO9fX3WZphfAxxZA6UhXSyzE2LlVO1rKeV
	 Kjw5FdGLK3MQBDfMXjetYEZmAIDlc+t6nag0gXbtozGfQ48t2WsOFO1zfAAtkf66O9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=INVlZkIq;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CDB606A31F
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74CDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=INVlZkIq
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso764132a12.3
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273174; x=1798877974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PpXpBr1o0mUI+Mk4SqXyjYmJV6hPomSaSuhtYAGc5go=;
        b=INVlZkIqvrfHcEVrurqwnM7UfdDl5YqINM0mMjSpvgw03fvPseKUQge5Sk2vQHZHXH
         QMWZxnIQpZ2MRk0P3r2iS1PtzT7/XSxbtlsU8R62dIWVWIQgPk55LzptVyePhnPOJiK8
         wTxpgzDnh6m0rxTPnW1y0R6J9NQ7e6vOv/yYLofB73fBAUueydOs8SSknnmv2ZyeWHXA
         GwoQOIAiKFo3hWttv+nHhh7aPytTndT+kPqAGevPkEwCaupo/c/fdcNTklxLh6Ks8XDj
         /5jy4TbiyWZndA8J991DWXjwk7m9u0scIXUjkjtfU2oxtM8VOf2Q56G91D/pMZC/ac/L
         Gzsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273174; x=1798877974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PpXpBr1o0mUI+Mk4SqXyjYmJV6hPomSaSuhtYAGc5go=;
        b=Zmu3O5a/4TNfwWm9FLNbRKEFmttegriMBvUlfoJY4Y5vErhJTdndJ9Amn8DNwqud4l
         iy3f46miknFWmCAmxB2ZHA14t3xPiqtcWJ+iXLXD+Q3neMcaIQfCutlYQHXD2FE4yUsV
         LpQtPfKsbKDjbHZlDsajovYGzH36jo0uzk4NzrmYe4GLtHzoC+keKUtO1pUfHYXE2e1g
         kSm4k8F98vRLzY5MQ1BQ+q6m3uhrldmjrugQ2eszL3Sns6fZTp5KxU6tSP/P6VpsArXm
         jrMDOpfWpI5cM12mowf7D7NIIDquA1G54oowi/HmacRKIavx52jrJCDR/xUAtWZpU1DV
         m8pQ==
X-Forwarded-Encrypted: i=1; AL+hErGFQcYEmOaS/6YrCbHXZbF7AFWBr4BvyvBr69MfUDWf8MBtnsX+7rPlvq0kQkWvHkq2e/J3Vp/XFMl0@vger.kernel.org
X-Gm-Message-State: AB4q+uH045+I4HacS2d3/ES0cHq5IBZMRgWaUhuGs674jYnMZIa5ZXt1
	awS55FbueUysuIKtfJFKGGRIIBejU9d/yfkbOuBD3F/VU4TfoHrqtB7qcMIcqCJmoQK1ZmsVOOX
	v7HcFGQc=
X-Gm-Gg: AZFdTZdiPtjbDPJaFeH4svFJwZwcbosKz4Qqw+3wCGit8slxWbVxenVUPespskklSF6
	H2rOURLf5jUAL8AOpguEtwn7MKzxsfk/TbPtAmN6R08D5I2qL7UML70X/vRBH/QMMeKryH1olrm
	bs6O+CvSISpOOI2OF/AAiBqHhWWVYMWmLVrNVDPDVrGokrQtaPRdzqyRBZZyGXL+8b78f4zyIhw
	qmQAGz3FrjB3aBLqQ1aunaHYBKy4SzPKUVjov/LOB8YraeQAW29Ewx7xJR9nNwQTHwmYIuLjC9L
	0jkChuGAVyEn5uPDMTdCVO2VX74ZeXvQcnItDP0JfG+PUthfl2QgIcuG7vk8nonOtvxK0/b4rOQ
	+VvGNeUJEf58D1SynSY77egYbezwNc9Tf2RA9rEwkgybjq/TvoAE0eAuKCBd9G5PVTxYHLLrdBC
	yuVr6CekvuNvTup6aXXU/3DtQ/c7NIugj6wD0sftPN/d0aWQ9sKrdKwCsC8gKCgXqFr/CnD8g7c
	Q0FHJXyoZNOycbrqMivVqLQMc8b3r0IIibU+dKgLLmODRmUxRzCPw1BOfsKQtaID9mTg8YXzZ+4
	p8PX59WHv8ekRii/nzrSQgo7S6u/HEgP46Vi1vlQqNJ2KdN6/1Oomu83u4Qvy90NiTLIyO9sUY7
	O6zomxtEFicx5aPXWouwtLAXHiQh0ENFYfT1E7eaIzsugjis8db/FpmPyP9xd
X-Received: by 2002:a05:6402:2410:b0:6d1:c8a5:cad1 with SMTP id 4fb4d7f45d1cf-6d2ffda14e8mr7304149a12.26.1798273173973;
        Sat, 26 Dec 2026 00:19:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:12 +0000
Subject: [PATCH 14/15] scsi: ufs: dwc-google: enable per-queue MCQ IRQs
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
Message-Id: <20261226-blazer-ufs-v1-14-b40144510d55@linaro.org>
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

Enable per-queue MCQ completion interrupts on Tensor G5 so completions
are handled per hardware queue on the submitting CPUs instead of
scanning every non-poll queue on the single main UFSHCI interrupt line.

This Synopsys DesignWare UFSHC revision does not support MSI-based ESI.
Instead, Tensor G5 routes 16 dedicated level-high interrupts from MCQ
interrupt aggregation groups 0 through 15 to the GIC. The number of
hardware queues is only known once MCQ is set up, and the blk-mq queue
map only once the SCSI host has been added, which happens before the
core calls vops->config_esi.

Implement vops->config_esi to request one named "mcq-iag<N>" interrupt
per non-poll hardware queue on first entry (after hba->uhq and MCQ DMA
rings are allocated, so devres frees them in reverse order) and set
UFSHCD_QUIRK_MCQ_BROKEN_INTR so the core keeps CQES and IAGES masked on
the main interrupt.

Bind each completion queue to its aggregation group through REG_CQCFG
and ufshcd_mcq_write_mcqiacr() (threshold 1), and on first use steer
each interrupt to the online CPUs blk-mq maps to its queue. If the
device tree supplies fewer interrupts than there are queues, or
requesting them fails, keep using the main interrupt.

Implement vops->mcq_set_irq_state so the core enables the per-queue
interrupts only after ufshcd_mcq_make_queues_operational() and disables
and synchronizes them in ufshcd_hba_stop() and probe teardown. Track
operational state under cq_irq_lock so PM suspend, resume, and shutdown
never re-enable per-queue interrupts while the controller is stopped.

In the per-queue handler, when CQIS is zero and INT_AGGR_STATUS_BIT is
set, reset MCQIACR and poll the completion queue so a level-high
aggregation line cannot stay asserted and no completion arriving between
CQIS read and MCQIACR reset is lost.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 306 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 301 insertions(+), 5 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index f43fb779b6c0..f706427fa373 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -9,17 +9,23 @@
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/blk-mq.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/compiler.h>
+#include <linux/cpumask.h>
 #include <linux/delay.h>
 #include <linux/dev_printk.h>
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/errno.h>
+#include <linux/gfp_types.h>
 #include <linux/gpio/consumer.h>
+#include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/kconfig.h>
+#include <linux/lockdep.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/notifier.h>
@@ -29,8 +35,11 @@
 #include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
+#include <linux/sprintf.h>
 #include <linux/types.h>
 
+#include <scsi/scsi_host.h>
+
 #include <ufs/ufshcd.h>
 #include <ufs/ufshci.h>
 #include <ufs/unipro.h>
@@ -58,12 +67,33 @@
 #define MCQ_CQD_STRIDE			0x8
 #define MCQ_CQIS_STRIDE			0xc
 
+#define UFS_DWC_GOOGLE_MCQIACR_CONFIG	(INT_AGGR_ENABLE | \
+					 INT_AGGR_PARAM_WRITE | \
+					 INT_AGGR_COUNTER_AND_TIMER_RESET | \
+					 INT_AGGR_COUNTER_THLD_VAL(1))
+#define UFS_DWC_GOOGLE_MCQIACR_RESET	(INT_AGGR_ENABLE | \
+					 INT_AGGR_COUNTER_AND_TIMER_RESET)
+
+struct ufs_dwc_google_cq_irq {
+	struct ufs_hba *hba;
+	const char *name;
+	int irq;
+	unsigned int qid;
+};
+
 struct ufs_dwc_google_host {
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
 	struct clk *aux;
 	struct notifier_block genpd_nb;
+	struct mutex cq_irq_lock;	/* serializes CQ IRQ enable/disable */
+	struct ufs_dwc_google_cq_irq *cq_irqs;
+	unsigned int nr_cq_irqs;
 	bool aux_enabled;
+	bool cq_irqs_probed;
+	bool cq_irqs_affinity_set;
+	bool mcq_active;		/* protected by cq_irq_lock */
+	bool cq_irqs_enabled;		/* protected by cq_irq_lock */
 	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
@@ -127,6 +157,45 @@ static void ufs_dwc_google_disable_aux_action(void *host)
 	ufs_dwc_google_disable_aux(host);
 }
 
+static void ufs_dwc_google_set_cq_irqs(struct ufs_dwc_google_host *host,
+				       bool enable)
+{
+	unsigned int i;
+
+	lockdep_assert_held(&host->cq_irq_lock);
+
+	if (!host->nr_cq_irqs || host->cq_irqs_enabled == enable)
+		return;
+
+	for (i = 0; i < host->nr_cq_irqs; i++) {
+		if (enable)
+			enable_irq(host->cq_irqs[i].irq);
+		else
+			disable_irq(host->cq_irqs[i].irq);
+	}
+
+	host->cq_irqs_enabled = enable;
+}
+
+static void ufs_dwc_google_enable_cq_irqs(struct ufs_dwc_google_host *host,
+					  bool enable)
+{
+	guard(mutex)(&host->cq_irq_lock);
+	if (enable && !host->mcq_active)
+		return;
+
+	ufs_dwc_google_set_cq_irqs(host, enable);
+}
+
+static void ufs_dwc_google_mcq_set_irq_state(struct ufs_hba *hba, bool enable)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	guard(mutex)(&host->cq_irq_lock);
+	host->mcq_active = enable;
+	ufs_dwc_google_set_cq_irqs(host, enable);
+}
+
 static int ufs_dwc_google_init_mphy(struct device *dev)
 {
 	static const char * const supplies[] = { "vdd-mphy", "vddh-mphy" };
@@ -166,10 +235,19 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	if (!host)
 		return -ENOMEM;
 
+	ret = devm_mutex_init(dev, &host->cq_irq_lock);
+	if (ret)
+		return ret;
+
 	host->top_mmio = devm_platform_ioremap_resource_byname(pdev, "top");
 	if (IS_ERR(host->top_mmio))
 		return PTR_ERR(host->top_mmio);
 
+	/* The per-queue interrupts are requested once MCQ is set up. */
+	ret = platform_irq_count(pdev);
+	if (ret == -EPROBE_DEFER)
+		return ret;
+
 	host->reset = devm_gpiod_get(dev, "reset", GPIOD_ASIS);
 	if (IS_ERR(host->reset))
 		return dev_err_probe(dev, PTR_ERR(host->reset),
@@ -241,6 +319,7 @@ static void ufs_dwc_google_exit(struct ufs_hba *hba)
 {
 	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
 
+	ufs_dwc_google_enable_cq_irqs(host, false);
 	gpiod_set_value_cansleep(host->reset, 1);
 }
 
@@ -443,6 +522,8 @@ static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	if (ret)
 		return ret;
 
+	ufs_dwc_google_enable_cq_irqs(host, true);
+
 	/*
 	 * If an earlier resume rollback failed to re-enter Hibern8 after
 	 * PRE_CHANGE paused Auto-Hibern8, the link is already active and no
@@ -454,6 +535,125 @@ static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	return 0;
 }
 
+static irqreturn_t ufs_dwc_google_mcq_intr(int irq, void *data)
+{
+	struct ufs_dwc_google_cq_irq *cq_irq = data;
+	struct ufs_hba *hba = cq_irq->hba;
+	unsigned int qid = cq_irq->qid;
+	u32 events;
+
+	events = ufshcd_mcq_read_cqis(hba, qid);
+	if (!events) {
+		if (ufshcd_mcq_read_mcqiacr(hba, qid) & INT_AGGR_STATUS_BIT) {
+			ufshcd_mcq_write_mcqiacr(hba,
+						 UFS_DWC_GOOGLE_MCQIACR_RESET,
+						 qid);
+			ufshcd_mcq_poll_cqe_lock(hba, &hba->uhq[qid]);
+			return IRQ_HANDLED;
+		}
+		return IRQ_NONE;
+	}
+
+	ufshcd_mcq_write_cqis(hba, events, qid);
+	ufshcd_mcq_write_mcqiacr(hba, UFS_DWC_GOOGLE_MCQIACR_RESET, qid);
+
+	if (events & UFSHCD_MCQ_CQIS_TAIL_ENT_PUSH_STS)
+		ufshcd_mcq_poll_cqe_lock(hba, &hba->uhq[qid]);
+
+	return IRQ_HANDLED;
+}
+
+/*
+ * Request one interrupt per non-poll MCQ completion queue using the
+ * "mcq-iag<N>" interrupt names wired to MCQ interrupt aggregation groups
+ * 0..N-1. Keep them disabled until the core calls .mcq_set_irq_state() after
+ * making the queues operational. Without enough interrupts, fall back to the
+ * main interrupt.
+ */
+static void ufs_dwc_google_request_cq_irqs(struct ufs_hba *hba)
+{
+	struct platform_device *pdev = to_platform_device(hba->dev);
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	struct ufs_dwc_google_cq_irq *cq_irqs;
+	struct device *dev = hba->dev;
+	unsigned int nr_irqs, i;
+	int nr_avail, ret;
+	char *name;
+
+	nr_irqs = hba->nr_hw_queues - hba->nr_queues[HCTX_TYPE_POLL];
+	if (!nr_irqs)
+		return;
+
+	nr_avail = platform_irq_count(pdev) - 1;
+	if (nr_avail <= 0)
+		return;
+
+	if (nr_irqs > FIELD_MAX(CQCFG_IAG_MASK) + 1) {
+		dev_warn(dev, "%u queues exceed %lu MCQ IAGs, using single interrupt\n",
+			 nr_irqs, FIELD_MAX(CQCFG_IAG_MASK) + 1);
+		return;
+	}
+
+	if (nr_avail < nr_irqs) {
+		dev_warn(dev, "%u queues but %d MCQ interrupts, using single interrupt\n",
+			 nr_irqs, nr_avail);
+		return;
+	}
+
+	cq_irqs = devm_kzalloc_objs(dev, *cq_irqs, nr_irqs);
+	if (!cq_irqs)
+		return;
+
+	for (i = 0; i < nr_irqs; i++) {
+		char irq_name[20];
+
+		snprintf(irq_name, sizeof(irq_name), "mcq-iag%u", i);
+		cq_irqs[i].hba = hba;
+		cq_irqs[i].qid = i;
+		cq_irqs[i].irq = platform_get_irq_byname(pdev, irq_name);
+		if (cq_irqs[i].irq < 0) {
+			ret = cq_irqs[i].irq;
+			goto err;
+		}
+
+		name = devm_kasprintf(dev, GFP_KERNEL, "%s-cq%u",
+				      dev_name(dev), i);
+		if (!name) {
+			ret = -ENOMEM;
+			goto err;
+		}
+		cq_irqs[i].name = name;
+
+		ret = devm_request_irq(dev, cq_irqs[i].irq,
+				       ufs_dwc_google_mcq_intr, IRQF_NO_AUTOEN,
+				       name, &cq_irqs[i]);
+		if (ret) {
+			devm_kfree(dev, name);
+			goto err;
+		}
+	}
+
+	host->cq_irqs = cq_irqs;
+	host->nr_cq_irqs = nr_irqs;
+
+	/*
+	 * Completions are signalled on the per-queue interrupts only, so keep
+	 * CQES and IAGES masked on the main interrupt.
+	 */
+	hba->quirks |= UFSHCD_QUIRK_MCQ_BROKEN_INTR;
+
+	return;
+
+err:
+	while (i--) {
+		devm_free_irq(dev, cq_irqs[i].irq, &cq_irqs[i]);
+		devm_kfree(dev, cq_irqs[i].name);
+	}
+	devm_kfree(dev, cq_irqs);
+	dev_warn(dev, "failed to request MCQ interrupts (%d), using single interrupt\n",
+		 ret);
+}
+
 static int ufs_dwc_google_mcq_config_resource(struct ufs_hba *hba)
 {
 	hba->mcq_base = hba->mmio_base + ufshcd_mcq_queue_cfg_addr(hba);
@@ -485,6 +685,90 @@ static int ufs_dwc_google_op_runtime_config(struct ufs_hba *hba)
 	return 0;
 }
 
+/*
+ * Steer each per-queue interrupt to the CPUs that blk-mq maps to its hardware
+ * queue, so that completions are handled on the submitting CPUs.
+ */
+static void ufs_dwc_google_set_cq_irq_affinity(struct ufs_hba *hba)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	struct blk_mq_tag_set *tag_set = &hba->host->tag_set;
+	const struct blk_mq_queue_map *map;
+	unsigned int i, type, cpu;
+	cpumask_var_t mask;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_SMP))
+		return;
+
+	if (!zalloc_cpumask_var(&mask, GFP_KERNEL))
+		return;
+
+	for (i = 0; i < host->nr_cq_irqs; i++) {
+		cpumask_clear(mask);
+		for (type = 0; type < tag_set->nr_maps; type++) {
+			map = &tag_set->map[type];
+			if (type == HCTX_TYPE_POLL || !map->nr_queues)
+				continue;
+
+			for_each_possible_cpu(cpu)
+				if (map->mq_map[cpu] == i)
+					cpumask_set_cpu(cpu, mask);
+		}
+
+		cpumask_and(mask, mask, cpu_online_mask);
+		if (cpumask_empty(mask))
+			continue;
+
+		ret = irq_set_affinity(host->cq_irqs[i].irq, mask);
+		if (ret)
+			dev_warn(hba->dev, "failed to set CQ%u IRQ affinity (%d)\n",
+				 i, ret);
+	}
+
+	free_cpumask_var(mask);
+}
+
+static int ufs_dwc_google_config_esi(struct ufs_hba *hba)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	unsigned int i;
+
+	/*
+	 * Request the per-queue IRQs here rather than in mcq_config_resource()
+	 * so devres frees them before hba->uhq and MCQ DMA memory, and so an
+	 * SDB fallback never leaves unused IRQs registered.
+	 */
+	if (!host->cq_irqs_probed) {
+		ufs_dwc_google_request_cq_irqs(hba);
+		host->cq_irqs_probed = true;
+	}
+
+	if (!host->nr_cq_irqs)
+		return -EOPNOTSUPP;
+
+	ufs_dwc_google_mcq_set_irq_state(hba, false);
+
+	for (i = 0; i < host->nr_cq_irqs; i++) {
+		u32 events = ufshcd_mcq_read_cqis(hba, i);
+
+		if (events)
+			ufshcd_mcq_write_cqis(hba, events, i);
+
+		ufsmcq_writel(hba, CQCFG_IAGVLD | FIELD_PREP(CQCFG_IAG_MASK, i),
+			      ufshcd_mcq_cfg_offset(REG_CQCFG, i));
+		ufshcd_mcq_write_mcqiacr(hba, UFS_DWC_GOOGLE_MCQIACR_CONFIG, i);
+	}
+
+	/* The blk-mq queue map is known now. This also runs after host reset. */
+	if (!host->cq_irqs_affinity_set) {
+		ufs_dwc_google_set_cq_irq_affinity(hba);
+		host->cq_irqs_affinity_set = true;
+	}
+
+	return 0;
+}
+
 static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.name			= "ufs-dwc-google",
 	.init			= ufs_dwc_google_init,
@@ -499,6 +783,8 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.device_reset		= ufs_dwc_google_device_reset,
 	.mcq_config_resource	= ufs_dwc_google_mcq_config_resource,
 	.op_runtime_config	= ufs_dwc_google_op_runtime_config,
+	.config_esi		= ufs_dwc_google_config_esi,
+	.mcq_set_irq_state	= ufs_dwc_google_mcq_set_irq_state,
 };
 
 static int ufs_dwc_google_probe(struct platform_device *pdev)
@@ -513,8 +799,10 @@ static void ufs_dwc_google_shutdown(struct platform_device *pdev)
 
 	host = ufshcd_get_variant(hba);
 
-	if (ufshcd_is_link_off(hba) && !hba->is_irq_enabled)
+	if (ufshcd_is_link_off(hba) && !hba->is_irq_enabled) {
+		ufs_dwc_google_enable_cq_irqs(host, false);
 		ufs_dwc_google_disable_aux(host);
+	}
 }
 
 static int ufs_dwc_google_pm_suspend(struct device *dev,
@@ -525,10 +813,13 @@ static int ufs_dwc_google_pm_suspend(struct device *dev,
 	int ret;
 
 	host = ufshcd_get_variant(hba);
+	ufs_dwc_google_enable_cq_irqs(host, false);
 
 	ret = suspend_fn(dev);
-	if (ret)
+	if (ret) {
+		ufs_dwc_google_enable_cq_irqs(host, true);
 		return ret;
+	}
 
 	if (!ufshcd_is_link_active(hba))
 		ufs_dwc_google_disable_aux(host);
@@ -550,10 +841,15 @@ static int ufs_dwc_google_pm_resume(struct device *dev,
 		return ret;
 
 	ret = resume_fn(dev);
-	if (ret && !ufshcd_is_link_active(hba))
-		ufs_dwc_google_disable_aux(host);
+	if (ret) {
+		if (!ufshcd_is_link_active(hba))
+			ufs_dwc_google_disable_aux(host);
+		return ret;
+	}
+
+	ufs_dwc_google_enable_cq_irqs(host, true);
 
-	return ret;
+	return 0;
 }
 
 static int ufs_dwc_google_system_suspend(struct device *dev)

-- 
2.98.0.rc2.307.g244b56dba8-goog

