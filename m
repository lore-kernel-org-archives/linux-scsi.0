Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283539;
	b=X8MthQRp510gdmFuSDSuG6CXgfO3tTdxMviOSXs/mCwVrJ1mQzjHe9GpbdZweYgVxp2b
	 6yTCGDHg4CvqCbJkJ1/FPBDO1D6FFe8YioB9BDl892rgyc6TFvubx8tvPoiobAEUm9Zyi
	 MfLTsqDGwyB+Gkr42BJlx12PZGaI+NUshcOpnVK4B2tERjB13KJMVmYC+ps8yElRQjbAw
	 u2aqgcB5RuJuuW48cWBJABg92lVlcYGji9hobxEQjVdukM+hohzn9+Z2HchU7pL3hjMxA
	 zHPKxzu/1ojToeZ9/2N90PN7e1Opor4fBrKPXzYbI1gJKAtq4+ceBaav7qYJG3u5sxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XqR2okn8rdVYP8Isd2C4zXqlf9x0oDXaAwJH4YGLxbI=;
	b=wfg5GgRuKH4/n5NGFGI5xbcelC87OQJDSbDRr1TesCWlKdXXZHvrogV+HdxSM1QCx+Ft
	 /bVjcwkLpGSHmxe1ahFVDIiFly2epoi1NtYztgjM+pfDTITWQ/HoS27nmHyBp9py5NeI5
	 etz9ajHeGnpV8mF3h1BZiRs+YHN3eRwtqMBSDwapDbof+cqfK6Rjn0tmNNepsr75uJ7H0
	 foRKLjEoBvBiwDbznA57lRc0hE9saZGBj7y7eggMygIuOKZcWG51Bb1lAxN2b6krFEYa+
	 yDinYp/qllkQ6azg20T0mafx1OS+lSinC+lwR/u5Lwx3XILoMCAKxUayPmdla+srnfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="YaucmJ/D";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB442606A322
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 21:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB442606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YaucmJ/D
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso6262448eec.1
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 13:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797283538; x=1797888338; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqR2okn8rdVYP8Isd2C4zXqlf9x0oDXaAwJH4YGLxbI=;
        b=YaucmJ/DgJ8Wb9ahF6c3MWheVYFNjyZ3zl9LfPSUVLLgbYienNGlEUr21QN6Xw8GdB
         OyMN5pjA5U0+cjp6rGuKWuj4AUyubIkXkMoXmgHK1/jQ/RQBKB7cJ50N8YLH05H30Re1
         ROWGGmA82/ZQ3wBxNpuJZNVFnpC7ag+iQyVM4Lq5WoSx3SjVVA1Yfkb6zVnYStahPLD6
         Uhh8tuU0q7oaIkNjsRJ+cuiJ8Bipbr6JOmK7NeoeJALrnzZ5TPIBsnSGq8RO2p+lkhNK
         kq8F5vl7SM8wiL6E6I2iL2fjm3YEVyHhheUooWPQN4yw+2uotgg0UYFlq1VbJxaZyX3o
         9a+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283538; x=1797888338;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XqR2okn8rdVYP8Isd2C4zXqlf9x0oDXaAwJH4YGLxbI=;
        b=tLutAvhzH/nu/QbcMsNDB5cUK4dJEFLOPRPNbnADFPzfHS93FT07OrC+yMR/3YimY6
         8yzhcgxFapCHw5/3xKzIVYJ+880HQkkTgjrckCE98Utd4WtGMij6KQUWeIiB3BBzhQcO
         WYSpGjg39R4iF/pRKvuXOmr2Kig4Bz5vymnCHHnwuAF5M4FrvyxGoBDiFcKeHmIYizie
         wUDFnDYkAkUqDsWoxSwejOiwvs1olWGo92TzPwnIUMqOvM5eWcIYGPYGe5+RO+KP2koR
         gMy1VHBHUl34U2+SRpgKG7ZIkulI91YSGA60PipGG96DAW7SxPlachOD3ybqisZ6fiCJ
         Pd9A==
X-Forwarded-Encrypted: i=1; AL+hErG7EyLim+hGcvnrlE+klUs8f9fhmk0JSaqZmq6K/u+Iq+p3byPHZH3uH3OZA3OIyDjM8Kyf8ofXYHea@vger.kernel.org
X-Gm-Message-State: AB4q+uEn80jpg2zlLzEWWfPaLHpBoZwcY9k/cW51daKsEIXiqX8L1ziA
	AuiLpfSxsfW7vMcjszoLkj3CpLvoCTovtl1k/aAsDve+i46nBSROzM1FCUkEWPHaQHxnp3XO1zD
	tWJYNu9F6mA==
X-Received: from dlgr13-n1.prod.google.com ([2002:a05:701a:698d:10b0:1b5:717d:2654])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:5f16:b0:389:a95f:28ed
 with SMTP id 5a478bee46e88-389f6393dbdmr10225631eec.11.1797283537634; Mon, 14
 Dec 2026 13:25:37 -0800 (PST)
Date: Mon, 14 Dec 2026 13:25:17 -0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214212518.1633800-1-irogers@google.com>
Subject: [PATCH] scsi: hisi_sas: Move ITCT clear completion into struct hisi_hba
From: Ian Rogers <irogers@google.com>
To: Xingui Yang <yangxingui@huawei.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: John Garry <john.garry@linux.dev>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

clear_itct_v2_hw() and clear_itct_v3_hw() declare a completion on the
stack with DECLARE_COMPLETION_ONSTACK(completion) and store its address
in the persistent `sas_dev->completion` pointer without ever clearing
it. If wait_for_completion_timeout() times out and returns -ETIMEDOUT
(or if a spurious/late ENT_INT_SRC3_ITC_INT interrupt arrives after
clear_itct_v{2,3}_hw() returns), fatal_axi_int_v{2,3}_hw() invokes
complete(sas_dev->completion) from hardirq context on a freed stack
frame (or on NULL before the first clear_itct call), corrupting kernel
stack memory.

Hardware has a single ITCT_CLR register and ENT_INT_SRC3_ITC_INT bit per
HBA, and the sole caller hisi_sas_dev_gone() already serializes
clear_itct() under `hisi_hba->sem`. Replace the per-device `completion`
pointer with `itct_clr_lock`, `itct_clr_comp`, and `itct_clr_active` in
`struct hisi_hba`, initialized in hisi_sas_alloc() before IRQs are
requested. Guard ENT_INT_SRC3_ITC_INT_MSK checking/clearing,
reinit_completion(), `itct_clr_active`, ITCT_CLR writes, and hardirq
complete() with `itct_clr_lock`, clearing non-ITC bits in ENT_INT_SRC3
beforehand and restoring ENT_INT_SRC_MSK3 inside `itct_clr_lock` before
complete() so back-to-back clears cannot lose their ITC interrupt and
stale ITC samples cannot cancel or complete a subsequent clear_itct().
On timeout, clear `itct_clr_active`, ITCT_CLR, and any pending ITC
interrupt bit and synchronize the fatal AXI IRQ before returning
-ETIMEDOUT.

Fixes: 640acc9a9693 ("scsi: hisi_sas: service interrupt ITCT_CLR interrupt in v2 hw")
Fixes: 13cd5ed612da ("scsi: hisi_sas: fix a bug when free device for v3 hw")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Wdangling-pointer=2) on clear_itct_v2_hw() during an
x86_64 allyesconfig build, and inspection revealed the identical bug in
clear_itct_v3_hw(); Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit harness
with RAM-backed MMIO for clear_itct_v{2,3}_hw() and
fatal_axi_int_v{2,3}_hw(): before the patch, both v2 and v3 timed out
leaving sas_dev->completion pointing to a freed stack frame
(object_is_on_stack() == true); after the patch, both clear ITCT_CLR on
timeout, ignore late/spurious ITC interrupts when inactive, and complete
itct_clr_comp cleanly when active with zero KASAN/UBSAN errors.

 drivers/scsi/hisi_sas/hisi_sas.h       |  5 ++-
 drivers/scsi/hisi_sas/hisi_sas_main.c  |  2 +
 drivers/scsi/hisi_sas/hisi_sas_v2_hw.c | 58 ++++++++++++++++++--------
 drivers/scsi/hisi_sas/hisi_sas_v3_hw.c | 54 ++++++++++++++++++------
 4 files changed, 88 insertions(+), 31 deletions(-)

diff --git a/drivers/scsi/hisi_sas/hisi_sas.h b/drivers/scsi/hisi_sas/hisi_sas.h
index d48ba3747b81..3d72abf7dccc 100644
--- a/drivers/scsi/hisi_sas/hisi_sas.h
+++ b/drivers/scsi/hisi_sas/hisi_sas.h
@@ -10,6 +10,7 @@
 #include <linux/acpi.h>
 #include <linux/blk-mq.h>
 #include <linux/clk.h>
+#include <linux/completion.h>
 #include <linux/debugfs.h>
 #include <linux/dmapool.h>
 #include <linux/iopoll.h>
@@ -232,7 +233,6 @@ struct hisi_sas_dq {
 struct hisi_sas_device {
 	struct hisi_hba		*hisi_hba;
 	struct domain_device	*sas_device;
-	struct completion *completion;
 	struct hisi_sas_dq	*dq;
 	struct list_head	list;
 	enum sas_device_type	dev_type;
@@ -423,6 +423,9 @@ struct hisi_hba {
 	int n_phy;
 	spinlock_t lock;
 	struct semaphore sem;
+	spinlock_t itct_clr_lock; /* protects itct_clr_comp and ITCT_CLR */
+	struct completion itct_clr_comp;
+	bool itct_clr_active;
 
 	struct timer_list timer;
 	struct workqueue_struct *wq;
diff --git a/drivers/scsi/hisi_sas/hisi_sas_main.c b/drivers/scsi/hisi_sas/hisi_sas_main.c
index 06455c7a9e2a..e0b9503df3b1 100644
--- a/drivers/scsi/hisi_sas/hisi_sas_main.c
+++ b/drivers/scsi/hisi_sas/hisi_sas_main.c
@@ -2270,6 +2270,8 @@ int hisi_sas_alloc(struct hisi_hba *hisi_hba)
 
 	sema_init(&hisi_hba->sem, 1);
 	spin_lock_init(&hisi_hba->lock);
+	spin_lock_init(&hisi_hba->itct_clr_lock);
+	init_completion(&hisi_hba->itct_clr_comp);
 	for (i = 0; i < hisi_hba->n_phy; i++) {
 		hisi_sas_phy_init(hisi_hba, i);
 		hisi_hba->port[i].port_attached = 0;
diff --git a/drivers/scsi/hisi_sas/hisi_sas_v2_hw.c b/drivers/scsi/hisi_sas/hisi_sas_v2_hw.c
index f16896e962fd..f25f152c3480 100644
--- a/drivers/scsi/hisi_sas/hisi_sas_v2_hw.c
+++ b/drivers/scsi/hisi_sas/hisi_sas_v2_hw.c
@@ -974,26 +974,39 @@ static void setup_itct_v2_hw(struct hisi_hba *hisi_hba,
 static int clear_itct_v2_hw(struct hisi_hba *hisi_hba,
 			    struct hisi_sas_device *sas_dev)
 {
-	DECLARE_COMPLETION_ONSTACK(completion);
 	u64 dev_id = sas_dev->device_id;
 	struct hisi_sas_itct *itct = &hisi_hba->itct[dev_id];
-	u32 reg_val = hisi_sas_read32(hisi_hba, ENT_INT_SRC3);
 	struct device *dev = hisi_hba->dev;
+	unsigned long flags;
+	u32 reg_val;
 	int i;
 
-	sas_dev->completion = &completion;
-
-	/* clear the itct interrupt state */
-	if (ENT_INT_SRC3_ITC_INT_MSK & reg_val)
-		hisi_sas_write32(hisi_hba, ENT_INT_SRC3,
-				 ENT_INT_SRC3_ITC_INT_MSK);
-
 	/* need to set register twice to clear ITCT for v2 hw */
 	for (i = 0; i < 2; i++) {
+		spin_lock_irqsave(&hisi_hba->itct_clr_lock, flags);
+		/* clear the itct interrupt state */
+		reg_val = hisi_sas_read32(hisi_hba, ENT_INT_SRC3);
+		if (ENT_INT_SRC3_ITC_INT_MSK & reg_val)
+			hisi_sas_write32(hisi_hba, ENT_INT_SRC3,
+					 ENT_INT_SRC3_ITC_INT_MSK);
+		reinit_completion(&hisi_hba->itct_clr_comp);
+		hisi_hba->itct_clr_active = true;
 		reg_val = ITCT_CLR_EN_MSK | (dev_id & ITCT_DEV_MSK);
 		hisi_sas_write32(hisi_hba, ITCT_CLR, reg_val);
-		if (!wait_for_completion_timeout(sas_dev->completion,
+		spin_unlock_irqrestore(&hisi_hba->itct_clr_lock, flags);
+
+		if (!wait_for_completion_timeout(&hisi_hba->itct_clr_comp,
 						 HISI_SAS_CLEAR_ITCT_TIMEOUT)) {
+			spin_lock_irqsave(&hisi_hba->itct_clr_lock, flags);
+			hisi_hba->itct_clr_active = false;
+			hisi_sas_write32(hisi_hba, ITCT_CLR, 0);
+			reg_val = hisi_sas_read32(hisi_hba, ENT_INT_SRC3);
+			if (ENT_INT_SRC3_ITC_INT_MSK & reg_val)
+				hisi_sas_write32(hisi_hba, ENT_INT_SRC3,
+						 ENT_INT_SRC3_ITC_INT_MSK);
+			spin_unlock_irqrestore(&hisi_hba->itct_clr_lock, flags);
+			if (hisi_hba->irq_map && hisi_hba->irq_map[82] > 0)
+				synchronize_irq(hisi_hba->irq_map[82]);
 			dev_warn(dev, "failed to clear ITCT\n");
 			return -ETIMEDOUT;
 		}
@@ -3066,6 +3079,8 @@ static irqreturn_t fatal_axi_int_v2_hw(int irq_no, void *p)
 	u32 irq_value, irq_msk, err_value;
 	struct device *dev = hisi_hba->dev;
 	const struct hisi_sas_hw_error *axi_error;
+	bool complete_itct = false;
+	unsigned long flags;
 	int i;
 
 	irq_msk = hisi_sas_read32(hisi_hba, ENT_INT_SRC_MSK3);
@@ -3098,18 +3113,27 @@ static irqreturn_t fatal_axi_int_v2_hw(int irq_no, void *p)
 		}
 	}
 
-	if (irq_value & BIT(ENT_INT_SRC3_ITC_INT_OFF)) {
-		u32 reg_val = hisi_sas_read32(hisi_hba, ITCT_CLR);
-		u32 dev_id = reg_val & ITCT_DEV_MSK;
-		struct hisi_sas_device *sas_dev = &hisi_hba->devices[dev_id];
+	irq_value &= ~ENT_INT_SRC3_ITC_INT_MSK;
+	if (irq_value)
+		hisi_sas_write32(hisi_hba, ENT_INT_SRC3, irq_value);
 
+	spin_lock_irqsave(&hisi_hba->itct_clr_lock, flags);
+	if (!(irq_msk & ENT_INT_SRC3_ITC_INT_MSK) &&
+	    (hisi_sas_read32(hisi_hba, ENT_INT_SRC3) &
+	     ENT_INT_SRC3_ITC_INT_MSK)) {
+		hisi_sas_write32(hisi_hba, ENT_INT_SRC3,
+				 ENT_INT_SRC3_ITC_INT_MSK);
 		hisi_sas_write32(hisi_hba, ITCT_CLR, 0);
 		dev_dbg(dev, "clear ITCT ok\n");
-		complete(sas_dev->completion);
+		if (hisi_hba->itct_clr_active) {
+			hisi_hba->itct_clr_active = false;
+			complete_itct = true;
+		}
 	}
-
-	hisi_sas_write32(hisi_hba, ENT_INT_SRC3, irq_value);
 	hisi_sas_write32(hisi_hba, ENT_INT_SRC_MSK3, irq_msk);
+	if (complete_itct)
+		complete(&hisi_hba->itct_clr_comp);
+	spin_unlock_irqrestore(&hisi_hba->itct_clr_lock, flags);
 
 	return IRQ_HANDLED;
 }
diff --git a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
index 9391d031f5df..3310b938f3e4 100644
--- a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
+++ b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
@@ -927,25 +927,43 @@ static void setup_itct_v3_hw(struct hisi_hba *hisi_hba,
 static int clear_itct_v3_hw(struct hisi_hba *hisi_hba,
 			    struct hisi_sas_device *sas_dev)
 {
-	DECLARE_COMPLETION_ONSTACK(completion);
 	u64 dev_id = sas_dev->device_id;
 	struct hisi_sas_itct *itct = &hisi_hba->itct[dev_id];
-	u32 reg_val = hisi_sas_read32(hisi_hba, ENT_INT_SRC3);
 	struct device *dev = hisi_hba->dev;
+	unsigned long flags;
+	u32 reg_val;
 
-	sas_dev->completion = &completion;
-
+	spin_lock_irqsave(&hisi_hba->itct_clr_lock, flags);
 	/* clear the itct interrupt state */
+	reg_val = hisi_sas_read32(hisi_hba, ENT_INT_SRC3);
 	if (ENT_INT_SRC3_ITC_INT_MSK & reg_val)
 		hisi_sas_write32(hisi_hba, ENT_INT_SRC3,
 				 ENT_INT_SRC3_ITC_INT_MSK);
 
 	/* clear the itct table */
+	reinit_completion(&hisi_hba->itct_clr_comp);
+	hisi_hba->itct_clr_active = true;
 	reg_val = ITCT_CLR_EN_MSK | (dev_id & ITCT_DEV_MSK);
 	hisi_sas_write32(hisi_hba, ITCT_CLR, reg_val);
+	spin_unlock_irqrestore(&hisi_hba->itct_clr_lock, flags);
 
-	if (!wait_for_completion_timeout(sas_dev->completion,
+	if (!wait_for_completion_timeout(&hisi_hba->itct_clr_comp,
 					 HISI_SAS_CLEAR_ITCT_TIMEOUT)) {
+		spin_lock_irqsave(&hisi_hba->itct_clr_lock, flags);
+		hisi_hba->itct_clr_active = false;
+		hisi_sas_write32(hisi_hba, ITCT_CLR, 0);
+		reg_val = hisi_sas_read32(hisi_hba, ENT_INT_SRC3);
+		if (ENT_INT_SRC3_ITC_INT_MSK & reg_val)
+			hisi_sas_write32(hisi_hba, ENT_INT_SRC3,
+					 ENT_INT_SRC3_ITC_INT_MSK);
+		spin_unlock_irqrestore(&hisi_hba->itct_clr_lock, flags);
+		if (hisi_hba->pci_dev) {
+			int irq = pci_irq_vector(hisi_hba->pci_dev,
+						 IRQ_AXI_INDEX);
+
+			if (irq > 0)
+				synchronize_irq(irq);
+		}
 		dev_warn(dev, "failed to clear ITCT\n");
 		return -ETIMEDOUT;
 	}
@@ -2198,6 +2216,8 @@ static irqreturn_t fatal_axi_int_v3_hw(int irq_no, void *p)
 	struct hisi_hba *hisi_hba = p;
 	struct device *dev = hisi_hba->dev;
 	struct pci_dev *pdev = hisi_hba->pci_dev;
+	bool complete_itct = false;
+	unsigned long flags;
 	int i;
 
 	irq_msk = hisi_sas_read32(hisi_hba, ENT_INT_SRC_MSK3);
@@ -2244,19 +2264,27 @@ static irqreturn_t fatal_axi_int_v3_hw(int irq_no, void *p)
 
 	fatal_ecc_int_v3_hw(hisi_hba);
 
-	if (irq_value & BIT(ENT_INT_SRC3_ITC_INT_OFF)) {
-		u32 reg_val = hisi_sas_read32(hisi_hba, ITCT_CLR);
-		u32 dev_id = reg_val & ITCT_DEV_MSK;
-		struct hisi_sas_device *sas_dev =
-				&hisi_hba->devices[dev_id];
+	irq_value &= 0x1df00 & ~ENT_INT_SRC3_ITC_INT_MSK;
+	if (irq_value)
+		hisi_sas_write32(hisi_hba, ENT_INT_SRC3, irq_value);
 
+	spin_lock_irqsave(&hisi_hba->itct_clr_lock, flags);
+	if (!(irq_msk & ENT_INT_SRC3_ITC_INT_MSK) &&
+	    (hisi_sas_read32(hisi_hba, ENT_INT_SRC3) &
+	     ENT_INT_SRC3_ITC_INT_MSK)) {
+		hisi_sas_write32(hisi_hba, ENT_INT_SRC3,
+				 ENT_INT_SRC3_ITC_INT_MSK);
 		hisi_sas_write32(hisi_hba, ITCT_CLR, 0);
 		dev_dbg(dev, "clear ITCT ok\n");
-		complete(sas_dev->completion);
+		if (hisi_hba->itct_clr_active) {
+			hisi_hba->itct_clr_active = false;
+			complete_itct = true;
+		}
 	}
-
-	hisi_sas_write32(hisi_hba, ENT_INT_SRC3, irq_value & 0x1df00);
 	hisi_sas_write32(hisi_hba, ENT_INT_SRC_MSK3, irq_msk);
+	if (complete_itct)
+		complete(&hisi_hba->itct_clr_comp);
+	spin_unlock_irqrestore(&hisi_hba->itct_clr_lock, flags);
 
 	return IRQ_HANDLED;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

