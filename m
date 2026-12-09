Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797428;
	b=wsKzRywA9TF2+dlu7RhCpyCE2h3vQgsPZ4oZNIPzxc+9TBm/y7IPpKqpWoozGzU0WBB8
	 Ls++5XKK13/fDljh4sOLZcMw93tN+Ly8HIkQAjdYwCExVaY/GzhVKbjYA5Pxd10Nqyx5n
	 m6V1AzZbn7st/9mqBg5AgL6wKPedSBLY2d6CQPIUz0R9yx6sFYiuhPUKcYUCy8iUY931y
	 VPRyR0xTz7rLFK5hKZQw10c++lovbcKdSoMp5qIzc+miFHUbGgGczisbZapfCvqXcgGOS
	 +QByE1pvoUeDtND6Ak3Ot+xGsbGhiXqQs9SR+qASyOhM/2MwPHzXOEYAfpnC8Yrv8VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XpEu4MikRRiBlHTGOasyNqImBPWrqkvPTwgkeqC2+bY=;
	b=MXH2eJcLr4vJRsMfn1qIRL3Ve86d1bisR4sIuR5eYhq6hpHVm4yS7XPSfmD0Acw5FNV9
	 h494PBzSKILvTL7pSj3TvMbs7yrtZwGZH8TMmj51hQaXgeaMVIatq+0b/QVixHIc2xH3+
	 R+VlhzLwJ8Wk4SUjSDpIajqm5NrnEqOp2NEAIJl8xWw9eIe48yDDR7DSAcNj+11SZRl1b
	 fWASfNgNRdLtfqIs+FJ3cwq+171u6Mrf7zR8smA4r0IaV7swe+34hdF9tQmMu7jB3njTl
	 lqyWzvPQKsk8vvhi30L/DpV7VwdoDTa7PTeBUJ5FX9CM1A6Jt0DWefypdh8k1lHxAIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="UNy/lO0d";
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D97606A31D
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 06:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UNy/lO0d
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b84b20cb30so548404a91.0
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 22:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796797427; x=1797402227; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XpEu4MikRRiBlHTGOasyNqImBPWrqkvPTwgkeqC2+bY=;
        b=UNy/lO0dkm6l9DuLoYAOzWNG2tPHrWvHSYaMepsgPm6LtR+oID3wEqua1wt3QOhYe/
         VktObSoEPLQkPTW9+zsS3RMbHXjIbq5iu0Yp+CmeDhZQbteANSLnAHvvRhIUUcyjL9fr
         jwbnxOHRYfsZlHoqNTm6BTLMLMBCcDLwinre8jbFsUA27dAMu0Duk49+Tk/82/XsEzJu
         WUDnJ4NWpvm78OHbOZM1UZiQZxXHc7NF7YQAzRoA/qjHLm2nWyvEfVe6B7+LlylOUaw5
         dPRWhWEpC8h013NpN5Z32NtKqdoGraIGcebLBZssM0JX70j+dWFeq4fCqMwjQnQflqve
         12qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797427; x=1797402227;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XpEu4MikRRiBlHTGOasyNqImBPWrqkvPTwgkeqC2+bY=;
        b=Y2s4mJskdkKrIPdpHzhPCraICc52Onna4FsidfDXUvjmWvVsxHoZfGYlRD786/Qfo1
         FS/a38lin2GsdFzzhAtWfcf/v6Qb6EFevj6CorJR9V5C8w12FijUAq5iagw6yvZtH9ht
         On98tMC7UU07aJbcJyhBWvAJavtWVlsYU+E4QHDe/034kKUHkeW1HSlW8GNivoskysSq
         vPea/PeLXA9CSKxbBPBqn5biaQohJvQF6nq0UIJ/3hlLD0hbzWtw8FV9bP5i6crZO6kM
         89YuwCHP8TDbDjwprhWvdAeG0RIGr/2eGkUqnx6un0SgZ1Dw9Fvp1vQQcVEI9WnRTdmh
         HjGw==
X-Gm-Message-State: AB4q+uGT8N3/Hv25XaEGT8z6n+bDeXnc4mFsQdL/U0nxn15v2AurMCZ2
	iEAm26+baUZyEF6sMRrzvIWFDoSeznCDAJfNDlTlHtsMmSsWQ8Y7bRozCeUmmGlYcOnOI/JX/aZ
	MoRwtaHGo/3seDr70zhfAaAPjuTW+iWfp0IqGHrzmhjhyA5X4ouK70i46qKUg2KUZFEsyfFHeG3
	CV6lZNZv6mFY/agHi9L/7eRYqrWvY60GawU0LRSlyQJCAk6qU12/3F
X-Received: from pfsu20.prod.google.com ([2002:a05:6a00:194:b0:8e1:d80a:d84c])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:57eb:b0:3b4:f23:43f8 with SMTP id 98e67ed59e1d1-3b86f39b84bmr2154500a91.20.1796797426835;
 Tue, 08 Dec 2026 22:23:46 -0800 (PST)
Date: Wed,  9 Dec 2026 14:22:56 +0800
In-Reply-To: <20261209062318.3749399-1-powenkao@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209062318.3749399-1-powenkao@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209062318.3749399-3-powenkao@google.com>
Subject: [PATCH v3 2/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Bean Huo <beanhuo@iokpp.de>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, 
	Peter Wang <peter.wang@mediatek.com>, Kees Cook <kees+treewide@kernel.org>, 
	linux-kernel@vger.kernel.org, Brian Kao <powenkao@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Single-shot RX FOM measurements during UFS TX EQTR can exhibit
run-to-run jitter, causing suboptimal TX EQ setting selection when
nearby settings have similar eye margins.

Add a txeq_meas_loops module parameter (default: 1, range: 1-100) to
repeat per-setting TX EQTR measurements (steps 3-5: applying TX EQTR
settings, triggering UIC TX EQTR, and reading RX_FOM) and average the
results:

- Re-apply TX EQTR settings each run (~5% of loop time on HS-G6
  hardware) rather than assuming controllers or vendor hooks preserve
  them across runs, and snapshot txeq_meas_loops once per
  __ufshcd_tx_eqtr() call.
- Accumulate raw FOM values and pre-coding requests per lane in a
  per-setting accumulator and track per-sweep best FOM sums in
  struct ufshcd_tx_eqtr_data.
- Rank TX EQ settings by accumulated fom_sum to preserve sub-LSB
  resolution lost to integer division, while storing the rounded
  average FOM (via DIV_ROUND_CLOSEST()) and pre-coding bit back in
  RX_FOM format for ufshcd_tx_eqtr_data and debugfs. Pre-coding is
  enabled if requested in any run, since enabling it unnecessarily is
  much less harmful than missing it when a lane needs protection
  against DFE burst errors.
- Count failed RX_FOM DME reads as 0 against the fixed meas_loops
  divisor so settings with unreliable readbacks are penalized rather
  than promoted on fewer samples.

At the default txeq_meas_loops=1, TX EQ setting selection is unchanged.

Verified module parameter bounds in QEMU UFS and multi-run HS-G6 TX
EQTR on hardware with txeq_meas_loops=1 and 20.

Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufs-txeq.c | 192 +++++++++++++++++++++++++++++-------
 include/ufs/ufshcd.h        |   4 +
 2 files changed, 159 insertions(+), 37 deletions(-)

diff --git a/drivers/ufs/core/ufs-txeq.c b/drivers/ufs/core/ufs-txeq.c
index 35a0630afabb..99363c264e6a 100644
--- a/drivers/ufs/core/ufs-txeq.c
+++ b/drivers/ufs/core/ufs-txeq.c
@@ -10,6 +10,7 @@
 #include <linux/delay.h>
 #include <linux/errno.h>
 #include <linux/kernel.h>
+#include <linux/math.h>
 #include <linux/sched/mm.h>
 #include <ufs/ufshcd.h>
 #include <ufs/unipro.h>
@@ -17,6 +18,7 @@
 
 #define TX_EQ_SETTING_MASK		0x7
 #define TX_EQ_SETTINGS_VALID_BIT	BIT(15)
+#define TX_EQTR_MEAS_LOOPS_MAX		100
 
 static bool use_adaptive_txeq;
 module_param(use_adaptive_txeq, bool, 0644);
@@ -66,6 +68,20 @@ static bool store_txeq_setting = true;
 module_param(store_txeq_setting, bool, 0644);
 MODULE_PARM_DESC(store_txeq_setting, "Store the optimal TX Equalization settings to qTxEQGnSettings and wTxEQGnSettingsExt Attributes (default: true)");
 
+static int txeq_meas_loops_set(const char *val, const struct kernel_param *kp)
+{
+	return param_set_uint_minmax(val, kp, 1, TX_EQTR_MEAS_LOOPS_MAX);
+}
+
+static const struct kernel_param_ops txeq_meas_loops_ops = {
+	.set = txeq_meas_loops_set,
+	.get = param_get_uint,
+};
+
+static unsigned int txeq_meas_loops = 1;
+module_param_cb(txeq_meas_loops, &txeq_meas_loops_ops, &txeq_meas_loops, 0644);
+MODULE_PARM_DESC(txeq_meas_loops, "Number of measurement iterations per TX EQ setting during TX EQTR (default: 1, range: 1-100)");
+
 /*
  * ufs_tx_eq_preset - Table of minimum required list of presets.
  *
@@ -410,6 +426,26 @@ int ufshcd_apply_tx_eq_settings(struct ufs_hba *hba,
 }
 EXPORT_SYMBOL_GPL(ufshcd_apply_tx_eq_settings);
 
+/**
+ * struct tx_eqtr_fom_accum - Per-direction Figure-of-Merit measurement accumulator
+ * @fom_sum: Sum of FOM values accumulated across measurement loops
+ * @precode_en: Whether any iteration requested pre-coding
+ */
+struct tx_eqtr_fom_accum {
+	u32 fom_sum[UFS_MAX_LANES];
+	bool precode_en[UFS_MAX_LANES];
+};
+
+/**
+ * struct tx_eqtr_fom_meas - Per-setting TX EQTR FOM measurement accumulators
+ * @host: Host TX FOM accumulator for the current TX EQ setting
+ * @device: Device TX FOM accumulator for the current TX EQ setting
+ */
+struct tx_eqtr_fom_meas {
+	struct tx_eqtr_fom_accum host;
+	struct tx_eqtr_fom_accum device;
+};
+
 /**
  * ufshcd_evaluate_tx_eqtr_fom - Evaluate TX EQTR FOM results
  * @hba: per adapter instance
@@ -417,22 +453,26 @@ EXPORT_SYMBOL_GPL(ufshcd_apply_tx_eq_settings);
  * @eqtr_data: TX EQTR data structure
  * @h_iter: host TX EQTR iterator data structure
  * @d_iter: device TX EQTR iterator data structure
+ * @fom_meas: per-setting TX EQTR FOM measurement accumulators
  *
- * Evaluate TX EQTR FOM results, update host and device TX EQTR data accordingy
- * if FOM have been improved compared to previous iteration, and record TX EQTR
- * FOM results.
+ * Evaluate TX EQTR FOM results, update host and device TX EQTR data when a
+ * TX EQ setting achieves a higher accumulated FOM sum in @fom_meas with a
+ * non-zero averaged FOM, and record TX EQTR FOM results.
  */
 static void ufshcd_evaluate_tx_eqtr_fom(struct ufs_hba *hba,
 					struct ufs_pa_layer_attr *pwr_mode,
 					struct ufshcd_tx_eqtr_data *eqtr_data,
 					struct tx_eqtr_iter *h_iter,
-					struct tx_eqtr_iter *d_iter)
+					struct tx_eqtr_iter *d_iter,
+					const struct tx_eqtr_fom_meas *fom_meas)
 {
 	u8 preshoot, deemphasis, fom_value;
 	bool precode_en;
 	int lane;
 
 	for (lane = 0; h_iter->is_updated && lane < pwr_mode->lane_tx; lane++) {
+		u32 fom_sum = fom_meas->host.fom_sum[lane];
+
 		preshoot = h_iter->preshoot;
 		deemphasis = h_iter->deemphasis;
 		fom_value = h_iter->fom[lane] & RX_FOM_VALUE_MASK;
@@ -442,18 +482,21 @@ static void ufshcd_evaluate_tx_eqtr_fom(struct ufs_hba *hba,
 		eqtr_data->host_fom[lane][preshoot][deemphasis] = h_iter->fom[lane];
 
 		/* Check if FOM has been improved for host's TX Lanes */
-		if (fom_value > eqtr_data->host[lane].fom_val) {
+		if (fom_value && fom_sum > eqtr_data->best_host_fom_sum[lane]) {
+			eqtr_data->best_host_fom_sum[lane] = fom_sum;
 			eqtr_data->host[lane].preshoot = preshoot;
 			eqtr_data->host[lane].deemphasis = deemphasis;
 			eqtr_data->host[lane].fom_val = fom_value;
 			eqtr_data->host[lane].precode_en = precode_en;
 		}
 
-		dev_dbg(hba->dev, "TX EQTR: Host TX Lane %d: PreShoot %u, DeEmphasis %u, FOM value %u, PreCodeEn %d\n",
-			lane, preshoot, deemphasis, fom_value, precode_en);
+		dev_dbg(hba->dev, "TX EQTR: Host TX Lane %d: PreShoot %u, DeEmphasis %u, FOM sum %u, FOM value %u, PreCodeEn %d\n",
+			lane, preshoot, deemphasis, fom_sum, fom_value, precode_en);
 	}
 
 	for (lane = 0; d_iter->is_updated && lane < pwr_mode->lane_rx; lane++) {
+		u32 fom_sum = fom_meas->device.fom_sum[lane];
+
 		preshoot = d_iter->preshoot;
 		deemphasis = d_iter->deemphasis;
 		fom_value = d_iter->fom[lane] & RX_FOM_VALUE_MASK;
@@ -463,15 +506,16 @@ static void ufshcd_evaluate_tx_eqtr_fom(struct ufs_hba *hba,
 		eqtr_data->device_fom[lane][preshoot][deemphasis] = d_iter->fom[lane];
 
 		/* Check if FOM has been improved for Device's TX Lanes */
-		if (fom_value > eqtr_data->device[lane].fom_val) {
+		if (fom_value && fom_sum > eqtr_data->best_device_fom_sum[lane]) {
+			eqtr_data->best_device_fom_sum[lane] = fom_sum;
 			eqtr_data->device[lane].preshoot = preshoot;
 			eqtr_data->device[lane].deemphasis = deemphasis;
 			eqtr_data->device[lane].fom_val = fom_value;
 			eqtr_data->device[lane].precode_en = precode_en;
 		}
 
-		dev_dbg(hba->dev, "TX EQTR: Device TX Lane %d: PreShoot %u, DeEmphasis %u, FOM value %u, PreCodeEn %d\n",
-			lane, preshoot, deemphasis, fom_value, precode_en);
+		dev_dbg(hba->dev, "TX EQTR: Device TX Lane %d: PreShoot %u, DeEmphasis %u, FOM sum %u, FOM value %u, PreCodeEn %d\n",
+			lane, preshoot, deemphasis, fom_sum, fom_value, precode_en);
 	}
 }
 
@@ -1056,51 +1100,121 @@ ufshcd_update_tx_eq_params(struct ufshcd_tx_eq_params *params,
 }
 
 /**
- * ufshcd_measure_tx_eqtr_fom - Measure TX EQTR FOM for a TX EQ setting
+ * ufshcd_accumulate_tx_eqtr_fom - Accumulate per-run RX_FOM readings
+ * @iter: TX EQTR iterator holding the latest RX_FOM readings
+ * @accum: per-direction FOM accumulator to update
+ * @num_lanes: number of active lanes
+ *
+ * Add the FOM value from @iter into @accum for each active lane and latch
+ * pre-coding if requested by any measurement run.
+ */
+static void ufshcd_accumulate_tx_eqtr_fom(const struct tx_eqtr_iter *iter,
+					  struct tx_eqtr_fom_accum *accum,
+					  int num_lanes)
+{
+	int lane;
+
+	if (!iter->is_updated)
+		return;
+
+	for (lane = 0; lane < num_lanes; lane++) {
+		accum->fom_sum[lane] += iter->fom[lane] & RX_FOM_VALUE_MASK;
+		if (iter->fom[lane] & RX_FOM_PRECODING_EN_BIT)
+			accum->precode_en[lane] = true;
+	}
+}
+
+/**
+ * ufshcd_finalize_tx_eqtr_fom - Compute rounded average RX_FOM from accumulator
+ * @iter: TX EQTR iterator to populate with averaged RX_FOM values
+ * @accum: per-direction FOM accumulator
+ * @num_lanes: number of active lanes
+ * @meas_loops: number of measurement iterations accumulated
+ *
+ * Write the rounded average FOM value and latched pre-coding bit back to
+ * @iter in RX_FOM format for storage in ufshcd_tx_eqtr_data and debugfs.
+ */
+static void ufshcd_finalize_tx_eqtr_fom(struct tx_eqtr_iter *iter,
+					const struct tx_eqtr_fom_accum *accum,
+					int num_lanes, unsigned int meas_loops)
+{
+	int lane;
+
+	if (!iter->is_updated)
+		return;
+
+	for (lane = 0; lane < num_lanes; lane++) {
+		u8 avg_fom = DIV_ROUND_CLOSEST(accum->fom_sum[lane], meas_loops);
+
+		iter->fom[lane] = avg_fom |
+			(accum->precode_en[lane] ? RX_FOM_PRECODING_EN_BIT : 0);
+	}
+}
+
+/**
+ * ufshcd_measure_tx_eqtr_fom - Measure and average TX EQTR FOM for a setting
  * @hba: per adapter instance
  * @pwr_mode: target power mode containing gear and rate information
  * @preshoot: PreShoot setting value
  * @deemphasis: DeEmphasis setting value
+ * @meas_loops: number of measurement iterations to accumulate
  * @h_iter: host TX EQTR iterator data structure
  * @d_iter: device TX EQTR iterator data structure
+ * @fom_meas: per-setting TX EQTR FOM measurement accumulators
  *
- * Execute TX EQTR steps 3-5 (apply settings, trigger UIC TX EQTR, read RX_FOM)
- * for the TX EQ setting in @h_iter and @d_iter.
+ * Repeat TX EQTR steps 3-5 (apply settings, trigger UIC TX EQTR, read RX_FOM)
+ * @meas_loops times for the current TX EQ setting, accumulating raw FOM sums
+ * and pre-coding requests in @fom_meas and writing the rounded average FOM
+ * back to @h_iter and @d_iter.
  *
  * Return: 0 on success, non-zero error code otherwise
  */
 static int ufshcd_measure_tx_eqtr_fom(struct ufs_hba *hba,
 				      struct ufs_pa_layer_attr *pwr_mode,
 				      u8 preshoot, u8 deemphasis,
+				      unsigned int meas_loops,
 				      struct tx_eqtr_iter *h_iter,
-				      struct tx_eqtr_iter *d_iter)
+				      struct tx_eqtr_iter *d_iter,
+				      struct tx_eqtr_fom_meas *fom_meas)
 {
 	u32 gear = pwr_mode->gear_tx;
+	unsigned int run;
 	int ret;
 
-	/* Apply TX EQTR settings */
-	ret = ufshcd_apply_tx_eqtr_settings(hba, pwr_mode, h_iter, d_iter);
-	if (ret) {
-		dev_err(hba->dev, "Failed to apply TX EQTR settings (PreShoot %u, DeEmphasis %u): %d\n",
-			preshoot, deemphasis, ret);
-		return ret;
-	}
+	memset(fom_meas, 0, sizeof(*fom_meas));
 
-	/* Trigger UIC TX EQTR */
-	ret = ufshcd_uic_tx_eqtr(hba, gear);
-	if (ret) {
-		dev_err(hba->dev, "Failed to trigger UIC TX EQTR for target gear %u: %d\n",
-			gear, ret);
-		return ret;
-	}
+	for (run = 0; run < meas_loops; run++) {
+		/* Apply TX EQTR settings */
+		ret = ufshcd_apply_tx_eqtr_settings(hba, pwr_mode, h_iter, d_iter);
+		if (ret) {
+			dev_err(hba->dev, "Failed to apply TX EQTR settings (PreShoot %u, DeEmphasis %u, run %u): %d\n",
+				preshoot, deemphasis, run, ret);
+			return ret;
+		}
 
-	/* Get FOM */
-	ret = ufshcd_get_rx_fom(hba, pwr_mode, h_iter, d_iter);
-	if (ret) {
-		dev_err(hba->dev, "Failed to get RX_FOM: %d\n", ret);
-		return ret;
+		/* Trigger UIC TX EQTR */
+		ret = ufshcd_uic_tx_eqtr(hba, gear);
+		if (ret) {
+			dev_err(hba->dev, "Failed to trigger UIC TX EQTR for target gear %u (run %u): %d\n",
+				gear, run, ret);
+			return ret;
+		}
+
+		/* Get FOM */
+		ret = ufshcd_get_rx_fom(hba, pwr_mode, h_iter, d_iter);
+		if (ret) {
+			dev_err(hba->dev, "Failed to get RX_FOM (run %u): %d\n",
+				run, ret);
+			return ret;
+		}
+
+		ufshcd_accumulate_tx_eqtr_fom(h_iter, &fom_meas->host, pwr_mode->lane_tx);
+		ufshcd_accumulate_tx_eqtr_fom(d_iter, &fom_meas->device, pwr_mode->lane_rx);
 	}
 
+	ufshcd_finalize_tx_eqtr_fom(h_iter, &fom_meas->host, pwr_mode->lane_tx, meas_loops);
+	ufshcd_finalize_tx_eqtr_fom(d_iter, &fom_meas->device, pwr_mode->lane_rx, meas_loops);
+
 	return 0;
 }
 
@@ -1123,6 +1237,8 @@ static int __ufshcd_tx_eqtr(struct ufs_hba *hba,
 {
 	struct ufshcd_tx_eqtr_data *eqtr_data  __free(kfree) =
 		kzalloc_obj(*eqtr_data);
+	unsigned int meas_loops = READ_ONCE(txeq_meas_loops);
+	struct tx_eqtr_fom_meas fom_meas;
 	struct tx_eqtr_iter h_iter = {};
 	struct tx_eqtr_iter d_iter = {};
 	u32 gear = pwr_mode->gear_tx;
@@ -1133,9 +1249,9 @@ static int __ufshcd_tx_eqtr(struct ufs_hba *hba,
 	if (!eqtr_data)
 		return -ENOMEM;
 
-	dev_info(hba->dev, "Start TX EQTR procedure for HS-G%u, Rate-%s, RX Lanes: %u, TX Lanes: %u\n",
+	dev_info(hba->dev, "Start TX EQTR procedure for HS-G%u, Rate-%s, RX Lanes: %u, TX Lanes: %u, Loops: %u\n",
 		 gear, ufs_hs_rate_to_str(pwr_mode->hs_rate),
-		 pwr_mode->lane_rx, pwr_mode->lane_tx);
+		 pwr_mode->lane_rx, pwr_mode->lane_tx, meas_loops);
 
 	start = ktime_get();
 
@@ -1162,11 +1278,13 @@ static int __ufshcd_tx_eqtr(struct ufs_hba *hba,
 			/* Steps 3-5: apply settings, trigger UIC TX EQTR, get FOM */
 			ret = ufshcd_measure_tx_eqtr_fom(hba, pwr_mode,
 							 preshoot, deemphasis,
-							 &h_iter, &d_iter);
+							 meas_loops, &h_iter,
+							 &d_iter, &fom_meas);
 			if (ret)
 				return ret;
 
-			ufshcd_evaluate_tx_eqtr_fom(hba, pwr_mode, eqtr_data, &h_iter, &d_iter);
+			ufshcd_evaluate_tx_eqtr_fom(hba, pwr_mode, eqtr_data,
+						    &h_iter, &d_iter, &fom_meas);
 		}
 	}
 
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index 4465e06fd394..2cfa14cc906e 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -318,12 +318,16 @@ struct ufshcd_tx_eq_settings {
  * @device: Optimal TX EQ settings identified for device TX Lanes during TX EQTR
  * @host_fom: Host TX EQTR FOM record
  * @device_fom: Device TX EQTR FOM record
+ * @best_host_fom_sum: Highest accumulated FOM sum per host TX lane
+ * @best_device_fom_sum: Highest accumulated FOM sum per device TX lane
  */
 struct ufshcd_tx_eqtr_data {
 	struct ufshcd_tx_eq_settings host[UFS_MAX_LANES];
 	struct ufshcd_tx_eq_settings device[UFS_MAX_LANES];
 	u8 host_fom[UFS_MAX_LANES][TX_HS_NUM_PRESHOOT][TX_HS_NUM_DEEMPHASIS];
 	u8 device_fom[UFS_MAX_LANES][TX_HS_NUM_PRESHOOT][TX_HS_NUM_DEEMPHASIS];
+	u32 best_host_fom_sum[UFS_MAX_LANES];
+	u32 best_device_fom_sum[UFS_MAX_LANES];
 };
 
 /**
-- 
2.56.1.987.g2ec0ab4260-goog

