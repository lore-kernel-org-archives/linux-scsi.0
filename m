Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626700;
	b=E1oJHPuIG1+VSnE4w7JVTrGzjAczICLlsF6c779Nu5qbml5P7b2/gloMSvHOb3fpAwY6
	 BgSvem2pxM7KMfhmZR3q2+kOBkq5vONySi8hpPDPTU89ukBz7TwiZ4jLHBLX1RCHgxc+E
	 rTvm+uHKnJxkeLeH06DjuJFF9ARev2X2Ey9l+Ldr3JHkQtWyjJjqwx4sxqUWoXQRztWQm
	 2/tbho+hZ7pmCeN+2t76PRYyIhTmotOLa2fGPL9UR2W2GjqtjH9X89m5NiyXIT4hk4jHf
	 aZ3p9R40Jy97R8PJPXvHcj/S2XoKHA3qozZzW/C2MHuRMm2TMdSYaeq5VozTN95ucGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=NbvcyHnfBh1PzVyfNr5mVq+nYfvld/O8DeH8jVNlMz8=;
	b=VM6GxsrqWZCuitI29T8LHL3BtbyP6p1UDXS5l2o8fg6d83KoNPFDvqMPpt4qYHXPTMbX
	 xljng0Tlb/JvmDjg4q8jiKkwIgtoKsULwAeDFG2Gz82mfQUwBPxG93OvH3IfFXxGBMkcw
	 IPtmzsCqYQx5XfaJwAnK9LsQBvtx1HXefcXMnLHvghbVO0gmFbtjsWlpSE4OHC7PH0SXP
	 YlkTajb9WY2YH/qVxOax4knK3HzqEKncVw88SnWBglum0J6pU4eY1bYpJpA1Z7092p7Cr
	 MR0vfb56chfx+/y6wsXSgaP5gpd1v4EIuHdHi8XOV3npKqcpPGy136VBqIb/AcpHJFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WpcoM1MA;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8B1606A691
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8B1606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WpcoM1MA
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c59da68672dso1126840566b.3
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798626698; x=1799231498; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NbvcyHnfBh1PzVyfNr5mVq+nYfvld/O8DeH8jVNlMz8=;
        b=WpcoM1MAMhkn7SRX9ouI/diq7gnbcaqRsQw00i7fPyIcfPo7ukBINVa0yUzqEJiCmk
         LCXkAALO7dxiOX31zJi2Tcs6scrG+lOamJyu7v5F4Jt2DJscbSvlFprgsYdFtKdMVqa0
         sMnJCLH7WFfwa1x6Z8d4VU0pEtKYzvkTEB4lpGsBKgSbL+PDBlv285gwaP5V44zkad4v
         DnQZN3RLNlemxjuGlABsHEBOi3RWYXfZxLhGczreMyDXNBOljB1g/MP/lE8mAtbbSf4E
         MYAIINjeBwsUUlvY/WX1FGAp+gUdmYf+/wUPQ7APgeEdfcj3uy61jCLvXRfsnCtCOtlK
         OeiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626698; x=1799231498;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NbvcyHnfBh1PzVyfNr5mVq+nYfvld/O8DeH8jVNlMz8=;
        b=BpYnFk/RcMpsNgPt1wJYmiTX98X4JbusZOhF2/bGZTjZUCQo3nupS4qG2GNonS5JYF
         V9TPOtZ4ZE3gjSdjgi1zxqxjz+dbTdaG2xgXtarj2HRNZlZbKFJlRpaHWEFr+X/+yNOW
         H4NDmvnuqvBxn2TBEyi5tDoz+6Huu5qPWWqIggglO6HyzljNfEgtsxeRdskOzenwvR5W
         XqEdaxIYYVqr0Dv4duWX6Pf3WEo/cp5xGuxd/YrNNYdf/HqMrLY3fh0cUg7gLBklMPs3
         /071paNGk8u66lbG1rGwUz7V5H0WW6umVZeBzB3Fa+bvzcUz7UsJo2bwZA4hR1sGZd97
         wqYA==
X-Gm-Message-State: AB4q+uFGPFs4cwJ/PVFK1G+lK6UngfpNiIBnJAPYgTjfEsnXa50XIiOh
	2BImhVNm9DyBa5RSNXLiDgWCsq5UTpW0Un+LGnXgnsaHRnfCmRYnoCrAS9lf1iBMSVQ=
X-Gm-Gg: AZFdTZexUluRpAqSwfsW3LhmpZbkV8Rz5/9qjGeisZR9aAFAUinb6+y9V1U9wh1RVwo
	ILVR8HDxd/gnMnZPfCREW1T4N8S8uk9wqmTVmzD8WR/lh1KzDbWK6VHPCbRKPDDyzRJ0SIgy52l
	INRyqUxyW2oSMAv9VYurEUfBFR2G4yiB7xHUmfyeifBJl6+P/fTVtCGGALwoe9dzuProuCVjFwn
	C5gjd0YRpQt3cueFYD89VshTzD70leZYmZzPnxfNCM0KLTXn73RnKddPt1YSNTMY29bKwazVFYv
	6UiIqMoPXnkek0akRE5Z+4Me1a55ZmZlLOEXuCuywCkF+IfzOfbquZYMyoJYAPcMdflvc7Xyx7A
	V0LWEYMmjdIwyjlj6sf6S3F2mUnqsCv5Hq5FVPnE33pxs+U4IUH0ANMM6UxzhGILhQem11UQNe1
	q5ymrWMHfOlj3fFHsHRpbAIUhewweKoLUCSDMq3UzyqBGBtT8LgCelczWT5q3sHkGEETv9kd/JX
	7iM4TlgduQcPJhVd3ujVzRzWmV9hGHYpcLa+LMmdg0/3Etasx5IA4sG64uWhMd3jLKJdATYU6H1
	CMc3w89H283uLlP3u6jP1hk8Pqqu08QijFscBL5yiR+jp28sc7lAStKrC72hgPtZ+7+Q6WO3AE1
	J41Pv0blKjvEZ6JoZOhQsMWFuL9NCfsK/FV3Mg3M=
X-Received: by 2002:a17:907:3e84:b0:c58:7560:6909 with SMTP id a640c23a62f3a-c59ea5fc8f8mr1483363366b.2.1798626698269;
        Wed, 30 Dec 2026 02:31:38 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm975822366b.30.2026.12.30.02.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:31:38 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:26:33 +0000
Subject: [PATCH v2 3/4] scsi: ufs: mcq: include submitted UPIU IID in
 REG_SQCTI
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
Message-Id: <20261230-b4-ufs-core-fixes-v2-3-7be11f7743e8@linaro.org>
References: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
In-Reply-To: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, 
 Sahitya Tummala <quic_stummala@quicinc.com>, 
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>, 
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Cleaning up a timed-out raw BSG or Advanced RPMB request with a non-zero
initiator ID in MCQ mode targets the wrong I_T_L_Q nexus.

ufshcd_mcq_sq_cleanup() hardcodes IID to 0 in REG_SQCTI even though
ufshcd_issue_devman_upiu_cmd() and ufshcd_advanced_rpmb_req_handler()
preserve caller-supplied non-zero initiator IDs in the submitted UPIU
header.

Cache the submitted initiator ID in struct ufshcd_lrb (resetting it to
0 in __ufshcd_setup_cmd() and recording req_upiu->header.iid for raw
BSG and Advanced RPMB requests) and include lrbp->iid in REG_SQCTI in
ufshcd_mcq_sq_cleanup() without dereferencing lrbp->ucd_req_ptr.

Fixes: 8d7290348992 ("scsi: ufs: mcq: Add supporting functions for MCQ abort")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 2 +-
 drivers/ufs/core/ufshcd.c  | 3 +++
 include/ufs/ufshcd.h       | 2 ++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index b64bfbd289b9..2b3de774474b 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -605,7 +605,7 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 	}
 
 	/* SQCTI = EXT_IID, IID, LUN, Task Tag */
-	nexus = lrbp->lun << 8 | task_tag;
+	nexus = lrbp->iid << 16 | lrbp->lun << 8 | task_tag;
 	opr_sqd_base = mcq_opr_base(hba, OPR_SQD, id);
 	writel(nexus, opr_sqd_base + REG_SQCTI);
 
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index c0665a1f83b1..98fdf072d76f 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -3014,6 +3014,7 @@ static void __ufshcd_setup_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 	memset(lrbp->ucd_req_ptr, 0, sizeof(*lrbp->ucd_req_ptr));
 
 	lrbp->lun = lun;
+	lrbp->iid = 0;
 	ufshcd_prepare_lrbp_crypto(ufshcd_is_scsi_cmd(cmd) ?
 				   scsi_cmd_to_rq(cmd) : NULL, lrbp);
 }
@@ -7777,6 +7778,7 @@ static int ufshcd_issue_devman_upiu_cmd(struct ufs_hba *hba,
 
 	/* update the task tag in the request upiu */
 	req_upiu->header.task_tag = tag;
+	lrbp->iid = req_upiu->header.iid;
 
 	/* just copy the upiu request as it is */
 	memcpy(lrbp->ucd_req_ptr, req_upiu, sizeof(*lrbp->ucd_req_ptr));
@@ -7940,6 +7942,7 @@ int ufshcd_advanced_rpmb_req_handler(struct ufs_hba *hba, struct utp_upiu_req *r
 
 	/* update the task tag */
 	req_upiu->header.task_tag = tag;
+	lrbp->iid = req_upiu->header.iid;
 
 	/* copy the UPIU(contains CDB) request as it is */
 	memcpy(lrbp->ucd_req_ptr, req_upiu, sizeof(*lrbp->ucd_req_ptr));
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index 507caab8316d..fda437491eaa 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -161,6 +161,7 @@ struct ufs_pm_lvl_states {
  * @scsi_status: SCSI status of the command
  * @command_type: SCSI, UFS, Query.
  * @lun: LUN of the command
+ * @iid: initiator ID of the command
  * @intr_cmd: Interrupt command (doesn't participate in interrupt aggregation)
  * @req_abort_skip: skip request abort task flag
  * @issue_time_stamp: time stamp for debug purposes (CLOCK_MONOTONIC)
@@ -180,6 +181,7 @@ struct ufshcd_lrb {
 
 	int command_type;
 	u8 lun; /* UPIU LUN id field is only 8-bit wide */
+	u8 iid;
 	bool intr_cmd;
 	bool req_abort_skip;
 	ktime_t issue_time_stamp;

-- 
2.98.0.rc2.307.g244b56dba8-goog

