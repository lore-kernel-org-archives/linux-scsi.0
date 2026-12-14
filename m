Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253388;
	b=hBTx8ukjyizhVhw9hav9uVnF34gafTXfrSuYPLdGaLRdbcw0wC6Maoi+mJDTAnchFKeM
	 KJmwjynvDnLWSKN08fNxwNWxt/N0Y9o50Arrx6rxrDPyFLmlsfIrhN/eTPGr2LEiXMHnl
	 gq4JW8pUB5zV28fEdnNmIITaV7IZSJK8matAVhRHXbPZF+EFi22P2DwXw3AuV/EP5kD8o
	 DHgT82RolgfwBniTgQjDDLhdAnNthBUDq/bMpvDc8u0Coo5FDY0TOCqEzAb/9esmnL4Oi
	 UlJ3BfMeTIDjcrUdRUcpJW+ZZw6fODQq3oCw9l31Gp2vDyACq1FUyKktX8MhOnL6HuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cWb9oK4O39m2KQ1XZckXG4S3+w3wbKTqAbXja3pSLtM=;
	b=XDK5mtcgkwRLH+Yx8QSarC6Z3HvQgOEBlz+zGR1zLPWPo/wktFvbKNNZaZtoFc4KGWD/
	 SkEPBBn+sG04Iodw93AtOPfE3H6VSmGtjYTf66SCljEKbLAosNnOFIz6mfTJkIF1kil4c
	 95Ugd66y2DsEX8pAALROQJPrzAzskdE+SG7bqtMkLZ7Y4905fsukpv7PdCcxAdXYxDuAJ
	 55RMniJLGdRkVQHDIOedEcDth0sp01dhf0vDh+Ae+lAJHrS9vljiiE930il2gs7iS4JZa
	 YfADaRYbhs7buhMw39ci1GkEn69TIkjoTweG27yQmaVHDybnIdzIhOB3RXh7LMsBb2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDmOsFit;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C24606A680
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 13:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C24606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDmOsFit
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f49818eabfso23127875ad.0
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 05:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253387; x=1797858187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWb9oK4O39m2KQ1XZckXG4S3+w3wbKTqAbXja3pSLtM=;
        b=NDmOsFitRey9nnAld5o0+psFAbDhDf5og2sQ+z2BaIsx1fLpOCRObtPWCajZ5RXbAQ
         GG9ARlJvNeTILUsnhj2rNYdq71zjkpNPxtNw6lT1p4JgpXFaPVZFhN7i1AtK2Fr4yydz
         8eJny+uRYVWzZj72Q0nvD3YXloQAkQXV3cOefz/z4QkOAc248KrTWWHWe55uR3ubgr/c
         L5J9GGK2f2yRV13Do5b+vrxFbWZ1sXmHJy14o+PVqjPfTtg1YIeZfZbGoe8nUIQZQp1h
         NRsYqj0ZVg2BkQ8AnOxCKoiXTL4WFIalnyLy4tqH/5Tie2DahJuhQUhBLgribAK/sUvf
         ZFrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253387; x=1797858187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cWb9oK4O39m2KQ1XZckXG4S3+w3wbKTqAbXja3pSLtM=;
        b=YPGoODcr87HqjsmZRwmnKlbGPEFqEycO3r2A2LStQtt3WD5i3TjS5HX6iGzrXgaxJw
         zGnJfPunsKiE4Rp7QVgsLD9I/z+/FC6wGkM0J8y8Yf2yx4IuS8aIn0v3EzvInl4dyg46
         bcpUsGMlEEtbJ/GC6qYEk/xQ3SGmoUqkgRl6eDCo0nrQjlLO0uvcaH/SdRUAbsI9PmrG
         EJef6YM8ily/o4kHAd/9w1L5BUDBqST6ddGNzja22BsTQ9ZrSyNWY2XcFUnCrpT1HaWy
         7x8K5vwVDs2It7ecWoa12M8jjbaqEmTdzsS/NMRxObjcn4NqdtpNjl6nZSlvJMKaaJ4P
         tJsg==
X-Forwarded-Encrypted: i=1; AL+hErFfmTdmsVcDk3WhVPPTkJfwo6u8HN/tslNyU6ixbx1y4S8EO9aDtWU79PphzZC0d3dAT19uyH3iKWX2@vger.kernel.org
X-Gm-Message-State: AB4q+uHmEay3kSgFLAgMSZxCzJs/9aKuDauuUoPyreA4AS73FJlgXfFi
	SGGJBYXAr7tp4Qd3AvVB3gbqECLlPMlqS8l4ki5bPhyWhbLbpwuvZ+Jr
X-Gm-Gg: AZFdTZc1hr4zb0s8KwkEyh29cS9wQSJ0K/r66YYDDsnAST8LbupeqjC1kVYxd30t7Am
	BoPur5c4I1l2zew2u9VPxU5KLV2sublQVvioobdLIUmj/QyJbxuT3F/hCgqnJgTGeiBN6SbUjWw
	051aYuj7Gzgr8Z29VATVEcPqUKDr3mzx7kvyBi6ghNvjw92ZDO3I2xbzis6mjyCmFnJL3JHfgkA
	z50Dnzx5RHufvPIJpdLVcP2AlIwBO2hEAOiLzPOtiWtfhFDlEMiiyS/1NAn+f5sLelP7FRaZPoU
	k0zjyItBcki7OXG06OEJBJZ1w7qU28reSrfZwX4lMI1QkjBQkcY+MMZHo5rZICxGdKpanQkMO3U
	61dcPAudoXq9S5HbEMRemPxQRaAaDJ5P9/v97cjmRvMbZcPD2PcE3jl7v1SNSNd6XWgFVCwfWAh
	BLbe9BAQav6Nzwywz0GSpaWrWdvVsDcno3FKTxqFjs+uIOCQTQBhRt3D4A3qMZ4S4+Hg5yN8fko
	iIyq/qGhwJI6xST988nEIPGxMUBWSGFKG6XoKmXUE8pgzCQh6MN2wNl0xxkAy/Y3BznRlpN+hEs
	LcEXPxuhRcE3D78e2UfSjfosyNY=
X-Received: by 2002:a17:902:d512:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f4a973d410mr50934245ad.45.1797253386909;
        Mon, 14 Dec 2026 05:03:06 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:06 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:48 +0900
Subject: [PATCH 3/6] scsi: ufs: exynos: Skip RX sync mask programming on
 Auto v9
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
Message-Id: <20261214-exynosautov9-ufs-host-v1-3-e191348a384b@gmail.com>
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

On a two-lane ExynosAuto v9 link, the HS gear change reports four
failed local DME writes, two to PA_DBG_OV_TM (0x9540) and one per
lane to RX_SYNC_MASK_LENGTH (0x0321). The v9 HS calibration
sequence does not use these attributes.

Skip the RX sync mask sequence for the physical v9 host. Keep PHY
calibration on the HS transition.

Fixes: cc52e15397cc ("scsi: ufs: ufs-exynos: Support ExynosAuto v9 UFS")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 6 ++++--
 drivers/ufs/host/ufs-exynos.h | 1 +
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 8883dab17a7a..7aaabc5183c0 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -966,7 +966,8 @@ static int exynos_ufs_pre_pwr_mode(struct ufs_hba *hba,
 		ufs->drv_data->pre_pwr_change(ufs, dev_req_params);
 
 	if (ufshcd_is_hs_mode(dev_req_params)) {
-		exynos_ufs_config_sync_pattern_mask(ufs, dev_req_params);
+		if (!(ufs->opts & EXYNOS_UFS_OPT_NO_RX_SYNC_MASK))
+			exynos_ufs_config_sync_pattern_mask(ufs, dev_req_params);
 
 		switch (dev_req_params->hs_rate) {
 		case PA_HS_MODE_A:
@@ -2218,7 +2219,8 @@ static const struct exynos_ufs_drv_data exynosauto_ufs_drvs = {
 				  UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING,
 	.opts			= EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL |
 				  EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR |
-				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX,
+				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX |
+				  EXYNOS_UFS_OPT_NO_RX_SYNC_MASK,
 	.iocc_mask		= UFS_EXYNOSAUTO_SHARABLE,
 	.drv_init		= exynosauto_ufs_drv_init,
 	.post_hce_enable	= exynosauto_ufs_post_hce_enable,
diff --git a/drivers/ufs/host/ufs-exynos.h b/drivers/ufs/host/ufs-exynos.h
index abe7e472759e..1c64d702f992 100644
--- a/drivers/ufs/host/ufs-exynos.h
+++ b/drivers/ufs/host/ufs-exynos.h
@@ -245,6 +245,7 @@ struct exynos_ufs {
 #define EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR	BIT(5)
 #define EXYNOS_UFS_OPT_UFSPR_SECURE		BIT(6)
 #define EXYNOS_UFS_OPT_TIMER_TICK_SELECT	BIT(7)
+#define EXYNOS_UFS_OPT_NO_RX_SYNC_MASK		BIT(8)
 };
 
 #define for_each_ufs_rx_lane(ufs, i) \

-- 
2.43.0

