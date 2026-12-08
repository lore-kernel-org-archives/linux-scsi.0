Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697219;
	b=05cvBPUOjmOteo41sEzzv5rPT8D+szgEauMG4GOG5q5PHzLdEDxO4VwuSk5EL5pNfNFI
	 9BtbWA/S7liF/YT9UbkCsaSEVdb7ARLIzUfJJSOJJahKcYarTdbYXmcPiETeDgTtz1t7Z
	 yhr9/UbtiYynrXi7V0IBWxZnEuShldPMijwwoSTdokAqHE4VFc05qy7bk7mcao/pwtDgy
	 VKg40PA1d4uZThJlZbGDiX8oHMeU4WVz3MIrDGglMG+jCOgDNLGWqoJYM31bf8NwtXr0J
	 sdTGcFRy/FzKkOKkeQeyKswXJ2t6cSA8JQmWVksMmvKWbxj4HWqjz/7UgndN6cBpATg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=SWi17TDxZfJ6EfAJrZfxX8Stbw0I+URqRgSeeAEz+SY=;
	b=T6OH+UOSU5LlHaYnGmQk1DFY1TeQlGnw111KvOb6YBCJoBTSqLQTSFIVo134eDK86cyW
	 SC79jLLUBacyfdZ71yLqW8eU4jXwN1rtSZC6skwRoJWhqK3MxMSAfyS5MWRxJhfmHCSWz
	 noUQhm10rvsQO4h0TpuePrERTM8dtm7DJoeKOGDXdkJh8pwK8K7tDroa6hYKutodJ7vyV
	 EXKAgafM19GtD2SK4eP8h5j9KYmbMQ35wNmjSqDq2H+8cYIF7wYLeg7tJYlxD8x8YtE5P
	 xKmQ76NwjsAo8ShP14sDb/yRI/WCzH0ERhvmpeAaNH10F8f1caXpE8HKZdf79Mk1LxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XEbKm93P;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176BC606A698
	for <linux-scsi@vger.kernel.org>; Tue,  8 Dec 2026 02:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176BC606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XEbKm93P
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so6147308a91.2
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 18:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796697218; x=1797302018; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SWi17TDxZfJ6EfAJrZfxX8Stbw0I+URqRgSeeAEz+SY=;
        b=XEbKm93PgxcSB1RC2UsbEfmYxiUU2+rTuMaFBF+xK79MtZMsKGNNxlYSGT73ZN9G9K
         eafwbEykAORgDVncOVpsUbxFtmBbXsm/n6CsavnH95++9Fc/237JthnaqcGl2qtrpp3V
         Gsl2Eqb6zKjzpT7+eKvOy5b5EmQHeI4xO2B6S5wndwNXUf/3QSP7UEfHfXok71Tf6XY/
         /6QXXTHkapCg6jxNM1bzU9jk4T6pV1CB0bYW9/dESxAaQpxfEVzRzYx+ZfaPDA43YV03
         +PfII2lJgitKI0XCTtQMk4kceltFAkG6P0jegz+5y6TQhD+ddXeDL+GEeegCSESiQ6R3
         IOBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697218; x=1797302018;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWi17TDxZfJ6EfAJrZfxX8Stbw0I+URqRgSeeAEz+SY=;
        b=ISKbTIsoSKKAXFNRyLxPMrYnMNAQshT3ZcVnWMBESJG5vE5Cr+efxuD5YxM0JLOpM5
         1HkFyLZjjCk1EJXQRi+OnnAYxHEAqmCvULFCt1GfNzxTiZ/Ojtjv9Lm7+zJi6SPRuCgd
         +8C81jHOCXhgDMhjPx5RvMffA6/oFEEvpg0Hxk5gMsoI6KUVKOAVc4IvfeJdcL+eHcf2
         +CRSIbI7TEom/3+Pnt2WEXH4VyoNnSkqcPADti76xZagbPa+/mvdYIqTpRxHbiiqVutj
         3p31V4RDsvlny87/0OTZGJ4oi1dx0kJGUKzwNHfrMfgfKUO8EWapFyJB1OhjOGs1jexi
         QNFw==
X-Gm-Message-State: AB4q+uFCQu8Xw6DjGlF3xHKWDCEKGXuRWUtTfQnsELmybWBWz0+DjeNV
	on6R24Rf8QQhRYvzrQRcq4aUIXuiLe7n8EwFwHJ3teHzzyKk95wXwtkWKfMbAJYxf4npUkSCyR9
	k+OPSiWXxhNGWJw2Lx73n18AV7v/WtThga/OHP1ClJd8Yr2D4UnsdaRtLNxeT8g9EM8vxQD8Ynf
	ebvYpYOAhkwU+uCiT+7wH5s37DjRzEk/r+dV2bCC5Ia/FCGpMTyNyl
X-Received: from plty7.prod.google.com ([2002:a17:902:8647:b0:2f1:2b52:80c2])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1d45:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b5e0652b31mr10969748a91.26.1796697218196;
 Mon, 07 Dec 2026 18:33:38 -0800 (PST)
Date: Tue,  8 Dec 2026 10:33:30 +0800
In-Reply-To: <20261208023330.1546554-1-powenkao@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208023330.1546554-1-powenkao@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208023330.1546554-3-powenkao@google.com>
Subject: [PATCH v2 2/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Brian Kao <powenkao@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, Bean Huo <beanhuo@iokpp.de>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, 
	Peter Wang <peter.wang@mediatek.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Single-shot RX FOM measurements during UFS TX EQTR can exhibit
run-to-run jitter, causing suboptimal preset selection when nearby
presets have similar eye margins.

Add a txeq_meas_loops module parameter (default: 1, range: 1-100) to
repeat per-preset TX EQTR measurements and average the results:

- Accumulate raw FOM values and pre-coding requests across iterations
  per lane, snapshotting txeq_meas_loops once per __ufshcd_tx_eqtr()
  call so concurrent runtime updates cannot mix loop counts across
  presets.
- Rank presets by accumulated fom_sum to preserve sub-LSB resolution
  lost to integer division, while storing the averaged FOM and
  pre-coding bit back in RX_FOM format for ufshcd_tx_eqtr_data and
  debugfs. Pre-coding is enabled if requested in any run, since
  enabling it unnecessarily is much less harmful than missing it when
  a lane needs protection against DFE burst errors.
- Count failed RX_FOM DME reads as 0 against the fixed meas_loops
  divisor so presets with unreliable readbacks are penalized rather
  than promoted on fewer samples.

At the default txeq_meas_loops=1, preset selection is unchanged.

Verified module parameter bounds in QEMU UFS and multi-run HS-G6 TX
EQTR on hardware with txeq_meas_loops=1 and 20.

Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufs-txeq.c | 178 ++++++++++++++++++++++++++++--------
 1 file changed, 140 insertions(+), 38 deletions(-)

diff --git a/drivers/ufs/core/ufs-txeq.c b/drivers/ufs/core/ufs-txeq.c
index 9e25f1acbd77..1bde40d945f6 100644
--- a/drivers/ufs/core/ufs-txeq.c
+++ b/drivers/ufs/core/ufs-txeq.c
@@ -17,6 +17,7 @@
 
 #define TX_EQ_SETTING_MASK		0x7
 #define TX_EQ_SETTINGS_VALID_BIT	BIT(15)
+#define TX_EQTR_MEAS_LOOPS_MAX		100
 
 static bool use_adaptive_txeq;
 module_param(use_adaptive_txeq, bool, 0644);
@@ -66,6 +67,20 @@ static bool store_txeq_setting = true;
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
+MODULE_PARM_DESC(txeq_meas_loops, "Number of measurement iterations per preset during TX EQTR (default: 1, range: 1-100)");
+
 /*
  * ufs_tx_eq_preset - Table of minimum required list of presets.
  *
@@ -410,6 +425,30 @@ int ufshcd_apply_tx_eq_settings(struct ufs_hba *hba,
 }
 EXPORT_SYMBOL_GPL(ufshcd_apply_tx_eq_settings);
 
+/**
+ * struct tx_eqtr_fom_accum - Figure-of-Merit measurement accumulator
+ * @fom_sum: Sum of FOM values accumulated across measurement loops
+ * @precode_en: Whether any iteration requested pre-coding
+ */
+struct tx_eqtr_fom_accum {
+	u32 fom_sum[UFS_MAX_LANES];
+	bool precode_en[UFS_MAX_LANES];
+};
+
+/**
+ * struct tx_eqtr_fom_ctx - Per-sweep TX EQTR FOM accumulation context
+ * @host: Host TX FOM accumulator for the current preset
+ * @device: Device TX FOM accumulator for the current preset
+ * @best_host_fom_sum: Highest accumulated FOM sum per host TX lane
+ * @best_device_fom_sum: Highest accumulated FOM sum per device TX lane
+ */
+struct tx_eqtr_fom_ctx {
+	struct tx_eqtr_fom_accum host;
+	struct tx_eqtr_fom_accum device;
+	u32 best_host_fom_sum[UFS_MAX_LANES];
+	u32 best_device_fom_sum[UFS_MAX_LANES];
+};
+
 /**
  * ufshcd_evaluate_tx_eqtr_fom - Evaluate TX EQTR FOM results
  * @hba: per adapter instance
@@ -417,22 +456,26 @@ EXPORT_SYMBOL_GPL(ufshcd_apply_tx_eq_settings);
  * @eqtr_data: TX EQTR data structure
  * @h_iter: host TX EQTR iterator data structure
  * @d_iter: device TX EQTR iterator data structure
+ * @fom_ctx: TX EQTR FOM accumulation context
  *
- * Evaluate TX EQTR FOM results, update host and device TX EQTR data accordingy
- * if FOM have been improved compared to previous iteration, and record TX EQTR
- * FOM results.
+ * Evaluate TX EQTR FOM results, update host and device TX EQTR data when a
+ * preset achieves a higher accumulated FOM sum in @fom_ctx with a non-zero
+ * averaged FOM, and record TX EQTR FOM results.
  */
 static void ufshcd_evaluate_tx_eqtr_fom(struct ufs_hba *hba,
 					struct ufs_pa_layer_attr *pwr_mode,
 					struct ufshcd_tx_eqtr_data *eqtr_data,
 					struct tx_eqtr_iter *h_iter,
-					struct tx_eqtr_iter *d_iter)
+					struct tx_eqtr_iter *d_iter,
+					struct tx_eqtr_fom_ctx *fom_ctx)
 {
 	u8 preshoot, deemphasis, fom_value;
 	bool precode_en;
 	int lane;
 
 	for (lane = 0; h_iter->is_updated && lane < pwr_mode->lane_tx; lane++) {
+		u32 fom_sum = fom_ctx->host.fom_sum[lane];
+
 		preshoot = h_iter->preshoot;
 		deemphasis = h_iter->deemphasis;
 		fom_value = h_iter->fom[lane] & RX_FOM_VALUE_MASK;
@@ -442,18 +485,21 @@ static void ufshcd_evaluate_tx_eqtr_fom(struct ufs_hba *hba,
 		eqtr_data->host_fom[lane][preshoot][deemphasis] = h_iter->fom[lane];
 
 		/* Check if FOM has been improved for host's TX Lanes */
-		if (fom_value > eqtr_data->host[lane].fom_val) {
+		if (fom_value && fom_sum > fom_ctx->best_host_fom_sum[lane]) {
+			fom_ctx->best_host_fom_sum[lane] = fom_sum;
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
+		u32 fom_sum = fom_ctx->device.fom_sum[lane];
+
 		preshoot = d_iter->preshoot;
 		deemphasis = d_iter->deemphasis;
 		fom_value = d_iter->fom[lane] & RX_FOM_VALUE_MASK;
@@ -463,15 +509,16 @@ static void ufshcd_evaluate_tx_eqtr_fom(struct ufs_hba *hba,
 		eqtr_data->device_fom[lane][preshoot][deemphasis] = d_iter->fom[lane];
 
 		/* Check if FOM has been improved for Device's TX Lanes */
-		if (fom_value > eqtr_data->device[lane].fom_val) {
+		if (fom_value && fom_sum > fom_ctx->best_device_fom_sum[lane]) {
+			fom_ctx->best_device_fom_sum[lane] = fom_sum;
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
 
@@ -1055,52 +1102,103 @@ ufshcd_update_tx_eq_params(struct ufshcd_tx_eq_params *params,
 	rec->last_record_index++;
 }
 
+static void ufshcd_accumulate_tx_eqtr_fom(struct tx_eqtr_iter *iter,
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
+		u8 avg_fom = (u8)(accum->fom_sum[lane] / meas_loops);
+
+		iter->fom[lane] = avg_fom |
+			(accum->precode_en[lane] ? RX_FOM_PRECODING_EN_BIT : 0);
+	}
+}
+
 /**
- * ufshcd_measure_tx_eqtr_fom - Measure TX EQTR FOM for a preset
+ * ufshcd_measure_tx_eqtr_fom - Measure and average TX EQTR FOM for a preset
  * @hba: per adapter instance
  * @pwr_mode: target power mode containing gear and rate information
+ * @meas_loops: number of measurement iterations to accumulate
  * @h_iter: host TX EQTR iterator data structure
  * @d_iter: device TX EQTR iterator data structure
+ * @fom_ctx: TX EQTR FOM accumulation context
  *
- * Execute TX EQTR steps 3-5 (apply settings, trigger UIC TX EQTR, read RX_FOM)
- * for the current preset in @h_iter and @d_iter.
+ * Repeat TX EQTR steps 3-5 (apply settings, trigger UIC TX EQTR, read RX_FOM)
+ * @meas_loops times for the current preset, accumulating raw FOM sums and
+ * pre-coding requests in @fom_ctx and writing the averaged FOM back to @h_iter
+ * and @d_iter.
  *
  * Returns 0 on success, negative error code otherwise
  */
 static int ufshcd_measure_tx_eqtr_fom(struct ufs_hba *hba,
 				      struct ufs_pa_layer_attr *pwr_mode,
+				      unsigned int meas_loops,
 				      struct tx_eqtr_iter *h_iter,
-				      struct tx_eqtr_iter *d_iter)
+				      struct tx_eqtr_iter *d_iter,
+				      struct tx_eqtr_fom_ctx *fom_ctx)
 {
 	u8 preshoot = h_iter->is_updated ? h_iter->preshoot : d_iter->preshoot;
 	u8 deemphasis = h_iter->is_updated ? h_iter->deemphasis : d_iter->deemphasis;
 	u32 gear = pwr_mode->gear_tx;
+	u32 run;
 	int ret;
 
-	/* Apply TX EQTR settings */
-	ret = ufshcd_apply_tx_eqtr_settings(hba, pwr_mode, h_iter, d_iter);
-	if (ret) {
-		dev_err(hba->dev, "Failed to apply TX EQTR settings (PreShoot %u, DeEmphasis %u): %d\n",
-			preshoot, deemphasis, ret);
-		return ret;
-	}
+	memset(&fom_ctx->host, 0, sizeof(fom_ctx->host));
+	memset(&fom_ctx->device, 0, sizeof(fom_ctx->device));
 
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
-		dev_err(hba->dev, "Failed to get RX_FOM: %d\n",
-			ret);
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
+		ufshcd_accumulate_tx_eqtr_fom(h_iter, &fom_ctx->host, pwr_mode->lane_tx);
+		ufshcd_accumulate_tx_eqtr_fom(d_iter, &fom_ctx->device, pwr_mode->lane_rx);
 	}
 
+	ufshcd_finalize_tx_eqtr_fom(h_iter, &fom_ctx->host, pwr_mode->lane_tx, meas_loops);
+	ufshcd_finalize_tx_eqtr_fom(d_iter, &fom_ctx->device, pwr_mode->lane_rx, meas_loops);
+
 	return 0;
 }
 
@@ -1123,6 +1221,8 @@ static int __ufshcd_tx_eqtr(struct ufs_hba *hba,
 {
 	struct ufshcd_tx_eqtr_data *eqtr_data  __free(kfree) =
 		kzalloc_obj(*eqtr_data);
+	unsigned int meas_loops = READ_ONCE(txeq_meas_loops);
+	struct tx_eqtr_fom_ctx fom_ctx = {};
 	struct tx_eqtr_iter h_iter = {};
 	struct tx_eqtr_iter d_iter = {};
 	u32 gear = pwr_mode->gear_tx;
@@ -1133,9 +1233,9 @@ static int __ufshcd_tx_eqtr(struct ufs_hba *hba,
 	if (!eqtr_data)
 		return -ENOMEM;
 
-	dev_info(hba->dev, "Start TX EQTR procedure for HS-G%u, Rate-%s, RX Lanes: %u, TX Lanes: %u\n",
+	dev_info(hba->dev, "Start TX EQTR procedure for HS-G%u, Rate-%s, RX Lanes: %u, TX Lanes: %u, Loops: %u\n",
 		 gear, ufs_hs_rate_to_str(pwr_mode->hs_rate),
-		 pwr_mode->lane_rx, pwr_mode->lane_tx);
+		 pwr_mode->lane_rx, pwr_mode->lane_tx, meas_loops);
 
 	start = ktime_get();
 
@@ -1160,11 +1260,13 @@ static int __ufshcd_tx_eqtr(struct ufs_hba *hba,
 				continue;
 
 			/* Steps 3-5: apply settings, trigger UIC TX EQTR, get FOM */
-			ret = ufshcd_measure_tx_eqtr_fom(hba, pwr_mode, &h_iter, &d_iter);
+			ret = ufshcd_measure_tx_eqtr_fom(hba, pwr_mode, meas_loops,
+							 &h_iter, &d_iter, &fom_ctx);
 			if (ret)
 				return ret;
 
-			ufshcd_evaluate_tx_eqtr_fom(hba, pwr_mode, eqtr_data, &h_iter, &d_iter);
+			ufshcd_evaluate_tx_eqtr_fom(hba, pwr_mode, eqtr_data,
+						    &h_iter, &d_iter, &fom_ctx);
 		}
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog

