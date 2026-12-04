Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384575;
	b=txX6FFpmEBo9owzyHY6PPT/Vuhq25DNUOPYZV7ZyMGD+meJE4HfuSqs7R8BBh3JjlMDz
	 fAR14SJc6afR/wG8NKGZFP34QT8Omqwe4wMqMN3OrLKYCTtzR6xCd1f+0lZVw5cMhwIVQ
	 U0XqHq0ImOOobrx27ZKjoLFxVejm46velUDlDChAfBDHTp/kszdsicT49jVdfFXumMFmR
	 bLHDNAuw/XTrh8JT90aL8++RjWWn2nwP447LRgs6RvsYMjz5kb1jX9RhNrDvlKAScRGxw
	 +KxiXRArDPtFKA2FqLdhbE4GoIUqRbVnVrsrjSitRMo51PGQEXnOujmcXnTLUpgE4Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=73ufkZVLfrL/niWDOUbRpNVbzJi1GvF6fgmMPjYSMhA=;
	b=bwYz3Mcpb3t/s+wlbyIIlVaHWE2Sep5uWLMX0th0jRmXyLvL6nJIMZy2GE6c6ElKREAC
	 dLnk6L+APVEmci5LaNiPOkPKHUuhPJIu80l+r9XZ6qdwpgPnJILIjtHWo3X/wS7JUosQL
	 qzyt1Vv3iselTFDHD31BmzMXzHiPffVxBK2Yio6f7yGT+C9dMIQxIywUhPGFm1RXELMoZ
	 ljflO11vqvfk3bA++VWbEWKj8Yfx/1ubDJKiv+mMAMKWtsgnNbi3G/AFN7jBXYqQDNM61
	 zTTbfUN/HBhy3LBxZrkIYeMvb0fzWOIZcKBw+NpEhQHntu6uR4gpxCKY8uog+DhfHhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CvIM9jwk;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91083606A33C
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 11:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91083606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CvIM9jwk
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1611449b3a.1
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 03:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796384575; x=1796989375; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73ufkZVLfrL/niWDOUbRpNVbzJi1GvF6fgmMPjYSMhA=;
        b=CvIM9jwkl/30NqOKPaABzKIH6+UtaMs4UyJcOrrA+GQgDR1cTVhmxXgu31600Hl0Y6
         OQaImZi1E4N9xAkynrVzbN7N/6FGecbaIiLFx/vwutOJfR69dAfSWZ2p9FF+I1peqHJ1
         8BZJo/rwaog8SGqpIuUhFdaLxO8UAlm5YdU5y+wJ42fCJrmQfsXvLsL181T8yQr9wv0+
         kWJfp2lqMz7KyW22pZmeZQr0p5VjNIj6WYXIrSP3qYfuZ7zzQ+3iUKA6jRneXqE6Qi59
         JlzlviIyFEUKgMXqTQPss1/Bfk3fK/RysLi3Dq6bAQXEKenAV2bj95ZYVnm8tmeSJBI1
         qSUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384575; x=1796989375;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73ufkZVLfrL/niWDOUbRpNVbzJi1GvF6fgmMPjYSMhA=;
        b=p6mEzJpmExUs8nGez3rmGNoQ69/s+b30+tgrbAWYforvUIqeMrxT59za55cp53IzmZ
         U2AtVmOR9QE4CeNffNKHhBWbJF//f+34bfN+Txiruh2ISnd3XqTy4mWxH+S97B8oV52B
         Ark4UQaJ7YWYUKv4uZ9R8noi4YnOOVGFJBuHOFSCQ8kO39tyr8RRuWZLa1CVPYpzwHSS
         9rEbA1Wt00m4SQ6be88KMREq2joVOGeybUc4nwm2N+b4lUYUb6JeWmpx6VSAMZAwmcnP
         feMAtJ5gVfrxzE7D+n6skNSOn30EIqP2i7c+B3jOWvjIkhkd9epcgNw0osP6V4B9biPz
         HZxA==
X-Gm-Message-State: APuU4Z/qUETCqsOrxR+Yxa3Ehrvlv0YL8acKnRZma5cD8dOhQm6FbuG7
	fudXP7bcuzHhQ5sr2lVLBQvsefZuo2eK0IsbvKNdSBEBMKSgRKBcVQYv037uUqRhPlc9UurK+GF
	T9KCq6DRkYBlNO0zTmGEWtRehrRnWAlddZe98i/tf39uPh4anbJ0o/848BLm7iPhNCBfkoIXGtw
	sQH5/tfuORp6B8H60YSLyEdIyGVqPuPp8d/bRIUMs4qo07Pwj+tPGe
X-Received: from pfdr19.prod.google.com ([2002:aa7:8b93:0:b0:89e:21d4:190c])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:a24b:b0:8b5:efad:d088 with SMTP id d2e1a72fcca58-8de2c37055amr1896878b3a.9.1796384574546;
 Fri, 04 Dec 2026 03:42:54 -0800 (PST)
Date: Fri,  4 Dec 2026 19:42:48 +0800
In-Reply-To: <20261204114249.2115343-1-powenkao@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204114249.2115343-1-powenkao@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204114249.2115343-2-powenkao@google.com>
Subject: [PATCH 1/2] scsi: ufs: core: Factor out TX EQTR preset measurement helper
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Brian Kao <powenkao@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, 
	Peter Wang <peter.wang@mediatek.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Move TX EQTR steps 3-5 (applying settings, triggering UIC TX EQTR, and
reading RX_FOM) out of the nested loop in __ufshcd_tx_eqtr() into a
dedicated ufshcd_measure_tx_eqtr_fom() helper.

This keeps __ufshcd_tx_eqtr() concise and prepares for repeating the
per-preset measurement sequence in a subsequent patch. No functional
change.

Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufs-txeq.c | 73 ++++++++++++++++++++++++++-----------
 1 file changed, 51 insertions(+), 22 deletions(-)

diff --git a/drivers/ufs/core/ufs-txeq.c b/drivers/ufs/core/ufs-txeq.c
index 6192512e29de..cf1b84ae4f25 100644
--- a/drivers/ufs/core/ufs-txeq.c
+++ b/drivers/ufs/core/ufs-txeq.c
@@ -1055,6 +1055,55 @@ ufshcd_update_tx_eq_params(struct ufshcd_tx_eq_params *params,
 	rec->last_record_index++;
 }
 
+/**
+ * ufshcd_measure_tx_eqtr_fom - Measure TX EQTR FOM for a preset
+ * @hba: per adapter instance
+ * @pwr_mode: target power mode containing gear and rate information
+ * @h_iter: host TX EQTR iterator data structure
+ * @d_iter: device TX EQTR iterator data structure
+ *
+ * Execute TX EQTR steps 3-5 (apply settings, trigger UIC TX EQTR, read RX_FOM)
+ * for the current preset in @h_iter and @d_iter.
+ *
+ * Returns 0 on success, negative error code otherwise
+ */
+static int ufshcd_measure_tx_eqtr_fom(struct ufs_hba *hba,
+				      struct ufs_pa_layer_attr *pwr_mode,
+				      struct tx_eqtr_iter *h_iter,
+				      struct tx_eqtr_iter *d_iter)
+{
+	u8 preshoot = h_iter->is_updated ? h_iter->preshoot : d_iter->preshoot;
+	u8 deemphasis = h_iter->is_updated ? h_iter->deemphasis : d_iter->deemphasis;
+	u32 gear = pwr_mode->gear_tx;
+	int ret;
+
+	/* Step 3 - Apply TX EQTR settings */
+	ret = ufshcd_apply_tx_eqtr_settings(hba, pwr_mode, h_iter, d_iter);
+	if (ret) {
+		dev_err(hba->dev, "Failed to apply TX EQTR settings (PreShoot %u, DeEmphasis %u): %d\n",
+			preshoot, deemphasis, ret);
+		return ret;
+	}
+
+	/* Step 4 - Trigger UIC TX EQTR */
+	ret = ufshcd_uic_tx_eqtr(hba, gear);
+	if (ret) {
+		dev_err(hba->dev, "Failed to trigger UIC TX EQTR for target gear %u: %d\n",
+			gear, ret);
+		return ret;
+	}
+
+	/* Step 5 - Get FOM */
+	ret = ufshcd_get_rx_fom(hba, pwr_mode, h_iter, d_iter);
+	if (ret) {
+		dev_err(hba->dev, "Failed to get RX_FOM: %d\n",
+			ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 /**
  * __ufshcd_tx_eqtr - TX Equalization Training (EQTR) procedure
  * @hba: per adapter instance
@@ -1110,29 +1159,9 @@ static int __ufshcd_tx_eqtr(struct ufs_hba *hba,
 			if (!tx_eqtr_iter_update(preshoot, deemphasis, &h_iter, &d_iter))
 				continue;
 
-			/* Step 3 - Apply TX EQTR settings */
-			ret = ufshcd_apply_tx_eqtr_settings(hba, pwr_mode, &h_iter, &d_iter);
-			if (ret) {
-				dev_err(hba->dev, "Failed to apply TX EQTR settings (PreShoot %u, DeEmphasis %u): %d\n",
-					preshoot, deemphasis, ret);
-				return ret;
-			}
-
-			/* Step 4 - Trigger UIC TX EQTR */
-			ret = ufshcd_uic_tx_eqtr(hba, gear);
-			if (ret) {
-				dev_err(hba->dev, "Failed to trigger UIC TX EQTR for target gear %u: %d\n",
-					gear, ret);
+			ret = ufshcd_measure_tx_eqtr_fom(hba, pwr_mode, &h_iter, &d_iter);
+			if (ret)
 				return ret;
-			}
-
-			/* Step 5 - Get FOM */
-			ret = ufshcd_get_rx_fom(hba, pwr_mode, &h_iter, &d_iter);
-			if (ret) {
-				dev_err(hba->dev, "Failed to get RX_FOM: %d\n",
-					ret);
-				return ret;
-			}
 
 			ufshcd_evaluate_tx_eqtr_fom(hba, pwr_mode, eqtr_data, &h_iter, &d_iter);
 		}
-- 
2.56.1.987.g2ec0ab4260-goog

