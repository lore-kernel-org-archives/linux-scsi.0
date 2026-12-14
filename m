Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253399;
	b=qNachjRFrhUrEYCLO3oce0W+soac112gTVIiZ/hL7UmF3IX/YJWXvLRHUAQ9zXfC69Rt
	 9QYVhtGKQbQLazjuSOtvGz4XXfAxiIkQsSW1vo00Vr1TNEC/S4YXJg7Nvld/3Fiov3p8Q
	 TKnH9bajbixpHVh2+iGC8svf51fVEoH5XFhfxLafWarHLWUt+ChPjjiYhRkML1irnAiNf
	 sSNrIFtmPBGFF/JvN9/tAXHBXQP3EKoqWsIJVMIdngfsxQkkJoumafKZbxQB0pxUQ2mPh
	 Uk5P9zW2Vvw2yyUktv9m1G9KsDtsFUlZ2l6ixnYzOJF2Hdeibr0tvoNGzbsNyzR/93w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wlBlkIdrd6UrKXG/7DSfUpZ4cnAKVLKr44/m9mfBfZo=;
	b=ctit6Ci7/3TSHQJrTjTMLwBlgmZv+CTPKJj+A99Cj1KxNVqEl7rTzFTyF/geYTdHtc27
	 E0k9uD+WMybnfCaLfNmpalgXrw4L78f1Yks4FRY42LHBD/m1MbTwM8o12x5pVI+6mLoAQ
	 yGo/079ZjWQPG6mVg3L/Pr4cLQLinQMcMMeG9Cnfp9dWV/dz9VQYNSJRRLCpPdEs79/iU
	 42PlQSffn3lrhi+UHr8wl8biIaRMjLqU7Zt+gkdMwuX+VACs8sBFK2C5lY3ebba9ETOXM
	 irK6GMq7uQrvrE3BG09vJKZVt/LytgzlXcVliWpXrWAAzy5KPbKct/qLWuI6QsIsGig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSC1dugD;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E397606A327
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 13:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E397606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSC1dugD
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f4b1592265so9652695ad.3
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 05:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253398; x=1797858198; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wlBlkIdrd6UrKXG/7DSfUpZ4cnAKVLKr44/m9mfBfZo=;
        b=iSC1dugD2FG9MHfgMop1NlpJ1HCP2l7+xvytpPTD/T295nKUv1e5cqTfjBM0VaYBH7
         rxuuzeaasQ0I/jL8CsK83vSRfYU7uFJwwJY9mRt6vccAY5RYc0uCUrLDjPvXBr8/JW0N
         RU3O0YCCaxUKckQYdMwOdzjle3gX/YW/MiJ/0EQzxGF5/KeSYuP+PhfwY+Lygv6WHycs
         wWhXir48SekJbjGlry8RfH43ooHL551uPYX7Jva8ezRuro409CRtoBQ218YtxBAsoYrV
         lvFQ7cDjvfu0E2g31/DtLvINmfDeKPSi7uNy9gSdhz3ElkgowVWkMoq3ntz/ZRvv1rHt
         gDPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253398; x=1797858198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlBlkIdrd6UrKXG/7DSfUpZ4cnAKVLKr44/m9mfBfZo=;
        b=f5iWRGahzlRwPeXeJee4/moW4KwbVrr6El0mjd7qHLu05aS6GOYGP83PwSX0sohACm
         35IJ2tInfeQaVu3u3OIReL/T2bHZx91C0QDGIYnpm3rwHZ6FWBcuNWLiHeUhwgVFYtxN
         hbG9b5p/R49gJ94+0SI5CoDsNHOU2jDq+/lY9PayRWsPYobc8Qnl6tdhgfsH7VvM9LbQ
         +fGLkVkiH8X107Yj7lRxnmI5Hu+wNnlSMSPhp7lPOAzI/jYOwCk+RXrs3kPQ5HfDkQjt
         +KXooZ8dg85J397i7uhHMKfOkNdfmWvHUp/pcbzrt5NoFB28BZWoS5BvZCHDe0K0q/nS
         6rZQ==
X-Forwarded-Encrypted: i=1; AL+hErH563SpfE/VUjp2QRh/q7MunAL4dkl17/a1REBTR+q0jKRzIcLatzFu2KSsstX7sB34OgEnOmQYmD+H@vger.kernel.org
X-Gm-Message-State: AB4q+uE9HbYFUGiE/EiywTvyQ7JOyk15nJHxRnhNDxISvQEY4vJAFi8N
	dFf064x580uIsO/AwevUHNQExC8gwrPZ3GYns2YefCBddr1GDyhlIRoi
X-Gm-Gg: AZFdTZdd6e5I+OoZpU6aLb0lMHKke7vmjUnOcvCIPfgHmxaLAlA5CEJsgv0UBe4nDr8
	REsdWggcv90mYUyhDIqbP+vbwMiuNxl8iEnQsoL/TYsdvguD9KJ4fmYYYgw8tyC2/HSiJ9iZHYu
	93AXYn+zhfEtg8N7OCc/r6ZLtrVeU7NDCbsLiu9TDM2bgSvZ8/W1JjxsxEklNuYYlHaPxY61Cao
	ofSxBFqUHUNN6jaGE1lJ5dmmauwkQS3kK+gCPqL/XNtpXN3yEfREb9whHnKjCfIOkJZNPenetKj
	4MCBnlKigPljQL0A9aGmefSZo0bt1hUTcttNFREr7Fnlc9zJF6e4y+YqI1fdQ7tlexl+9gP5uYt
	o6M13wNmu9kylwrQGUJJ4gc+0pCTj6ObpgxLjh+mKdGt7xDkn1cgRK44V7KjZ7Bvy+owl/CnIwG
	oiBz6oGBRO54u7LwZO0+i15wOHEmlURxIa7uBWBCzXxWnk9VV0Q9zUn32BnRbkcQHG7HPG/4V2u
	1L4fGAvHnO6SylOyXklqjwMRmShVNUgdNHBysUu9/USaaRmfZOuuXXbHEoIagfK4CCGl8AB95an
	4UyXxcAePglVAn5x3Cskl2COjz0=
X-Received: by 2002:a17:903:32c5:b0:2ef:e864:e0fe with SMTP id d9443c01a7336-2f49f528743mr50776435ad.25.1797253397709;
        Mon, 14 Dec 2026 05:03:17 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:16 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:51 +0900
Subject: [PATCH 6/6] scsi: ufs: exynos: Fix Auto v9 PCS lane programming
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-exynosautov9-ufs-host-v1-6-e191348a384b@gmail.com>
References: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
In-Reply-To: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

The physical Auto v9 host uses standard M-PHY selectors. With the
broken RX selector quirk set, the RX loop sends local DME_SET
commands with selectors 0 and 1 instead of 4 and 5 on a two-lane
link. Drop the quirk for this host so the existing lane loops select
the appropriate RX and TX lanes.

Round the PCS clock period to the nearest nanosecond, with ties
rounded down. At 166562500 Hz, rounding up programs 7 ns instead of
6 ns. Calculate the line-reset counts using 64-bit arithmetic.

The PCS override is shared by all lanes on the host. Link recovery
can run during resume, so hold the host's PHY lock while the
override is open. On a DME error, stop programming lanes, attempt
to close the override and return the first error.

Fixes: cc52e15397cc ("scsi: ufs: ufs-exynos: Support ExynosAuto v9 UFS")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 118 +++++++++++++++++++++++++++++-------------
 1 file changed, 81 insertions(+), 37 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 0424edede80d..030457e6365c 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -295,58 +295,103 @@ static int exynos_ufs_get_available_lanes(struct exynos_ufs *ufs)
 	return 0;
 }
 
-static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
+static int exynosauto_ufs_config_pcs(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
-	int i, ret;
-	u32 tx_line_reset_period, rx_line_reset_period;
-
-	ret = exynos_ufs_get_available_lanes(ufs);
-	if (ret)
-		return ret;
+	u32 tx_line_reset_period, rx_line_reset_period, period;
+	int i, ret, err;
 
-	rx_line_reset_period = (RX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
-	tx_line_reset_period = (TX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
-
-	unipro_writel(ufs, get_mclk_period_unipro_18(ufs), COMP_CLK_PERIOD);
+	/* The V9 PCS period rounds half-nanosecond ties down. */
+	period = (NSEC_PER_SEC + (ufs->mclk_rate - 1) / 2) / ufs->mclk_rate;
+	rx_line_reset_period = div_u64((u64)RX_LINE_RESET_TIME * ufs->mclk_rate, USEC_PER_SEC);
+	tx_line_reset_period = div_u64((u64)TX_LINE_RESET_TIME * ufs->mclk_rate, USEC_PER_SEC);
 
-	ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x40);
+	/* Keep another link startup from closing the override mid-sequence. */
+	guard(mutex)(&ufs->phy_lock);
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x40);
+	if (ret)
+		goto disable_override;
 	for_each_ufs_rx_lane(ufs, i) {
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD, i),
-			       DIV_ROUND_UP(NSEC_PER_SEC, ufs->mclk_rate));
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD_EN, i), 0x0);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD, i),
+				     period);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD_EN, i), 0x0);
+		if (ret)
+			goto disable_override;
 
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE2, i),
-			       (rx_line_reset_period >> 16) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE1, i),
-			       (rx_line_reset_period >> 8) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE0, i),
-			       (rx_line_reset_period) & 0xFF);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE2, i),
+				     (rx_line_reset_period >> 16) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE1, i),
+				     (rx_line_reset_period >> 8) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE0, i),
+				     (rx_line_reset_period) & 0xFF);
+		if (ret)
+			goto disable_override;
 
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x2f, i), 0x79);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x84, i), 0x1);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x25, i), 0xf6);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x2f, i), 0x79);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x84, i), 0x1);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x25, i), 0xf6);
+		if (ret)
+			goto disable_override;
 	}
 
 	for_each_ufs_tx_lane(ufs, i) {
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD, i),
-			       DIV_ROUND_UP(NSEC_PER_SEC, ufs->mclk_rate));
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD, i),
+				     period);
+		if (ret)
+			goto disable_override;
 		/* Not to affect VND_TX_LINERESET_PVALUE to VND_TX_CLK_PRD */
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD_EN, i),
-			       0x02);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD_EN, i),
+				     0x02);
+		if (ret)
+			goto disable_override;
 
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE2, i),
-			       (tx_line_reset_period >> 16) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE1, i),
-			       (tx_line_reset_period >> 8) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE0, i),
-			       (tx_line_reset_period) & 0xFF);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE2, i),
+				     (tx_line_reset_period >> 16) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE1, i),
+				     (tx_line_reset_period >> 8) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE0, i),
+				     (tx_line_reset_period) & 0xFF);
+		if (ret)
+			goto disable_override;
 
 		/* TX PWM Gear Capability / PWM_G1_ONLY */
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x04, i), 0x1);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x04, i), 0x1);
+		if (ret)
+			goto disable_override;
 	}
 
-	ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x0);
+disable_override:
+	err = ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x0);
+	return ret ? ret : err;
+}
+
+static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
+{
+	struct ufs_hba *hba = ufs->hba;
+	int ret;
+
+	ret = exynos_ufs_get_available_lanes(ufs);
+	if (ret)
+		return ret;
+
+	unipro_writel(ufs, get_mclk_period_unipro_18(ufs), COMP_CLK_PERIOD);
+	ret = exynosauto_ufs_config_pcs(ufs);
+	if (ret)
+		return ret;
 
 	ufshcd_dme_set(hba, UIC_ARG_MIB(PA_LOCAL_TX_LCC_ENABLE), 0x0);
 
@@ -2261,7 +2306,6 @@ static const struct exynos_ufs_drv_data exynosauto_ufs_drvs = {
 				  UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING,
 	.opts			= EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL |
 				  EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR |
-				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX |
 				  EXYNOS_UFS_OPT_NO_RX_SYNC_MASK |
 				  EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK,
 	.iocc_mask		= UFS_EXYNOSAUTO_SHARABLE,

-- 
2.43.0

