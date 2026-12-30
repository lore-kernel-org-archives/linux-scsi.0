Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627399;
	b=QPODtkvtkd/BkOjYkdFSdMinflfWOwJ4Cfl3fBt/IBxDZwGtRRtzzoPPfI6M12Ivij+R
	 sSFVgSlbyvNsxLaQfD4EuX4bfzhp021i16o5EDIYNL1Y65HPtl5tSuA6tgZFAk3jJovg8
	 0e7On2GYcTPJ73J+IAv9YgWOIt1eqWT0J/hzKt9LW3k0hsSQg8hAUFWn6HmF57qulK0zG
	 ignkM3gOVs14Aaxja95ESec/PSNl7o5MQdmmLLEt1JDUv+bh4BDYKVhZMU/smxx83FEhN
	 o2m4dn1p4Pt+Qv6KMbjdtc9Fk3g3aoYXq7XnQ/TmApbXtLpwrBfuH7vGcrrKuhIgE6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RvJEbXls/hzaHGPCgEyTjbkUHuret3OBnBy02M2lu6g=;
	b=atWTrET1wLzdsMU9+/nNwt4WxqmTWI29jfeV/chJ8X7BFxJF51BE44zxAljOa6tpdb8C
	 ZR10184pn693n59C9dJl8XQbmn2wZuxFTKhVRv81cHYOeHQYlgLhMwpTnZ4jU9KjT8oIe
	 /vwm4cFDT4QyLb89K29gimh2qRMdIBNL2lZN5cvzQ60YG1LLpkhk1jtciWMoeIkxy/sZt
	 3BecOL/TOaps/UUmrGNzK1yR69Cxy/eEYfKmhUMGsdOggJhAg/ghXpio7AW4RIb4HK63y
	 g4KP4cmAcF/YNKnErZyj0POE+Y1tFlQOLXSRRRNdxxmagrvmdrvlc8GM7VIL62pciAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=di4qt+7Z;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE641606A6AC
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE641606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=di4qt+7Z
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566eb60272so1100247466b.1
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627397; x=1799232197; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RvJEbXls/hzaHGPCgEyTjbkUHuret3OBnBy02M2lu6g=;
        b=di4qt+7ZqhK9MOaLBu4zNrR183HiG6FEc+P/Mf7GTUwlHlc7ozz6cJFWR7TxWnUZ20
         H1oBYg/C3Oqi5PHIH1Avp+aodiIU/yg74fw4Rstiw0Xoia7h2DPps14FXqSL3EQAmM+H
         3j89qzS79KRIBaX1FJoUrRp4OkPo/NXlVNkAfBIhmUGg+umuvOWb94GFSfJOe6IBcMJB
         XljKuzHqH15/CvMXpPdOw4RGq92azc0dzwUDMt+l6pHOm+SLEhxufU/gY1BAKVwRjXz3
         gzkFJhIFl9gewO9yigh8wEUOC9z3Pg3+ZWEuXiyPqZNcxyd9U1andpVWUP95yyJC2ogk
         TWUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627397; x=1799232197;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RvJEbXls/hzaHGPCgEyTjbkUHuret3OBnBy02M2lu6g=;
        b=rjN6nGGBlGagAd21VEWG89CF+VunHYJBgPK+gDUcVK1fXVedRDYv9hPKWZkNirfwm6
         a+yryr5hfIiRnRccrbVWJbTOjlOprGjDD6duuINE82TUFfG1GrBv1xqTFD+0g4xu28Sm
         /qSyH61C7zTnRRti6CsKKf33GkCiiyvqxD7ss2O8wLJjidJL9mT9RI24mELPRIMfnEDI
         8HW5zk/HEXUBN127RVzii8jFv34ipgM9nWrNqu5SUvp12LFiCK8r+1UoJFw8EZ7YTNUh
         L1tI8sR/04SZ9yMxNxd8wlP55qc8FbL2+tfr1JnxzBI6luMIC6coYF6wyuZ19gwpXu1G
         rGsg==
X-Forwarded-Encrypted: i=1; AL+hErHhQOrOaJLqkrLDxhB1JytZG7Ccx7B3G5p40MA3bt9SrHBfgJjFLcFucgbLNFW+5bCEeXO9KMQ1Wcvi@vger.kernel.org
X-Gm-Message-State: AB4q+uGWSaWGiWOerzl8XtvK2Ci48zDnboVnVXAVppqw9cD2WDgkGmeb
	QI2nW1IE2DsQVl1Q4m4QufwL6uoeLDBh1C7PPXvb4zfR5v4I79xhbZ3dOI2/tdMbeFM=
X-Gm-Gg: AZFdTZcGHrb/PYqVF8VuoN9QiUOU5h3aWOLmv6QXZFJQ8OqfhYz0FBq41Smn+BXegzD
	Hi3nl/0w9JUUHZhLKldQCoTvHXLxQzlnP7muYVhlHRb/uO68X8JM9BONuFF/O6SR6LtzZrxBW3r
	csR9E4SvlaiC+zAshMjBS3g4BRsDYPKyIY/DKI0J2jre8uhIXJQ024pIaY8/Ep3tVc7LkN+wgg7
	ZCP2ZrBIyTxBS4rS56a8vbjqsvaqtBDz4c1obZMHbpIndpvroTWUGtkpSscocujouI6DIpvhIwK
	lKBI/r7igRsi+vmiuMvqWra/3hsuLo4CUwISoLDwtYEi3fBK6D4kn7ncOrws2AcwiVh3OtQ0FxY
	ZDrc7HPZD2SQg09xAKa6PR8XVvZv5sBtNjQktXyduMi/1C/6O1N3g++zLnM7Yrn36X8n/n3RH9O
	E8Cp2SkeOECYF82xPcmzTmCArG+GASe8JRCCnz2QVqMcBHzMsVo58c6DHJFgKHFewp6duq4yH/q
	Yro6X32B7x7iyOwKcYlpEgx+uQ67zQyV9p6ESKF2AAwLIldKtTQxyKJYlSvHMhnCuvFCwkGEVvg
	vR+Whmjlanptb1+o1htUwCCIm7Bwpb0mbiSDaqjXBkLO+1hbVf4b+IPvOQ2khW3CmritT5rGO0w
	qH4H2o6c/ykujGkekCdEyt/43qHBTbYZMsPXYz5s=
X-Received: by 2002:a17:907:a289:b0:c55:8349:bceb with SMTP id a640c23a62f3a-c59ea7d4545mr1478040466b.12.1798627397366;
        Wed, 30 Dec 2026 02:43:17 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:17 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:10 +0000
Subject: [PATCH v2 05/15] scsi: ufs: core: allow more host quirks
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
Message-Id: <20261230-blazer-ufs-v2-5-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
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

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-samsung-soc@vger.kernel.org
---
 drivers/ufs/core/ufshcd.c     |  2 +-
 drivers/ufs/host/ufs-exynos.h |  2 +-
 drivers/ufs/host/ufs-qcom.h   |  2 +-
 include/ufs/ufshcd.h          | 57 ++++++++++++++++++++++---------------------
 4 files changed, 32 insertions(+), 31 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 24a2b8f14ccf..e228fa2f7a03 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -693,7 +693,7 @@ static void ufshcd_print_host_state(struct ufs_hba *hba)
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

