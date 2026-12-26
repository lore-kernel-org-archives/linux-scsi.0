Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272265;
	b=GWWNhsPZTnI2KVZIsCQjbh9TtldK1j0V+Omdrglq8KHYcq1IQC5kCj2wIlWxOor2A1Tc
	 X55GFgQ+y+t/pPHIRYdv/AtZBUT0R74Fdd7M/xd2eWKLzvseAkqPOCZLo7XRZH8EEWqOz
	 ze7oXef5r3ENt5NSy7nuGhD/LApWm5gvLQkKC1xua07xaMFhCQZ9pOaKMlXc1hIAlDIc4
	 ETHH/N0qqRbV4VJVVu9NqXwm+8TfL3CmasF22wSlgM5xRXY6pwsjttOtEVSZsJo+F8lPL
	 rwaAzZw1jjw8qAp2imWf/XjfTCjEyE9Q2hrFux+/g/VkGizUNTvMQwUYKHsAcnfhI0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=s+tEa/0Jc7Dh06EWlwDLl3sF3KwDg3zl5p8MkoM2EuA=;
	b=1WUyrFWP4d9Zcd/KQZ/V37EJPi55dFBXBBXYi6XGdb2IYX5dXp508AHRWI3ZZXsMsF4F
	 jzAQQL5juFHCD2OFbhtMOejKX/XOVj8mtG6dEkmqozrJXQPyk7CBk5Fi8ABJ/5PQTFWaM
	 QyKym+rpzUFGuX78VdbbJd9DuDDrrnCBzEMRtyArm8aNfZf4CjYBL333BVjBdY6OxyNvb
	 RhpinCFxw/Taix+aMjxuTIx6Ee15GmpTNVVuQ8Ip2B5ScqWTw/mjyK73X34i9pIdQiBog
	 GAYFE9GsbIMdLbSz/sOPHOOTk5mAIOKHcUW6Ub3Z9PryxSTG2WMOt6xDDtUEMqKELtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q6EyoOrO;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13A0606A31F
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C13A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q6EyoOrO
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso757510a12.3
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798272263; x=1798877063; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+tEa/0Jc7Dh06EWlwDLl3sF3KwDg3zl5p8MkoM2EuA=;
        b=Q6EyoOrOdSlypjCgGpl22W4blT2cyGRMlfzUhCBWM4H3CEPaM2RdBN8BaAn9N4FwUx
         bm3JQ8KX7zaiqhdM7auRzqxL9vVy5cqyltoKlk5DU1ni9+oYqWNMBqh6XDUC7rCyhMZE
         u1njEIzss3AoZl+ecK5S6KYAtM+UZL5CmjR7P4cc/eNaZou18HSs1TKZPGxhDvmOOrnm
         VWHmS7tCnFhxoSVnKLNKsASiOvkiBij6g+5Qj07Zs18ONj2vXxTKnRmq1T7DyAqjmhqP
         yhqvyMKPInUB/yjDsz/F8chQwrHjBCJTSB0Ix7yclCw5g/RgOdWpv164+q0aa1ACI1Dx
         niDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272263; x=1798877063;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s+tEa/0Jc7Dh06EWlwDLl3sF3KwDg3zl5p8MkoM2EuA=;
        b=M+mISAsNoijRycqmPXUXeKeIeC85agLRGMfUhh9fDp8x6n0eTQb6XJxasIkapCNJa3
         2CJgqcM6B50FPwRWJijH0g+ZI5i2MAguuJqdZavvYX2bHFCp4hss20m+kPP54dlWi96b
         bHzn9VPh0YYUKAU0SFrY7pYJ5oqYbImUjeQp0Q1/tQbXtavn6FzaaSQ4oGfdiArgddZj
         veEIp86oNvvb2jPdUyiDGmDUFIycbPyeiNqHuiyJewRyklkNriPwmf3QRF4r5Fty1Z/w
         F9+G2eau4F0TFALnJL6dcyIJTz/PMpPiMKA/mDb9bVoZKHZQkelWGHYOlJhwIILgyS7h
         EDOw==
X-Gm-Message-State: AB4q+uG36cNHkCNMVsrMDZkYstjJ3YVAoF0UIwCJ3gEpeSo/RKRkarUN
	AC8RDBnEDMKlP7VDy/WejHXzDzWYfLKPEsH71dmvFNJPkcog6ccYDp1vzkuSkspYtYs=
X-Gm-Gg: AZFdTZeWlk1aoKATWjGd8DgdApkmRwvCPAZDiCC5Ls+rPCfKP9iwb8m8osfOAepZnaA
	u9EHXjGOrtlY7YQMwYSwsYtdRbNEfBPgFrRLqypNNJtr18PuYEF5y5IIhF82D5o2WoVmz/dB6fq
	9Kh1sJ1wFmdyMNd5hDRfA1x/w6WO/EFQ+yDukGadOqs/izD5V4ah69Nh++oAapw0u0tyTtQwM+J
	7sl6rWBvyFn0wQqyF0qIbYS2u83JAsLBwtnp54uNJynnBcV+aqizkHk2OQ+WAkRDpPblNCHY6ae
	quybUsO61i0u+qjriz8hQY2Rdgos8kfH0ezXEEGX0tqw5Ou6qlvLC9VL+DpdDftjWpE6b2E2zGE
	IEvwXor0rxR1NK7LyFnR5foVU0Z4GGy9KO2ghtdxdfzGQG1cu2QdNEQESSzut+fPZ9KCJtzTlTH
	MIJ39F86LuqbbLSZvIYxhcoGHN2XiqSGGsWomboECHj689xxRhFCekMVcI0ucSv7FnxUIhOMPOr
	yQzwCedXgjDCJ99Q2ez3CKwETvEO6UeIwWsr5hHhI1gfctPbv6UbeG10++iC+cDKM/I5b3663ND
	+RVf7cL5veaoKWajQHjyEoBWp1eiXweFCdcJqEp1DI0mO99YasD2kqahhtj6oX4Uv3ZVPUwWbWn
	E67jbHtTMWesoVtfPJCalnLg4vqLPM3yZyW7X8Lc=
X-Received: by 2002:a05:6402:4596:b0:6d1:f290:a8f6 with SMTP id 4fb4d7f45d1cf-6d2ff8cab69mr7308244a12.20.1798272263100;
        Sat, 26 Dec 2026 00:04:23 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm4175178a12.4.2026.12.26.00.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:04:22 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:04:14 +0000
Subject: [PATCH 4/4] scsi: ufs: mcq: include submitted UPIU IID in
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
Message-Id: <20261226-b4-ufs-core-fixes-v1-4-489c59519a1e@linaro.org>
References: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
In-Reply-To: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, Dolev Raviv <draviv@codeaurora.org>, 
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
index 863e7b97d911..5d3b30a30b6d 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -603,7 +603,7 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 		goto out;
 
 	/* SQCTI = EXT_IID, IID, LUN, Task Tag */
-	nexus = lrbp->lun << 8 | task_tag;
+	nexus = lrbp->iid << 16 | lrbp->lun << 8 | task_tag;
 	opr_sqd_base = mcq_opr_base(hba, OPR_SQD, id);
 	writel(nexus, opr_sqd_base + REG_SQCTI);
 
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 152d0ca3e9cb..76bfd0e8f3a0 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -3017,6 +3017,7 @@ static void __ufshcd_setup_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 	memset(lrbp->ucd_req_ptr, 0, sizeof(*lrbp->ucd_req_ptr));
 
 	lrbp->lun = lun;
+	lrbp->iid = 0;
 	ufshcd_prepare_lrbp_crypto(ufshcd_is_scsi_cmd(cmd) ?
 				   scsi_cmd_to_rq(cmd) : NULL, lrbp);
 }
@@ -7780,6 +7781,7 @@ static int ufshcd_issue_devman_upiu_cmd(struct ufs_hba *hba,
 
 	/* update the task tag in the request upiu */
 	req_upiu->header.task_tag = tag;
+	lrbp->iid = req_upiu->header.iid;
 
 	/* just copy the upiu request as it is */
 	memcpy(lrbp->ucd_req_ptr, req_upiu, sizeof(*lrbp->ucd_req_ptr));
@@ -7943,6 +7945,7 @@ int ufshcd_advanced_rpmb_req_handler(struct ufs_hba *hba, struct utp_upiu_req *r
 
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

