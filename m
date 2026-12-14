Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253395;
	b=EQg8Pi1cnIO4o3QVM2m8MF16Xmj37AV72lhhNaOnkFulmFBi+peaiq1XI1Nb9yjqlwjb
	 xCybbgLZPgch2+xwz8fsJA/fZYxv45QnakjzN2xU80ByBO3oIXhtRFiKxRJdobMfx/1lo
	 ZntdPy934YJprWjvIRdvrXiUz5HnCPTyKS4jW2MF9qSlTSETC9t9WpbEIEiQxOhu49by1
	 tjKbW2JqZl5tQjSxIfW1t2An2f/85sGNPqlOcAZER+Ejxb7o9DoJTycEsTHfdIN+r+6OS
	 fDJrlnL4S8WH0vw7UcN8AnxSp33Y8GBDlytsO3wmXhYygH1PSwwGJW62/VBRK5fES5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9gb9leVq7swHOL/OgJFZukq15LmfF1/mXrkVayQb+yg=;
	b=f4ljJtFRVqeOj0aUvp9v+qpyQZ2DurOE/8URAR3gHIeb8pUzf6JhNPbT8om8Uqye8uao
	 TOTP2Xq0EyrFeUdhp6fmW30TGXysxFcMi1a641OQKWhm73wrjDWinYM5vpDURQwtCNnxz
	 OpVo+Vb6B8PPsamMWW4cgLzik56LmEZIbV0wCH9U/n0OylOkMfAnL/d6mHHV5NlrtDAxA
	 nUvmGEPD7BTUwd5GXZvDtxKYECDI/2/taxouMLXC7DH0dVc8WuE947clJwafOFvfU38kM
	 mbP7VzGIcWGqHyKRbnh/Po2m9dcJ5SWcGmfWpldly2uUuXIyKwaBKH7r4NJCev8rhDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5nrJaTb;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73E0606A331
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 13:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C73E0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5nrJaTb
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f03eeda984so18190965ad.2
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 05:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253394; x=1797858194; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9gb9leVq7swHOL/OgJFZukq15LmfF1/mXrkVayQb+yg=;
        b=a5nrJaTbTGWs4d93Y2ER/IGCs46ipxxbIuQ+Rc1NpZo6wLZis89Cq/DVYFlkrCzf4E
         xxjW9i1lP+CrbS4n9D9iDwNbpEk0byTXTKCRDjgtQh/i/SaUk32RpwaePLHGx0lC1dxf
         wECTELxP53+fBuDlEskCyfy3laOQltlGPwAmS3DV5p+0Ta73TmUUsM/m9qaNyA42lejw
         QJKg5/oKNCrpcUNnkyyZwrVuKIFyZu63cK05YhtzifPHPAQdYZxOoDHKwYN/zIXfYXdA
         WZc47NpH6+s7Ib2hAmNvlXHRb+DfbneY3EMkF3o0VSQclXW27YgyDDbktC+7jbVCJKdD
         v9RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253394; x=1797858194;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9gb9leVq7swHOL/OgJFZukq15LmfF1/mXrkVayQb+yg=;
        b=kVtpeK9FtoC23NICEYCkpPrlfBtzdk1xRscKZ3VxQXZBCBt1dT4qUtbJLCu8gs4/10
         EQW9fX17iBEB7igegHUFJfvDTRXUcFN9t5WYePYLgEkfu8ZynsXq7d4Z3zR8L/jCHm+Y
         I+NGYGYDXGo84stbNDR8MarbNz0lBHMBW6D+2xWwKJI1DksZfUqJ9b/B9QX+22EPUcHc
         jZkKGQevhEEQxsRXxPl/myyqgf2VN/UMiWV/gELHtnpzkEORn9tg08vk+JdzsR9DZTKP
         JY0cqgTh7S8mOwsarULtuA2FIzOONMUXSjm8OADXHKb07gfVg9kVsrOheatFkns1GCiI
         UUwg==
X-Forwarded-Encrypted: i=1; AL+hErEmQ2bXXioTZWY0skJ3ZA4kmGNajLNGp348f4pkvaqMDgISVQl1OjtgEUnDQ1DmZmQh6vb5j6dr2duc@vger.kernel.org
X-Gm-Message-State: AB4q+uH49YxR+un0wZ+RN84MCTGynxwiWeGAI3wwtgsVWpgcOhFHBic2
	VfPv+i8UTi6BfhFn7Tak+L4k0lJ+wS6hfHVhL/VM5uPJszb0qPjjEx8l
X-Gm-Gg: AZFdTZc9vGesEu+RjKi4TSwVu3XqicXqMC8Apd2I6ZpZ7UsxeyGSu5yUuf9mVuKZORf
	3JoJU7Gt0OEHKEKq+7wRgeqraFMxxakqmb4WYvzt8txGs7ya9I40LiA0LJQWUDcUT3BkebZiBWa
	FQBFmoWAScFrDtlgCm+Xc3efBVE+rMg7eKbmNiBy6NBdc//roqTd/bq0n7ykmDVVartbGyvej9b
	V+KVW9WWLYw1A9E2LwU++KVmIk4QHbS5ycNK8k8N9lCRLxG8TpSVxlnzRctlJIEyn1PlsA2/8MK
	E6F+hzPHjDBXsRbegM1tgBVDWZ1XqcHNs+Sp30aeWg8qr6Dma1ej3nfBVynOGnByvXru9QWyN8E
	NGb7PfvoL5Rg1SDsSmanNSaJrUn5DMWxu73sXshyrtyKyzOtMEWDrZYmEPDRplgfGSAxQLnTg1T
	lWdutWWtMVA8PIH1J04tZWyz4gV2d43WWxadseue9MpLEbvLHvqzjx8zl/3woQsehG2JjUazPzC
	CLPbeKfUx9B2XL+5bRrr6En5z3Nx/7tP6Z7vIIdhbC4jBPU0smUrDI99gUCfQQTfwtJS4NdA7qd
	GeVofe2Z4yiDTfkvUR2aZs3pKadxB2IrPLSi4Q9ZCKl+fFEihA==
X-Received: by 2002:a17:903:120d:b0:2ef:e044:290c with SMTP id d9443c01a7336-2f4a92b94e6mr48619725ad.25.1797253393994;
        Mon, 14 Dec 2026 05:03:13 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:13 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:50 +0900
Subject: [PATCH 5/6] scsi: ufs: exynos: Track the PHY references held by
 each host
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
Message-Id: <20261214-exynosautov9-ufs-host-v1-5-e191348a384b@gmail.com>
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

Suspend can power down the PHY while the host still holds its
initialization reference. If link startup then tests power_count to
decide whether to call phy_exit(), it skips the outstanding reference
and takes another one with phy_init().

Track the initialization and power references held by this host
separately. Update each flag after the corresponding PHY operation
succeeds, and release any references still held before reinitializing
the PHY.

The PM callback and the UFS error handler can both reach this code.
When pm_op_in_progress is set, ufshcd_err_handler() calls
ufshcd_link_recovery() before taking host_sem. Recovery starts the
link again and drops the old PHY references in exynos_ufs_phy_init().
If runtime suspend is powering down the PHY at the same time, both
paths can see phy_powered set and call phy_power_off() for the same
reference.

The PHY core mutex serializes the two power-off calls, but each call
still decrements power_count. Hold a per-host mutex from the flag
check through the PHY call and flag update. Keep it across the entire
exit and reinitialization sequence so a PM callback cannot take or
drop a reference midway through that sequence.

Fixes: 7f05fd9a3b6f ("scsi: ufs: exynos: Ensure consistent phy reference counts")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 75 ++++++++++++++++++++++++++++++-------------
 drivers/ufs/host/ufs-exynos.h |  6 ++++
 2 files changed, 58 insertions(+), 23 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 9467077aa631..0424edede80d 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -1064,38 +1064,62 @@ static void exynos_ufs_specify_nexus_t_tm_req(struct ufs_hba *hba,
 	}
 }
 
+static int exynos_ufs_phy_set_power(struct exynos_ufs *ufs, bool on)
+{
+	int ret;
+
+	lockdep_assert_held(&ufs->phy_lock);
+
+	if (!ufs->phy_initialized || ufs->phy_powered == on)
+		return 0;
+
+	ret = on ? phy_power_on(ufs->phy) : phy_power_off(ufs->phy);
+	if (!ret)
+		ufs->phy_powered = on;
+	return ret;
+}
+
+static int exynos_ufs_phy_exit(struct exynos_ufs *ufs)
+{
+	int ret;
+
+	ret = exynos_ufs_phy_set_power(ufs, false);
+	if (ret || !ufs->phy_initialized)
+		return ret;
+
+	ret = phy_exit(ufs->phy);
+	if (!ret)
+		ufs->phy_initialized = false;
+	else
+		dev_err(ufs->hba->dev, "failed to exit PHY: %d\n", ret);
+	return ret;
+}
+
 static int exynos_ufs_phy_init(struct exynos_ufs *ufs)
 {
-	struct ufs_hba *hba = ufs->hba;
-	struct phy *generic_phy = ufs->phy;
 	int ret;
 
 	ret = exynos_ufs_get_available_lanes(ufs);
 	if (ret)
 		return ret;
 
-	phy_set_bus_width(generic_phy, ufs->avail_ln_rx);
-
-	if (generic_phy->power_count) {
-		phy_power_off(generic_phy);
-		phy_exit(generic_phy);
-	}
+	guard(mutex)(&ufs->phy_lock);
+	ret = exynos_ufs_phy_exit(ufs);
+	if (ret)
+		return ret;
 
-	ret = phy_init(generic_phy);
+	phy_set_bus_width(ufs->phy, ufs->avail_ln_rx);
+	ret = phy_init(ufs->phy);
 	if (ret) {
-		dev_err(hba->dev, "%s: phy init failed, ret = %d\n",
+		dev_err(ufs->hba->dev, "%s: phy init failed, ret = %d\n",
 			__func__, ret);
 		return ret;
 	}
 
-	ret = phy_power_on(generic_phy);
+	ufs->phy_initialized = true;
+	ret = exynos_ufs_phy_set_power(ufs, true);
 	if (ret)
-		goto out_exit_phy;
-
-	return 0;
-
-out_exit_phy:
-	phy_exit(generic_phy);
+		exynos_ufs_phy_exit(ufs);
 
 	return ret;
 }
@@ -1622,6 +1646,7 @@ static int exynos_ufs_init(struct ufs_hba *hba)
 		goto out;
 	}
 
+	mutex_init(&ufs->phy_lock);
 	exynos_ufs_priv_init(hba, ufs);
 
 	exynos_ufs_fmp_init(hba, ufs);
@@ -1653,8 +1678,8 @@ static void exynos_ufs_exit(struct ufs_hba *hba)
 {
 	struct exynos_ufs *ufs = ufshcd_get_variant(hba);
 
-	phy_power_off(ufs->phy);
-	phy_exit(ufs->phy);
+	guard(mutex)(&ufs->phy_lock);
+	exynos_ufs_phy_exit(ufs);
 }
 
 static int exynos_ufs_host_reset(struct ufs_hba *hba)
@@ -1869,8 +1894,10 @@ static int exynos_ufs_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
 	if (ufs->drv_data->suspend)
 		ufs->drv_data->suspend(ufs);
 
-	if (!ufshcd_is_link_active(hba))
-		phy_power_off(ufs->phy);
+	if (!ufshcd_is_link_active(hba)) {
+		guard(mutex)(&ufs->phy_lock);
+		exynos_ufs_phy_set_power(ufs, false);
+	}
 
 	return 0;
 }
@@ -1879,8 +1906,10 @@ static int exynos_ufs_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 {
 	struct exynos_ufs *ufs = ufshcd_get_variant(hba);
 
-	if (!ufshcd_is_link_active(hba))
-		phy_power_on(ufs->phy);
+	if (!ufshcd_is_link_active(hba)) {
+		guard(mutex)(&ufs->phy_lock);
+		exynos_ufs_phy_set_power(ufs, true);
+	}
 
 	exynos_ufs_config_smu(ufs);
 	exynos_ufs_fmp_resume(hba);
diff --git a/drivers/ufs/host/ufs-exynos.h b/drivers/ufs/host/ufs-exynos.h
index 93d794272e29..67aff9797b43 100644
--- a/drivers/ufs/host/ufs-exynos.h
+++ b/drivers/ufs/host/ufs-exynos.h
@@ -9,6 +9,8 @@
 #ifndef _UFS_EXYNOS_H_
 #define _UFS_EXYNOS_H_
 
+#include <linux/mutex.h>
+
 /*
  * Component registers
  */
@@ -213,6 +215,10 @@ struct ufs_phy_time_cfg {
 struct exynos_ufs {
 	struct ufs_hba *hba;
 	struct phy *phy;
+	/* Serialize this host's PHY references across reset and PM. */
+	struct mutex phy_lock;
+	bool phy_initialized;
+	bool phy_powered;
 	void __iomem *reg_hci;
 	void __iomem *reg_unipro;
 	void __iomem *reg_ufsp;

-- 
2.43.0

