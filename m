Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273162;
	b=a3D4+yYTifoOugPFr1pLnTQOQmq6sZ26BLN1DUTudv/OWvBAOCVM1llaP1G7YfYeR8wY
	 GhGJ0FGIoqgQNodz6O6jtNSFWHvtky4+DATJRucys8QI79a+h5om0DpUHirt1/4Wlobbw
	 JZ9xOV1kaZXR9qFgBDAkmGryHa2VA+Ys7ZPv91LCj7XsFVKW84rr0uNGDVIg9lnCuGTss
	 1vxHwWgUCCnFPIYw5ELXqsDAPJBUHftEl/Zs8jYuEYjIE9kr7/H5+x9iUHQs6p46WFSa9
	 1e+1j9geTFFNE3NuSkD7bFMhJdkhdfCJAegoKIBC4I0Cg3JF34n3Ge4JN3mSwgJg4/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BCWPl49qFYcW0Md2E1C99ScZMMqlVL0gkw4NJkfFkng=;
	b=QYAMiwLuL92FULbnaB/5Z7SreUp6PJGQaZRTQioR39yhISJzbP6WvSvoAvDC4FJmxwOm
	 Pb3GcewwYBlYuSQd+fJn0ycUno0lhs+Lz00v/X03IVn71oc866GuTbvtxPuDtiwwWDIxa
	 OxdyDJC5wjzeAZ2Xvhr7/tCaJFgmlR0mqOFO1ChJ3sdB74LJuOifzcuRSDtCJY4C3NvhA
	 Slih/SEHagXAXjRWw5sjAOjclE3OxZaeCz5TpaS1dPLUhRlfjP+U1oPcctgiFbAmEgqw0
	 LYUYxAKgm0gd4A+4zpNVDUHIID4De6PloPRnHtnmgvkqLaUp45vEsKgsucR+e2HsdHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NCFfp8WF;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B01606A336
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B01606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NCFfp8WF
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so4920752a12.0
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273160; x=1798877960; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCWPl49qFYcW0Md2E1C99ScZMMqlVL0gkw4NJkfFkng=;
        b=NCFfp8WF3/AgwEfjRfTO2Oi1DkrhlFc9Gv3hhIdsB8enMusebjY9WVY7SlRZspnggZ
         /qkWzoqxUGZXb487U5UNj+ij1h7YqvtYZXOdY8u8x7sWgipGBTl3JHNlRXavcbyuAUI1
         +5qrQSWrxY+EOmXaE+Z9zDbLeurr497UXCi8x5u5D6+JxtBlpYy3+tmiuORKm2d5zLdm
         QrsWSqaf6SwWc5NyxftDjW1KpicrETKWwx2iYd3FrGieUUlRwWFc2SuUsdXLj7AlF3dq
         10prl8R1LiRoUup8JX66hVlYXlT3I/bTMSvcvdmd0bH25hdXawFE3wdFkgIt2DkBoXZx
         YMlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273160; x=1798877960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BCWPl49qFYcW0Md2E1C99ScZMMqlVL0gkw4NJkfFkng=;
        b=e0FjJOTa5BBAPs5JivnqX683ox667z0ouGKqohi6V3krFHG21xIkLfQu1RWGQunew+
         o2YeZWP9cuepyRYuP09hZTLFpJxsQuLj84RFyj2z1x8Fz7qQPvu7GU61JMw8pvT3Bnma
         pkjd5V5l31vfES5/cKM/Cp03/uuUr6aU6V/tskcVEjXAzVZV3JdeIwxSzQLoon5NS/v5
         pPlVIcT8GewHL+zmChGdWxuvny5+DPk7fQCJlU1YpM+eKCJPpEdWDpBU8z7lvYjlIa36
         npnxLt+uEs6cZvgjIPl21xw4MJOPgDuVEN9egZSWOPiI6Ho5kXvSSRharJAYxSR8R+U7
         kh5g==
X-Forwarded-Encrypted: i=1; AL+hErFFetW+8TZW7Q/A95iunV1U6WqLkUUu4AzMgVwEHnzEFIf1f+yMWJ2vvZNMdDpx2RsI/l4zxA5KD5y9@vger.kernel.org
X-Gm-Message-State: AB4q+uE1dnxD1pJSQmoV3x0D+t2SRIwO0MihEe31WZez+/nwR6mZAotQ
	nEsn7sE0lf2G+i7x0BweDHTTH9YrqPWDfLPImt/vj0tX8NJ1O3Yfp5cbGQxP1S9FU8bgRSkHVxB
	x4KMCtmE=
X-Gm-Gg: AZFdTZdfdhXChYnjTUeODSlEc11SD4/2u/F87+Wfx5Mu6D5YuOcz7fDTlsOMafG7qz1
	0Uq7dDuyUhIerq5PMmBubgnMj1Nlu5UUJk3QB4nKKDF2a0on475kXYvRWBQH7p746GIoErhPdfu
	pI6sO2hL1brEfFo8ZXnfOV7gsgGiSL01bpOv/03LfIu3iulyx91IPniRFZiGe/+OwbYZHYJ7cWq
	LplN2GfwdWLn5U3SuFNP47qwmWPjI2XG4K3j+hYJjfmAljsy3kTtBh0+/Nhc3P4iwV/EZiIzb+e
	yGd0Lb1gSZcRwYWmVp0k0jqmlVLNarFcmR5qdS5OsIJ6Jxv+5B4bMMh5MF0OIBexKCex1DGGNe0
	ZkHhPPJTFyz+Jun2XpVlXsmudnhAiAks7nEAbS+2BAliq/jboyps22SWyyGJP9pE3qnHdwFL+bH
	FH2qOHoGNQT2tgh2g9Bf4DDYoA3VthdcWcK2ysBL2Ie8Jz600GGogYRsiHBRy52YiV7FHQbKrIT
	TxfkaNsvPwgcEFPh0CQckcUWueCZwhFmkqOzrAZE+w1ShXPSZOxK7M5TIafePjCBQgksPTMW90F
	WGZvNQhNkHdmh3mhl+vtguj3NHN/hKwpSEYy2WsIDstd7mli/BENXw6oXp0d9ZV2FaGfBZ9N2YA
	shFnEEHBOK1NzQso2MrHzFBnX1/1dpJLnRJdSjYY=
X-Received: by 2002:a05:6402:5106:b0:6b7:8ace:4be0 with SMTP id 4fb4d7f45d1cf-6d2fed37720mr7088956a12.15.1798273160331;
        Sat, 26 Dec 2026 00:19:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:04 +0000
Subject: [PATCH 06/15] scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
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
Message-Id: <20261226-blazer-ufs-v1-6-b40144510d55@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Some UFS host controllers mishandle requests whose UPIU has task tag,
LUN, and initiator ID all zero. In MCQ mode, the initial NOP OUT on
reserved tag 0 with LUN 0 hits this combination.

Add UFSHCD_QUIRK_SET_IID_TO_ONE so SCSI, query, NOP OUT, and task
management UPIUs built by the core use initiator ID 1 instead of 0. On
task management request UPIUs, update input_param3 alongside the basic
header IID field when both are zero, as JESD220 requires both fields to
indicate the same initiator ID and matches tasks by IID for QUERY TASK
and ABORT TASK.

Also replace a zero initiator ID with 1 on raw BSG and RPMB UPIUs, and
store the effective initiator ID in lrbp->iid so ufshcd_mcq_sq_cleanup()
programs the matching IID into REG_SQCTI.

Hosts that do not set the quirk continue using initiator ID 0 with no
functional change.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd-priv.h |  5 +++++
 drivers/ufs/core/ufshcd.c      | 27 ++++++++++++++++++++++-----
 include/ufs/ufshcd.h           |  8 ++++++++
 3 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index f94084f7c118..8352c0dbda2e 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -482,6 +482,11 @@ static inline void ufshcd_mcq_update_cq_head(struct ufs_hw_queue *q)
 	writel(q->cq_head_slot * sizeof(struct cq_entry), q->mcq_cq_head);
 }
 
+static inline u8 ufshcd_upiu_iid(const struct ufs_hba *hba)
+{
+	return (hba->quirks & UFSHCD_QUIRK_SET_IID_TO_ONE) ? 1 : 0;
+}
+
 static inline struct cq_entry *ufshcd_mcq_cur_cqe(struct ufs_hw_queue *q)
 {
 	struct cq_entry *cqe = q->cqe_base_addr;
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 81bdc7f66f57..0278d1f4de5a 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -2843,10 +2843,12 @@ ufshcd_prepare_req_desc_hdr(struct ufs_hba *hba, struct ufshcd_lrb *lrbp,
 /**
  * ufshcd_prepare_utp_scsi_cmd_upiu() - fills the utp_transfer_req_desc,
  * for scsi commands
+ * @hba: per adapter instance
  * @cmd: SCSI command
  * @upiu_flags: flags
  */
-static void ufshcd_prepare_utp_scsi_cmd_upiu(struct scsi_cmnd *cmd,
+static void ufshcd_prepare_utp_scsi_cmd_upiu(struct ufs_hba *hba,
+					     struct scsi_cmnd *cmd,
 					     u8 upiu_flags)
 {
 	struct ufshcd_lrb *lrbp = scsi_cmd_priv(cmd);
@@ -2859,6 +2861,7 @@ static void ufshcd_prepare_utp_scsi_cmd_upiu(struct scsi_cmnd *cmd,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.command_set_type = UPIU_COMMAND_SET_TYPE_SCSI,
 	};
 
@@ -2893,6 +2896,7 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.query_function = query->request.query_func,
 		/* Data segment length only need for WRITE_DESC */
 		.data_segment_length =
@@ -2911,7 +2915,8 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		memcpy(ucd_req_ptr + 1, query->descriptor, len);
 }
 
-static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
+static inline void ufshcd_prepare_utp_nop_upiu(struct ufs_hba *hba,
+					       struct scsi_cmnd *cmd)
 {
 	struct ufshcd_lrb *lrbp = scsi_cmd_priv(cmd);
 	struct utp_upiu_req *ucd_req_ptr = lrbp->ucd_req_ptr;
@@ -2922,6 +2927,7 @@ static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
 	ucd_req_ptr->header = (struct utp_upiu_header){
 		.transaction_code = UPIU_TRANSACTION_NOP_OUT,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 	};
 }
 
@@ -2945,7 +2951,7 @@ static int ufshcd_compose_devman_upiu(struct ufs_hba *hba,
 	if (hba->dev_cmd.type == DEV_CMD_TYPE_QUERY)
 		ufshcd_prepare_utp_query_req_upiu(hba, cmd, upiu_flags);
 	else if (hba->dev_cmd.type == DEV_CMD_TYPE_NOP)
-		ufshcd_prepare_utp_nop_upiu(cmd);
+		ufshcd_prepare_utp_nop_upiu(hba, cmd);
 	else
 		ret = -EINVAL;
 
@@ -2971,7 +2977,7 @@ static void ufshcd_comp_scsi_upiu(struct ufs_hba *hba, struct scsi_cmnd *cmd)
 				    cmd->sc_data_direction, 0);
 	if (ioprio_class == IOPRIO_CLASS_RT)
 		upiu_flags |= UPIU_CMD_FLAGS_CP;
-	ufshcd_prepare_utp_scsi_cmd_upiu(cmd, upiu_flags);
+	ufshcd_prepare_utp_scsi_cmd_upiu(hba, cmd, upiu_flags);
 }
 
 static void ufshcd_init_lrb(struct ufs_hba *hba, struct scsi_cmnd *cmd)
@@ -3017,7 +3023,7 @@ static void __ufshcd_setup_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 	memset(lrbp->ucd_req_ptr, 0, sizeof(*lrbp->ucd_req_ptr));
 
 	lrbp->lun = lun;
-	lrbp->iid = 0;
+	lrbp->iid = ufshcd_upiu_iid(hba);
 	ufshcd_prepare_lrbp_crypto(ufshcd_is_scsi_cmd(cmd) ?
 				   scsi_cmd_to_rq(cmd) : NULL, lrbp);
 }
@@ -7646,6 +7652,13 @@ static int __ufshcd_issue_tm_cmd(struct ufs_hba *hba,
 	task_tag = req->tag;
 	hba->tmf_rqs[req->tag] = req;
 	treq->upiu_req.req_header.task_tag = task_tag;
+	if (!treq->upiu_req.req_header.iid) {
+		u8 iid = ufshcd_upiu_iid(hba);
+
+		treq->upiu_req.req_header.iid = iid;
+		if (!treq->upiu_req.input_param3)
+			treq->upiu_req.input_param3 = cpu_to_be32(iid);
+	}
 
 	memcpy(hba->utmrdl_base_addr + task_tag, treq, sizeof(*treq));
 	ufshcd_vops_setup_task_mgmt(hba, task_tag, tm_function);
@@ -7781,6 +7794,8 @@ static int ufshcd_issue_devman_upiu_cmd(struct ufs_hba *hba,
 
 	/* update the task tag in the request upiu */
 	req_upiu->header.task_tag = tag;
+	if (!req_upiu->header.iid)
+		req_upiu->header.iid = ufshcd_upiu_iid(hba);
 	lrbp->iid = req_upiu->header.iid;
 
 	/* just copy the upiu request as it is */
@@ -7945,6 +7960,8 @@ int ufshcd_advanced_rpmb_req_handler(struct ufs_hba *hba, struct utp_upiu_req *r
 
 	/* update the task tag */
 	req_upiu->header.task_tag = tag;
+	if (!req_upiu->header.iid)
+		req_upiu->header.iid = ufshcd_upiu_iid(hba);
 	lrbp->iid = req_upiu->header.iid;
 
 	/* copy the UPIU(contains CDB) request as it is */
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index b5327dc1d021..63b79ebd1ea1 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -828,6 +828,14 @@ enum ufshcd_quirks {
 	 * allowed by M-PHY spec ver 6.0.
 	 */
 	UFSHCD_QUIRK_EXTENDED_TX_EQTR_ADAPT_LENGTH_L0L1L2L3	= BIT_ULL(28),
+
+	/*
+	 * This quirk indicates that the host controller mishandles requests
+	 * whose UPIU has task tag, LUN, and initiator ID all zero, so
+	 * initiator ID 1 is used when the UPIU initiator ID would otherwise
+	 * be zero.
+	 */
+	UFSHCD_QUIRK_SET_IID_TO_ONE			= BIT_ULL(29),
 };
 
 enum ufshcd_caps {

-- 
2.98.0.rc2.307.g244b56dba8-goog

