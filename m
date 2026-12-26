Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273160;
	b=LQ/HhldufsP/JCF+hAcufJGRFq0GLnReDVlGSnP5SzkQjykPWZ0ABdDIzCrFxkm+i5zB
	 /t+RLUFcYEdZK1zkVbboZNArOT8yEDgkr+9tDNA72hoa4M912hiBUdE9Q+lYXOtSruBsw
	 zGhseQGb/XL/lOM4OCwcnWE6xc5Q0ixFB9GwUedR+g7mJGTA/aVGa0aNbecgUgg4hKyvV
	 L0lDNVnplBnA6mqFCf+HanKJ5wkxHZbmqkZey4BfvxvD+/bJLG1RPmiOjZX9B23Waen4d
	 u9Bet3qpT6G3az3aYz6e0lW1t+UV01ljBULBShRR/Y+9hxrFIbyjliJGEIzfwYqo8JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=chpAaw6n1nusJ3MaLSMGg2HZpKJkbExqdnHT9INaq4Q=;
	b=EOZ5LljhiAvaRpSLpTMg4T4uSRC4UIvYwMBivxVSRx8iQKvXOZCr0SSOWkM39RZChF6j
	 586UbgG2uq8zdwKqLFo+RkJSdJm6C/G3HRyMaLDdMRlVSuF62Ckl9SIHeqIUQsLUDGHdH
	 r6uRyYAznogPpzAK4fnApsvi2LXOgAPrn4ZT3UppN6fVACABvRUbkM3dbfAsyvMkOKbX6
	 rgIfNG2HlxxXuT8yEUZZtvT0upMFTD/zcv9IbF4P3PlAaWcSnIVQRvZuKp5wviz6HKl2g
	 KqGOS1FLtwppo8KR81We/pSUWtPZJUJF6cwA0l/I9HkpJp9cGMswwbnS8h0yUkiNSKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SorurNRK;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3676E606A339
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3676E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SorurNRK
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so4161197a12.1
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273158; x=1798877958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chpAaw6n1nusJ3MaLSMGg2HZpKJkbExqdnHT9INaq4Q=;
        b=SorurNRKVx7KgbNnVhB/ERbzY4u+s3QcCrryTXEx2+kStZgFk+qxG2StP8RyyhcPbB
         slxYD9i2Vs+Bf//yZhj14SbRgOdW0n8Sk5sqsM02oNuFDaKSjkWTXXzQPbw7WSYrlxRH
         1NV0p2fmY8wIIAsEwrFBQI8a4pu9JaJMFJQRk/o/Wzbwm6UDRAhjSkzjxfezafxtRLWb
         97ZfsnWQMJObBojc0Uwrg7uGU6f7irqK8pOhA+YcaUjeoZrJpnoXIf5Uh8QGrcXXmYpH
         rYfNT0uBFA0aQ8YxVmx+6MlvHWuZ22UCpQRnlSnWgoYuy/1Xan3oTKO79yecG1Ma+hHP
         YowQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273158; x=1798877958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chpAaw6n1nusJ3MaLSMGg2HZpKJkbExqdnHT9INaq4Q=;
        b=t5dX97WqKBwdnb5JSq3/Fut1H1+vwl96wtyNElwHdE4vdzAMYJC2gDKs17Nni+5QVs
         WQ8kpUHUVAaMBxVZ/7wbsXWnYQHUTq83GPiKOVf2WnB9H31LMHMgjrUaiZsI+AHs1uEA
         U9nxsHwXfUzw0PiurJRm/pE5wJn/FzIs8wL2ojsQyEm4zkv8JVUktZcFqkYHW15G3seh
         yzN1vMiiQj2Zl5RsDUbKEuFkcGGpiSgSYxHIqtMaL+uQXp+YEt4A2U88JqiFLsJ7VEax
         hwyrsQxK6TdWGPiHfQcW7nVRgBLGyYqbk1EFZAJeofg80bA56T9ydMMmMQwz7fDS/LEL
         KxhQ==
X-Forwarded-Encrypted: i=1; AL+hErF6gGc9MtOq19HRONVv/xfR3hdXGrlmt+r1iodDYEFt1USIIDpzGxfJHtBBDVYOX/dvYMGwnSJ978Gx@vger.kernel.org
X-Gm-Message-State: AB4q+uGaMy4KKShaY2fnLSoSBgeIqnWJaVIU5BR0SCva8zzmzmJLrIqT
	VsuodjrUjP0EjdEYjfBwM4HUBujMGfp2nG9+pfzSGKTPdaFvcsejAcEHNG9gaRpeuPhYDg3KlDn
	zitSFGuU=
X-Gm-Gg: AZFdTZeuwJLyy7JEftF+2eZ/FK6oWySh6fuLRR30LKhkHbz/KB0obO7fNChoo2ysCRv
	W5F2CtmBpMR/9dXRpHeFaavoW6NhTwdleI7Gy3ALK9yZ6k7Nm0R46a/Qf+s4kUZvL/ct9Z4uZiU
	HXPCif3mtbla8BlO9yXpVbg1rr0p4e+vRuQaAkPkRnOreISx6CxCxy2RxLYL2giMeKU3SbLzlbN
	y79gTHOT4xb9rNR0Gl9JK4Hyaks6sW18gU93srgh8Tt3YdoW0z9O9Uj4GjD7P8VrIhaXFjvmvhW
	hMC5gOxmcc7tRzhxVLRKfrmjKF6BsQYrd+US1LjtRnTeHnfCnWf0VBUxwyRzx0GHRrS4mJ8lBLT
	0LkWTdumbklQew14u1eeobHzkPm224tWsmiGtiMB79oY8JueYXCTH+yqJ3ieKxP6LfgpYpPybJy
	eTic0l5zVI2pUzhobMvFYuz/ZQi/nbKVuIsuD2QqZKdN6B09xtnI8xOTBClFhA5w9SBoPBjk9AD
	0G9nw/aANoBIRTDwzTL0Pdnz8k61tbkZeW36uKd4YsSRt9N0cZER/LdVn6NwKV7e5z42Qe2qfe8
	i0BSSjGKIt3cvW/Ykt142xScS85tKLRO6C9Wdb+4zR4dvFhZ6J/cDEZX1DKcyYLdLuvpPMipxqG
	hKguyLcOymHPY4ZIkohZl1HKBs3MIloQ4PBQ96EU=
X-Received: by 2002:a05:6402:c4c5:20b0:6c3:5e28:16c0 with SMTP id 4fb4d7f45d1cf-6d2fcc6199cmr4814659a12.1.1798273158566;
        Sat, 26 Dec 2026 00:19:18 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:17 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:03 +0000
Subject: [PATCH 05/15] scsi: ufs: core: allow more host quirks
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
Message-Id: <20261226-blazer-ufs-v1-5-b40144510d55@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.15.2

enum ufshcd_quirks currently uses 27 of the 32 bits in
struct ufs_hba::quirks (reaching bit 28, with only bits 14, 17, and
29-31 free), so adding three more host quirks reaches bit 31 and leaves
only two unused bits.

Convert enum ufshcd_quirks entries from 1 << N to BIT_ULL(N), widen
struct ufs_hba::quirks along with the quirk masks in ufs-exynos and
ufs-qcom to u64, and update the dev_err() format string in
ufshcd_print_host_state() to match.

Making this core change now avoids having to widen the bitmask once the
remaining two bits are used as well.

Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-samsung-soc@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c     |  2 +-
 drivers/ufs/host/ufs-exynos.h |  2 +-
 drivers/ufs/host/ufs-qcom.h   |  2 +-
 include/ufs/ufshcd.h          | 57 ++++++++++++++++++++++---------------------
 4 files changed, 32 insertions(+), 31 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 76bfd0e8f3a0..81bdc7f66f57 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -694,7 +694,7 @@ static void ufshcd_print_host_state(struct ufs_hba *hba)
 		hba->eh_flags, hba->req_abort_count);
 	dev_err(hba->dev, "hba->ufs_version=0x%x, Host capabilities=0x%x, caps=0x%x\n",
 		hba->ufs_version, hba->capabilities, hba->caps);
-	dev_err(hba->dev, "quirks=0x%x, dev. quirks=0x%x\n", hba->quirks,
+	dev_err(hba->dev, "quirks=0x%llx, dev. quirks=0x%x\n", hba->quirks,
 		hba->dev_quirks);
 	if (sdev_ufs)
 		dev_err(hba->dev, "UFS dev info: %.8s %.16s rev %.4s\n",
diff --git a/drivers/ufs/host/ufs-exynos.h b/drivers/ufs/host/ufs-exynos.h
index abe7e472759e..2e2c2b435c52 100644
--- a/drivers/ufs/host/ufs-exynos.h
+++ b/drivers/ufs/host/ufs-exynos.h
@@ -179,7 +179,7 @@ struct exynos_ufs_uic_attr {
 struct exynos_ufs_drv_data {
 	const struct ufs_hba_variant_ops *vops;
 	struct exynos_ufs_uic_attr *uic_attr;
-	unsigned int quirks;
+	u64 quirks;
 	unsigned int opts;
 	u32 iocc_mask;
 	/* SoC's specific operations */
diff --git a/drivers/ufs/host/ufs-qcom.h b/drivers/ufs/host/ufs-qcom.h
index d2647695abe3..b8e663c2a4cd 100644
--- a/drivers/ufs/host/ufs-qcom.h
+++ b/drivers/ufs/host/ufs-qcom.h
@@ -368,7 +368,7 @@ struct ufs_qcom_host {
 };
 
 struct ufs_qcom_drvdata {
-	enum ufshcd_quirks quirks;
+	u64 quirks;
 	bool no_phy_retention;
 	const struct ufs_hba_variant_ops *vops;
 };
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index 41431b4c690e..b5327dc1d021 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -13,6 +13,7 @@
 #define _UFSHCD_H
 
 #include <linux/bitfield.h>
+#include <linux/bits.h>
 #include <linux/blk-crypto-profile.h>
 #include <linux/blk-mq.h>
 #include <linux/devfreq.h>
@@ -653,13 +654,13 @@ enum ufshcd_pmc_policy {
 
 enum ufshcd_quirks {
 	/* Interrupt aggregation support is broken */
-	UFSHCD_QUIRK_BROKEN_INTR_AGGR			= 1 << 0,
+	UFSHCD_QUIRK_BROKEN_INTR_AGGR			= BIT_ULL(0),
 
 	/*
 	 * delay before each dme command is required as the unipro
 	 * layer has shown instabilities
 	 */
-	UFSHCD_QUIRK_DELAY_BEFORE_DME_CMDS		= 1 << 1,
+	UFSHCD_QUIRK_DELAY_BEFORE_DME_CMDS		= BIT_ULL(1),
 
 	/*
 	 * If UFS host controller is having issue in processing LCC (Line
@@ -668,21 +669,21 @@ enum ufshcd_quirks {
 	 * the LCC transmission on UFS device (by clearing TX_LCC_ENABLE
 	 * attribute of device to 0).
 	 */
-	UFSHCD_QUIRK_BROKEN_LCC				= 1 << 2,
+	UFSHCD_QUIRK_BROKEN_LCC				= BIT_ULL(2),
 
 	/*
 	 * The attribute PA_RXHSUNTERMCAP specifies whether or not the
 	 * inbound Link supports unterminated line in HS mode. Setting this
 	 * attribute to 1 fixes moving to HS gear.
 	 */
-	UFSHCD_QUIRK_BROKEN_PA_RXHSUNTERMCAP		= 1 << 3,
+	UFSHCD_QUIRK_BROKEN_PA_RXHSUNTERMCAP		= BIT_ULL(3),
 
 	/*
 	 * This quirk needs to be enabled if the host controller only allows
 	 * accessing the peer dme attributes in AUTO mode (FAST AUTO or
 	 * SLOW AUTO).
 	 */
-	UFSHCD_QUIRK_DME_PEER_ACCESS_AUTO_MODE		= 1 << 4,
+	UFSHCD_QUIRK_DME_PEER_ACCESS_AUTO_MODE		= BIT_ULL(4),
 
 	/*
 	 * This quirk needs to be enabled if the host controller doesn't
@@ -690,77 +691,77 @@ enum ufshcd_quirks {
 	 * is enabled, standard UFS host driver will call the vendor specific
 	 * ops (get_ufs_hci_version) to get the correct version.
 	 */
-	UFSHCD_QUIRK_BROKEN_UFS_HCI_VERSION		= 1 << 5,
+	UFSHCD_QUIRK_BROKEN_UFS_HCI_VERSION		= BIT_ULL(5),
 
 	/*
 	 * Clear handling for transfer/task request list is just opposite.
 	 */
-	UFSHCI_QUIRK_BROKEN_REQ_LIST_CLR		= 1 << 6,
+	UFSHCI_QUIRK_BROKEN_REQ_LIST_CLR		= BIT_ULL(6),
 
 	/*
 	 * This quirk needs to be enabled if host controller doesn't allow
 	 * that the interrupt aggregation timer and counter are reset by s/w.
 	 */
-	UFSHCI_QUIRK_SKIP_RESET_INTR_AGGR		= 1 << 7,
+	UFSHCI_QUIRK_SKIP_RESET_INTR_AGGR		= BIT_ULL(7),
 
 	/*
 	 * This quirks needs to be enabled if host controller cannot be
 	 * enabled via HCE register.
 	 */
-	UFSHCI_QUIRK_BROKEN_HCE				= 1 << 8,
+	UFSHCI_QUIRK_BROKEN_HCE				= BIT_ULL(8),
 
 	/*
 	 * This quirk needs to be enabled if the host controller regards
 	 * resolution of the values of PRDTO and PRDTL in UTRD as byte.
 	 */
-	UFSHCD_QUIRK_PRDT_BYTE_GRAN			= 1 << 9,
+	UFSHCD_QUIRK_PRDT_BYTE_GRAN			= BIT_ULL(9),
 
 	/*
 	 * This quirk needs to be enabled if the host controller reports
 	 * OCS FATAL ERROR with device error through sense data
 	 */
-	UFSHCD_QUIRK_BROKEN_OCS_FATAL_ERROR		= 1 << 10,
+	UFSHCD_QUIRK_BROKEN_OCS_FATAL_ERROR		= BIT_ULL(10),
 
 	/*
 	 * This quirk needs to be enabled if the host controller has
 	 * auto-hibernate capability but it doesn't work.
 	 */
-	UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8		= 1 << 11,
+	UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8		= BIT_ULL(11),
 
 	/*
 	 * This quirk needs to disable manual flush for write booster
 	 */
-	UFSHCI_QUIRK_SKIP_MANUAL_WB_FLUSH_CTRL		= 1 << 12,
+	UFSHCI_QUIRK_SKIP_MANUAL_WB_FLUSH_CTRL		= BIT_ULL(12),
 
 	/*
 	 * This quirk needs to disable unipro timeout values
 	 * before power mode change
 	 */
-	UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING = 1 << 13,
+	UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING	= BIT_ULL(13),
 
 	/*
 	 * This quirk needs to be enabled if the host controller does not
 	 * support UIC command
 	 */
-	UFSHCD_QUIRK_BROKEN_UIC_CMD			= 1 << 15,
+	UFSHCD_QUIRK_BROKEN_UIC_CMD			= BIT_ULL(15),
 
 	/*
 	 * This quirk needs to be enabled if the host controller cannot
 	 * support physical host configuration.
 	 */
-	UFSHCD_QUIRK_SKIP_PH_CONFIGURATION		= 1 << 16,
+	UFSHCD_QUIRK_SKIP_PH_CONFIGURATION		= BIT_ULL(16),
 
 	/*
 	 * This quirk needs to be enabled if the host controller has
 	 * auto-hibernate capability but it's FASTAUTO only.
 	 */
-	UFSHCD_QUIRK_HIBERN_FASTAUTO			= 1 << 18,
+	UFSHCD_QUIRK_HIBERN_FASTAUTO			= BIT_ULL(18),
 
 	/*
 	 * This quirk needs to be enabled if the host controller needs
 	 * to reinit the device after switching to maximum gear.
 	 */
-	UFSHCD_QUIRK_REINIT_AFTER_MAX_GEAR_SWITCH       = 1 << 19,
+	UFSHCD_QUIRK_REINIT_AFTER_MAX_GEAR_SWITCH	= BIT_ULL(19),
 
 	/*
 	 * Some host raises interrupt (per queue) in addition to
@@ -768,13 +769,13 @@ enum ufshcd_quirks {
 	 * Enabling this quirk disables CQES and IAGES and uses per-queue
 	 * interrupts.
 	 */
-	UFSHCD_QUIRK_MCQ_BROKEN_INTR			= 1 << 20,
+	UFSHCD_QUIRK_MCQ_BROKEN_INTR			= BIT_ULL(20),
 
 	/*
 	 * Some host does not implement SQ Run Time Command (SQRTC) register
 	 * thus need this quirk to skip related flow.
 	 */
-	UFSHCD_QUIRK_MCQ_BROKEN_RTC			= 1 << 21,
+	UFSHCD_QUIRK_MCQ_BROKEN_RTC			= BIT_ULL(21),
 
 	/*
 	 * This quirk needs to be enabled if the host controller supports inline
@@ -783,14 +784,14 @@ enum ufshcd_quirks {
 	 * enabled, the standard code won't initialize the blk_crypto_profile;
 	 * ufs_hba_variant_ops::init() must do it instead.
 	 */
-	UFSHCD_QUIRK_CUSTOM_CRYPTO_PROFILE		= 1 << 22,
+	UFSHCD_QUIRK_CUSTOM_CRYPTO_PROFILE		= BIT_ULL(22),
 
 	/*
 	 * This quirk needs to be enabled if the host controller supports inline
 	 * encryption but does not support the CRYPTO_GENERAL_ENABLE bit, i.e.
 	 * host controller initialization fails if that bit is set.
 	 */
-	UFSHCD_QUIRK_BROKEN_CRYPTO_ENABLE		= 1 << 23,
+	UFSHCD_QUIRK_BROKEN_CRYPTO_ENABLE		= BIT_ULL(23),
 
 	/*
 	 * This quirk needs to be enabled if the host controller driver copies
@@ -798,7 +799,7 @@ enum ufshcd_quirks {
 	 * and therefore the PRDT should be zeroized after each request (as per
 	 * the standard best practice for managing keys).
 	 */
-	UFSHCD_QUIRK_KEYS_IN_PRDT			= 1 << 24,
+	UFSHCD_QUIRK_KEYS_IN_PRDT			= BIT_ULL(24),
 
 	/*
 	 * This quirk indicates that the controller reports the value 1 (not
@@ -806,27 +807,27 @@ enum ufshcd_quirks {
 	 * Controller Capabilities register although it supports the legacy
 	 * single doorbell mode.
 	 */
-	UFSHCD_QUIRK_BROKEN_LSDBS_CAP			= 1 << 25,
+	UFSHCD_QUIRK_BROKEN_LSDBS_CAP			= BIT_ULL(25),
 
 	/*
 	 * This quirk indicates that DME_LINKSTARTUP should not be issued a 2nd
 	 * time (refer link_startup_again) after the 1st time was successful,
 	 * because it causes link startup to become unreliable.
 	 */
-	UFSHCD_QUIRK_PERFORM_LINK_STARTUP_ONCE		= 1 << 26,
+	UFSHCD_QUIRK_PERFORM_LINK_STARTUP_ONCE		= BIT_ULL(26),
 
 	/*
 	 * On some platforms, the VCC regulator has a slow ramp-up time. Add a
 	 * delay after enabling VCC to ensure it's stable.
 	 */
-	UFSHCD_QUIRK_VCC_ON_DELAY			= 1 << 27,
+	UFSHCD_QUIRK_VCC_ON_DELAY			= BIT_ULL(27),
 
 	/*
 	 * This quirk indicates that Host supports TX Equalization Training
 	 * (EQTR) using Adapt L0L1L2L3 length which is larger than what is
 	 * allowed by M-PHY spec ver 6.0.
 	 */
-	UFSHCD_QUIRK_EXTENDED_TX_EQTR_ADAPT_LENGTH_L0L1L2L3	= 1 << 28,
+	UFSHCD_QUIRK_EXTENDED_TX_EQTR_ADAPT_LENGTH_L0L1L2L3	= BIT_ULL(28),
 };
 
 enum ufshcd_caps {
@@ -1171,7 +1172,7 @@ struct ufs_hba {
 	bool is_irq_enabled;
 	enum ufs_ref_clk_freq dev_ref_clk_freq;
 
-	unsigned int quirks;	/* Deviations from standard UFSHCI spec. */
+	u64 quirks;	/* Deviations from standard UFSHCI spec. */
 
 	/* Device deviations from standard UFS device spec. */
 	unsigned int dev_quirks;

-- 
2.98.0.rc2.307.g244b56dba8-goog

