Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626699;
	b=pZD7oIn2XhRcMrky7sZ8tnoISzgp1nq+4WkUKkDp3JHijq1SiZ0EACY6raFAXGmSlVzF
	 z9HOYnZbgC1ND4mBQCsnKslG6fCQRnHpXFZtYmVS9kRqMJqR9mIrLB7kW5KjQeffj/czy
	 NKyc7ybzyhj30bM9AEHujUL+Yqb0/Yj1sK4oGJdIV/HLVD+45ON7YYSijE/Km5ZHCDijR
	 U6ir5CvifH8HuBHylUIlSSKaaKlPSKpQbwXRxmUTZM3rHXILpXI1sd/4ewxjhODHNh2wg
	 W8YSubmd65NZun6mCiTxAF16JI6V/8DSdodv0YZmvjW2Czub53z0W/+B7HOQyPpsr3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=AwKQysEgVBpqMxaEFTulLBE2IgFyDahwypmi9AnulgY=;
	b=ZpuZkQm8mBYIrbhBxYBSNopoVJAL8e7nQyHCMsseO4qlT1SALmfPRjkmHq6tr3ORvoXg
	 PRvjC+L/XWwzscFJ+a/t5Sym7hCFr0acpqDf/rilx5qPiTSyrRnL1A8sCuFnlaRuRweG9
	 W0Jv/Zhz9Pu93diN62fB/h1gwM8kp65Zn+WXWFT8Da3CjJGir9VwZ95lYQzD6ABvZaobG
	 j1d5QiHPJzjOSBOJc3vJ45Nw03AFsmDji0BUrXU8e4/7fEFDsoIvM1+DH0J+hdrfpaD8t
	 YUBkeK3AAcdLfGpnHtU9kiCiUJ2HdpoH6r++L7hNt+OhQoWuF8qa7rM6boHlGLooFgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YK8A5nug;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDE1606A689
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDE1606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YK8A5nug
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5678b92ac1so836031066b.0
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798626698; x=1799231498; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwKQysEgVBpqMxaEFTulLBE2IgFyDahwypmi9AnulgY=;
        b=YK8A5nug6XvOpfC65lC/sDUbBywZJ57YUozxENu6v/9jtx0V/XpD6rZRvvk/VhkaOK
         FLWPSQ/O+7MBmsqhGhsWbKilaZnauHlKlVB2HeF2qjDmBOAtvWpqdta62UGSFi0K7jX4
         MqmDVirqdM5Q1fwHLDwII3BB0vd3U1EkMll5D/xHOC4diNo0o/In/Ld/gCSb8abCtuSB
         0bYR3C75tkHUM4Qj0DTiU5dVwD7bIbZ8O8kmzFN85TgTnrhVHhozv5gAw7DB1MffJFnc
         zyTNfZ4pODoSN/gBxnCLCtu6TgRrprXvbfDnPk2gC1xvHl7DHqfBpveaYFeB9TSFRL21
         rQRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626698; x=1799231498;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwKQysEgVBpqMxaEFTulLBE2IgFyDahwypmi9AnulgY=;
        b=loyk1nYg3t55VCywJhsKhEXUNLQEGw0MFtEuIPxxbF2cNZch0lR/8eqPXRVq3iSvrY
         +O6wFE6F8z8baVMgRMoOiE2n6AuJiXpJKvvwbtl94vo+Tu7FaLUm20tnQS+q9oDiUvy+
         zwCP6DmlnYLoos4FLhE1PUTvv9cQeBXumZKr20+aJstiluANSllUr04jawCOni3thGtK
         6nF8hbhO/90g7ViJ507ypeL+58WsFTSJkOpJSq0+Dn3idgg4T/5LemH1GnCQPHqhaalO
         9/W/aO9+oBCPf4m4rli/nfVHWdv1CSzDvJTrZsy7MMFtdS9OflfcU12uG4cwaQdp8eMy
         SOKg==
X-Gm-Message-State: AB4q+uHBf2nf0uBAB4CJ7UmeP4EOtPuQQBnp+QsjKvU679Dra01aZkXN
	JkYkMlK3LwurrKxyhHl4BspIxeTbU5Jrz7zJtnE303Se17JZEX10O+gcM1C5Wyl+bjM=
X-Gm-Gg: AZFdTZcFLNGlgrRcVMr2MJyLC70lec9EbY1cGj8Yz1iXmZagCxInXyG+N6Ve4kXSXG6
	AUGMuz6DzAovTJQ60TLRVO5vHk+R8D5sgsvl9sgZkISNwIJ1O5BdzwK1KNhFiKTiTYi1/P0UK4i
	Rq50iXFCclbkI78vCUQcD6QdlWuD5go2wed5k+pAyGhXv0uoynlis+l13UzrT3Wj91bfSvQI0w4
	fk/wt7o5Ld+Rt6YP8WuWsb9ylav/eqKbDTOQjc9+PibbPOyuWSfpiJsSreIdQD95kJ6GE7DtCMc
	8xq1a3MN+zCHsjF6Q997vqEprUSf7jeuopNEy0hqbYlyR7VDj/DL9me+pUMqrTlHRO3RK+9jyk4
	FT+IuuU8NZb4HzqW4trN7pWJcybBOzdbwoo2qmQL9H9DP2n00Ox21eLoQ1TIz2UppDEifjUeP1h
	GR+GVLLKVx6ccAOJM6vRmZZvsfnMOXoDS1YqsDElOeLBcvT2wA4TfA8G+iarkP73xKlZ0bSbWUA
	Y5/qhihg+HQAZ9+pdFo+TaZjwsJxHuT//iAaPDkUlEvSMYoPwJYT5aJDigJrClvlz2NRS4Ju40S
	p+fO0iomB6RRzXezwVN6VIHKmfO3/6FYDXAFEMnAV/hoxfuICDU6JLvyozgIQJrOrwNWbAwbeKm
	/R+8m52o1URGgBilpEknQ2UjUpJRlfvq6NFnMNI1K8EkwjoRYG71HcBdYwHiu
X-Received: by 2002:a17:907:b41d:b0:c59:6a25:f8c with SMTP id a640c23a62f3a-c59ea828c73mr1346022966b.30.1798626697820;
        Wed, 30 Dec 2026 02:31:37 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm975822366b.30.2026.12.30.02.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:31:37 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:26:32 +0000
Subject: [PATCH v2 2/4] scsi: ufs: mcq: handle ufshcd_mcq_sq_stop() failure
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
Message-Id: <20261230-b4-ufs-core-fixes-v2-2-7be11f7743e8@linaro.org>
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

When stopping an MCQ submission queue times out, ufshcd_mcq_sqe_search()
still reads SQHP, walks the ring, and nullifies an SQE while the
controller can fetch from the live queue, and ufshcd_mcq_sq_cleanup()
returns without clearing the latched SQ_STOP bit in REG_SQRTC.
ufshcd_mcq_sqe_search() also ignores ufshcd_mcq_sq_start() timeouts.

This happens because ufshcd_mcq_sqe_search() ignores the return values
of ufshcd_mcq_sq_stop() and ufshcd_mcq_sq_start(), and
ufshcd_mcq_sq_cleanup() returns early before calling
ufshcd_mcq_sq_start().

Change ufshcd_mcq_sqe_search() to return int (1 if found or if
UFSHCD_QUIRK_MCQ_BROKEN_RTC is set, 0 if not found, or negative errno on
failure). Check ufshcd_mcq_sq_stop() in both ufshcd_mcq_sqe_search() and
ufshcd_mcq_sq_cleanup(), and on failure call ufshcd_mcq_sq_start() to
clear the latched SQ_STOP bit before releasing hwq->sq_mutex.

Propagate ufshcd_mcq_sq_start() failure as -ETIMEDOUT in
ufshcd_mcq_sqe_search() when no earlier result is set, matching
ufshcd_mcq_sq_cleanup(). Update ufshcd_mcq_abort() to return FAILED on
any non-zero result while logging "cmd found in sq" only when the
command was actually found or UFSHCD_QUIRK_MCQ_BROKEN_RTC is set.

Suggested-by: Bart Van Assche <bvanassche@acm.org>
Fixes: 8d7290348992 ("scsi: ufs: mcq: Add supporting functions for MCQ abort")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 37 +++++++++++++++++++++++--------------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 0e304f15e593..b64bfbd289b9 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -599,8 +599,10 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 
 	/* stop the SQ fetching before working on it */
 	err = ufshcd_mcq_sq_stop(hba, hwq);
-	if (err)
+	if (err) {
+		ufshcd_mcq_sq_start(hba, hwq);
 		return err;
+	}
 
 	/* SQCTI = EXT_IID, IID, LUN, Task Tag */
 	nexus = lrbp->lun << 8 | task_tag;
@@ -668,31 +670,35 @@ static void ufshcd_mcq_nullify_sqe(struct utp_transfer_req_desc *utrd)
  * @hwq: Hardware Queue to be searched.
  * @task_tag: The command's task tag.
  *
- * Return: true if the SQE containing the command is present in the SQ
- * (not fetched by the controller); returns false if the SQE is not in the SQ.
+ * Return: 1 if the SQE containing the command is present in the SQ (not
+ * fetched by the controller) or UFSHCD_QUIRK_MCQ_BROKEN_RTC is set, 0 if
+ * the SQE is not in the SQ, or a negative errno on failure.
  */
-static bool ufshcd_mcq_sqe_search(struct ufs_hba *hba,
-				  struct ufs_hw_queue *hwq, int task_tag)
+static int ufshcd_mcq_sqe_search(struct ufs_hba *hba,
+				 struct ufs_hw_queue *hwq, int task_tag)
 {
 	struct scsi_cmnd *cmd = ufshcd_tag_to_cmd(hba, task_tag);
 	struct ufshcd_lrb *lrbp;
 	struct utp_transfer_req_desc *utrd;
 	__le64  cmd_desc_base_addr;
-	bool ret = false;
 	u64 addr, match;
 	u32 sq_head_slot;
+	int ret;
 
 	if (hba->quirks & UFSHCD_QUIRK_MCQ_BROKEN_RTC)
-		return true;
+		return 1;
 
 	if (!cmd)
-		return false;
+		return 0;
 
 	lrbp = scsi_cmd_priv(cmd);
 
 	mutex_lock(&hwq->sq_mutex);
 
-	ufshcd_mcq_sq_stop(hba, hwq);
+	ret = ufshcd_mcq_sq_stop(hba, hwq);
+	if (ret)
+		goto out;
+
 	sq_head_slot = ufshcd_mcq_get_sq_head_slot(hwq);
 	if (sq_head_slot == hwq->sq_tail_slot)
 		goto out;
@@ -705,7 +711,7 @@ static bool ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 		match = le64_to_cpu(utrd->command_desc_base_addr) & CQE_UCD_BA;
 		if (addr == match) {
 			ufshcd_mcq_nullify_sqe(utrd);
-			ret = true;
+			ret = 1;
 			goto out;
 		}
 
@@ -715,7 +721,8 @@ static bool ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 	}
 
 out:
-	ufshcd_mcq_sq_start(hba, hwq);
+	if (ufshcd_mcq_sq_start(hba, hwq) && !ret)
+		ret = -ETIMEDOUT;
 	mutex_unlock(&hwq->sq_mutex);
 	return ret;
 }
@@ -749,13 +756,15 @@ int ufshcd_mcq_abort(struct scsi_cmnd *cmd)
 		return FAILED;
 	}
 
-	if (ufshcd_mcq_sqe_search(hba, hwq, tag)) {
+	err = ufshcd_mcq_sqe_search(hba, hwq, tag);
+	if (err) {
 		/*
 		 * Failure. The command should not be "stuck" in SQ for
 		 * a long time which resulted in command being aborted.
 		 */
-		dev_err(hba->dev, "%s: cmd found in sq. hwq=%d, tag=%d\n",
-			__func__, hwq->id, tag);
+		if (err > 0)
+			dev_err(hba->dev, "%s: cmd found in sq. hwq=%d, tag=%d\n",
+				__func__, hwq->id, tag);
 		return FAILED;
 	}
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

