Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253391;
	b=hwJRdZQvlTAW+MzR5YkyOncTc9hplslO06e7+VVRjUWi63YAgbfFnUD45amMFwreuXSY
	 Knz59wLeATPb6p0njOIv7bzopKELBmzcQARZZmYQVwCIcDlEIGbieiBJGMLQKb7YTp3xb
	 e2+o6hZIUPhjBhmVlQh+ANAprLMG6GKzoNv00dMbqabOTB55CwPTa0my9KoXs151qMuvC
	 zZe4VD880yoji6+LkWQIc7ZalrtuyNxP2DTviJb/DRYZw91mG96qQf1u2BeDuONSaGFET
	 DXrTcHU3HyV57QtH9dSao5XS8TtmPftpwUsQwFI/h4h1SZd/svTvLvOtQv1y5Emb5RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/vzj0JXHhZ/cgt4IGoJYDGPGcvTrfgCpIoKZvtrx1pk=;
	b=HlnHFjDl6Op2QnMQrrcLXw7hLKZNCUgnB97u0bDGwhtPkqlPqvyznRDzm8iWzDDXg7gg
	 8uMSsoaAGkCbrRDzb57pBAeeNN0NEad0PP6XQo4ph0VtM/rumf1el2wD/KM6Q+6Yo6493
	 g6QLqMNCh8ZTuje1QS0ypgM0xL0/71UzgeyI18v+IqFuuzBVWAj/9hG0QzC4ac6GCrTrY
	 OaVBAn7LpRI6zWJ+KhBQ6MO1mslUaLGDwg0qDr0x0xYfwWWgSBXT+gahRoc4pGkrLoxM3
	 YYJiiVmHqvNNUkx2YcSwhW3U6V9CP8YxJ/f7JLSSzftROkFTa1etPvtmaBC9daEcQng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/KHCG2z";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593C7606A682
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 13:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 593C7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/KHCG2z
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso18489625ad.0
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 05:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253391; x=1797858191; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/vzj0JXHhZ/cgt4IGoJYDGPGcvTrfgCpIoKZvtrx1pk=;
        b=p/KHCG2zlSXOcXxFqmGo+w04E76AsjPKJBnIFQrhAr2QzTiFFxLDZZFgnoKvnwKxLD
         6DQnxt45M90VmjCZp+qAwopxEOXlzEHOOXkIebZlSO0BO2Vo1zXHu2J87YsZFA6ZsLnq
         5RfYzAbSY4WQub34gShyqvX+dKvwU4iNPsAH9iPqVzknGnCDBALU51XR5PXJgEbdqWSj
         eNry37jbQaVowdE8d0wFm9EjHgSEcRBgYEfuommPAmt9ljLv2B8jAD6lA2P9p2/1JxNK
         Gm5RhXZLM/VqPq3WmLHQhXwhAQZqbMVmqmGNrqIrlfQXWYJNLXMWw/L4N/tHBGL7H1AV
         jhSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253391; x=1797858191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/vzj0JXHhZ/cgt4IGoJYDGPGcvTrfgCpIoKZvtrx1pk=;
        b=PDTVsWNc2PBI4Tg5WrZG4h8/0eUscG5KAULn/tcx269mknCBxvs8zn1gylOJ5AANIa
         B1J2d3vFkEbP/WOVJT/oAdFg1Z+xVXwx6tmxHH2uLm42ty7foCG/ZXehJyERKi8W+GRd
         CbOna4zweE1x0wwRjsz4PwGAjRarStuR/bBkjM22j7cAoTyH0PS3EkRIc0uHQf24bEcG
         PYQKKxjqQkDRmgcTcSYNQVKPI7ge9fFMP4W8jBMoxgQDmrw0YEWVXLjwcncTCiCANOhx
         E6Qj9jsp8L6D97m3nTcSjXOLH8iM9q+Yv5KgOzRqwvQcpih0qYg6FmiT4CDDyN7QXIqg
         4T4w==
X-Forwarded-Encrypted: i=1; AL+hErHtSnJktxMdRgwtwdcb5W17rqexOg8LsnAJDET+NTBczRexXwnIY3PBwgRWhJRspBE0jMjdorqTYBX2@vger.kernel.org
X-Gm-Message-State: AB4q+uHFyCFxn2pBupf3AtnPN1YJGRTgSze+F0SBmydKSrkC9LVoDRNG
	Dk8ra0TxJ4s3SOP/fPIxiIDMVJRN4DcF8leWM/xXT7DRLftMt8hS5xfD
X-Gm-Gg: AZFdTZfOOKg8NRbjQ2HwqhJkwCrpbb9/oO2/42UOt5pBifNu4ehX/yK+cWtUE5WiGif
	+0xfefSutfiRIAdxn7gh6xhefrPGerz69cOeV8052mbCj6ns7j+EOiNQ2QYRDT2jTKbV/1tE6kM
	+iJWzpR3/tvyUtweWtSfOn2H74SjV+vtcYifYd9l7FOF4jJg+eKFczWnx00p4rYBnYrRLbp+yhd
	ko7H3UazNm7P27IQLjDPfSGLoRQfGY/4Pf2veHWjTzv9cumTRsvBrHoLbKrZQf2bSn8H1xGKy5R
	ZID+OS8IDZzd2kSyFqmK8K/Phypcc8JVjSASa1iEMDbtekkNbuTMMdK2E7DbZHIptz+PiGKT6My
	whxv9dtY17sEgSqsv4oKGvDhThNmduVqhDbHkuvJcAWPxCSK5nibIBWeEp+7Nbm0gLd/IUWh2LV
	Pv3G8lPJA4dqmBkdQLtfhCQYShwdVFDPrC1a5YwP6tjI1VkFQyb+BrnVrajSzBxXhGvDtI/DL+1
	6eNTgzdgmPdTJ+bFvxIjmnlzT9dj0q2R5cS6qGm0uc0GEw+PLZqDIKYwCH2I6VLlzOg3SWqHZ0U
	DBHkbGnBX++7SNsaHbGnPnRT1WA=
X-Received: by 2002:a17:902:db04:b0:2e9:5e06:3345 with SMTP id d9443c01a7336-2f49a802b2dmr49189515ad.2.1797253390433;
        Mon, 14 Dec 2026 05:03:10 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:09 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:49 +0900
Subject: [PATCH 4/6] scsi: ufs: exynos: Gate Auto v9 HCI clocks while the
 core clock runs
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
Message-Id: <20261214-exynosautov9-ufs-host-v1-4-e191348a384b@gmail.com>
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

On ExynosAuto v9, shutdown stalls when the clock-off callback
accesses HCI_CLKSTOP_CTRL after the common clock framework has
disabled the host clocks.

Gate the internal clocks before disabling the core clock and ungate
them after enabling it. Call the internal clock helper directly
during pre-link setup, where the core clock is already running.
Select the new callback phases only for the physical v9 host.

Fixes: cc52e15397cc ("scsi: ufs: ufs-exynos: Support ExynosAuto v9 UFS")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 36 +++++++++++++++++++++++++-----------
 drivers/ufs/host/ufs-exynos.h |  1 +
 2 files changed, 26 insertions(+), 11 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 7aaabc5183c0..9467077aa631 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -1142,23 +1142,36 @@ static void exynos_ufs_config_intr(struct exynos_ufs *ufs, u32 errs, u8 index)
 	}
 }
 
-static int exynos_ufs_setup_clocks(struct ufs_hba *hba, bool on,
-				   enum ufs_notify_change_status status)
+static void exynos_ufs_control_clocks(struct exynos_ufs *ufs, bool on)
 {
-	struct exynos_ufs *ufs = ufshcd_get_variant(hba);
-
-	if (!ufs)
-		return 0;
-
-	if (on && status == PRE_CHANGE) {
+	if (on) {
 		if (ufs->opts & EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL)
 			exynos_ufs_disable_auto_ctrl_hcc(ufs);
 		exynos_ufs_ungate_clks(ufs);
-	} else if (!on && status == POST_CHANGE) {
+	} else {
 		exynos_ufs_gate_clks(ufs);
 		if (ufs->opts & EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL)
 			exynos_ufs_enable_auto_ctrl_hcc(ufs);
 	}
+}
+
+static int exynos_ufs_setup_clocks(struct ufs_hba *hba, bool on,
+				   enum ufs_notify_change_status status)
+{
+	struct exynos_ufs *ufs = ufshcd_get_variant(hba);
+	enum ufs_notify_change_status phase;
+
+	if (!ufs)
+		return 0;
+
+	/* On Auto v9, the vendor HCI registers require a running core clock. */
+	if (ufs->opts & EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK)
+		phase = on ? POST_CHANGE : PRE_CHANGE;
+	else
+		phase = on ? PRE_CHANGE : POST_CHANGE;
+
+	if (status == phase)
+		exynos_ufs_control_clocks(ufs, on);
 
 	return 0;
 }
@@ -1173,7 +1186,7 @@ static int exynos_ufs_pre_link(struct ufs_hba *hba)
 	exynos_ufs_config_intr(ufs, DFES_DEF_L4_ERRS, UNIPRO_L4);
 	exynos_ufs_set_unipro_pclk_div(ufs);
 
-	exynos_ufs_setup_clocks(hba, true, PRE_CHANGE);
+	exynos_ufs_control_clocks(ufs, true);
 
 	/* unipro */
 	exynos_ufs_config_unipro(ufs);
@@ -2220,7 +2233,8 @@ static const struct exynos_ufs_drv_data exynosauto_ufs_drvs = {
 	.opts			= EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL |
 				  EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR |
 				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX |
-				  EXYNOS_UFS_OPT_NO_RX_SYNC_MASK,
+				  EXYNOS_UFS_OPT_NO_RX_SYNC_MASK |
+				  EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK,
 	.iocc_mask		= UFS_EXYNOSAUTO_SHARABLE,
 	.drv_init		= exynosauto_ufs_drv_init,
 	.post_hce_enable	= exynosauto_ufs_post_hce_enable,
diff --git a/drivers/ufs/host/ufs-exynos.h b/drivers/ufs/host/ufs-exynos.h
index 1c64d702f992..93d794272e29 100644
--- a/drivers/ufs/host/ufs-exynos.h
+++ b/drivers/ufs/host/ufs-exynos.h
@@ -246,6 +246,7 @@ struct exynos_ufs {
 #define EXYNOS_UFS_OPT_UFSPR_SECURE		BIT(6)
 #define EXYNOS_UFS_OPT_TIMER_TICK_SELECT	BIT(7)
 #define EXYNOS_UFS_OPT_NO_RX_SYNC_MASK		BIT(8)
+#define EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK	BIT(9)
 };
 
 #define for_each_ufs_rx_lane(ufs, i) \

-- 
2.43.0

