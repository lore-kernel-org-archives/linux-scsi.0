Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272263;
	b=LPv9t3usaY40PK/3NP0LKnJI4ZJTL2sFAoeEvJOz+T4Q3zQXGtndeIrX+o1GsP0GH+bn
	 AvfMFln23+Uiwy6INK/BHkCZXZdUwCETnAE7/O5HKswLCDTKGx+xJSAKE7ehj7C3NzhFP
	 vFtSXN+23RAGZVgK7UFEue4++AFuJXlkABdAO5QAAkdjIbaqCoylvNXNiM/MclwkGmnqp
	 qBGtmqAJXMJF8Paow+Bd9F+D8Mxn+UOE03nC6NNvc9nMLdNC+hadQbNl/VayTxzI8oCam
	 UaMaoesr3ajGF0DXaKTDSbAywNa71X4XFBit/kuTtkzWuCRyPSJZnxn/lpPdYjEydlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y2If1R+BQI+sfhpkhixwgXdtGbM7xIn16BMYQWBDSk4=;
	b=1+uU9FK12q9izH44s9bIiO+vhit6lXIhLH9M0jstfXzS/tW0ekS/e89wG9IYPRZe8lWr
	 hkzAi+JLFqeeifnUqQfa5SZY8QUVhtzU5tWwuwfYPUXkKKwdhabedA/61ICFy1mzKmbAV
	 A4CtpErhxpPF15JQoEEeMTnPfi4YrUouzdaXEYTD8Uha7DKdEYmOfdYjB8U25bGkP7dT9
	 j/n4VxWhlFEh8F+Wfj99KHdfVnfwoZowqNey3tFlj9IEZCMZSpukS7nBpuRvpc+2WU5ns
	 +OB/JQTebIOZktAhYqCq0EeTGJEOaTtA9jGD1cRGlFDlazDvO75FbehDe9zwTacMGWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cILD5Kj2;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2FF606A320
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2FF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cILD5Kj2
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c598f0c533fso549055766b.0
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798272261; x=1798877061; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2If1R+BQI+sfhpkhixwgXdtGbM7xIn16BMYQWBDSk4=;
        b=cILD5Kj2vF6h0AeBKLUAhmCdlA1TEUBJ1mCqeOQxYdV2TwrWFPpE7FKDY/ldLL6+oy
         H8FA0mapW0rC7emR2k5AaHahHQ7d6ft94qhwbsWqZc5WDuSy4vKLnflrKtR8halJwN0K
         ik8N4pjnQiWD3MOdeiaipn3HgHleBep6jCjAlZ8Ez2cnZ8LW7ng7Sfkoeinqzx9QP1Bg
         y60M7cGHmOy6zWhib3ZlAIOnHjJZvaNOMlnDwusXCNAJBLzJcJWIsVsilNBmNZSKoZeU
         3M0ssQpOmM237N3nZsRNLXmn+lxt+/sVMkMZuQhtaTwPbu9LVuEBnTsOr7yrtH5QL5Wq
         i+sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272261; x=1798877061;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y2If1R+BQI+sfhpkhixwgXdtGbM7xIn16BMYQWBDSk4=;
        b=ffkLWW3TVHsr8axEz1Y39ZKX1QJToXbOQ9CNUVMAU/QEgonmj77Gx2ae/CEA3XPbEX
         NSZ1xkn6vDed1mE2lpvjanHaxIvWPMLndWKd0sax0qbMAn5VgkdQbU9wEFURVXGPMWq6
         1idIwYFDirNCu7OG5L7cnSiB5LO7uzOQGEnuMU21Yv3GDDYHE6xx4Nbe+C4/kzRrPgai
         VNfHBQ7PoFX20XW2bWlt3sfY/ipOjk4SegaznzstwNxT9BkCm9IWzTzvRlItnPNeAf/0
         Ae/Md++uHdPfAIS+cHb/O//O0a9TorbnINQYWZ7do3I3xZVZkwf/BwbrLueI+Uj1iD3y
         KCvg==
X-Gm-Message-State: AB4q+uED4neTuyUMbkvSas0/VDDZg/vi/+3GMj04fStO6fQaoQf59PLc
	9mYRj/7uJyQWvZjeps0g7wAEVk+6Dt622FwmzQNWPEGtfPWkz2i9Yeuk2LX2XIz4th0=
X-Gm-Gg: AZFdTZdCpnv26BjTsl1un1SpIHeOxehwj4oVNss3VvgFlHw2tB39JCJFWRQgmAYUEG4
	UTn6vNc1tTPZuUrsXN+IVX6mxri1hoDTsFXy9a+Eim1Q4GT9Z5+XpCxPc+ScHJ0fYsM9s9jWhr5
	b1bCn5MLzPbmh/HWMdNdYQlsikKi+avTkRaTgC+GuRbhE9kJA0D6cYJ5CbCXWzQMZBqAkeopxy4
	CnCjLEvIxyFYj9kyE+SfiNybWQd+JX6GnfuZZb1w7mDW4yXgzSHRy8mMyAoOtznGoZ3pf/pkuDq
	Kiq1W/vF83bYumbULp7ZltsnSujKw3o5rIxF7daCZpjaYVfiGR79KHmFhAZ4kROhqX3x2s6sOrC
	dAOmHc5CDYoF0O5rTN3ju6c2+97fo11hl+biwllCu9s20EAM9kCPg534kyouKarINDasE3rb5Sx
	Zr+hNZLOsZV1E+WdLc5aDsReXOULzpv8HA3+E6C/qfJbDmN1oHe1+usQNVR8ax9bUiT1e0juvbb
	raz+N6fHHK41k9Bdq2NkLJI9iYcuPrHb7+V/Cm9UBz1gvtDwbcJD/xvDI2svR+VMnl+cLWKo4d2
	ySpBOfMe4ghZKb8tXjAE8npATMx0kM9l7qaI/3BUbJM457ldXv+gt7+Wdp8VN5hwMyqu6YkOJFL
	Sc6SkW/f5hqnY/HZTGDt300ce+h3S0tf/WV77vK7P24Ce6Kv4+v0/0WMST92/
X-Received: by 2002:a05:6402:2750:b0:6d4:8a7d:ab6f with SMTP id 4fb4d7f45d1cf-6d48a7dad02mr4909364a12.26.1798272261041;
        Sat, 26 Dec 2026 00:04:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm4175178a12.4.2026.12.26.00.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:04:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:04:13 +0000
Subject: [PATCH 3/4] scsi: ufs: mcq: handle ufshcd_mcq_sq_stop() failure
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
Message-Id: <20261226-b4-ufs-core-fixes-v1-3-489c59519a1e@linaro.org>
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

When stopping an MCQ submission queue times out, ufshcd_mcq_sqe_search()
still reads SQHP, walks the ring, and nullifies an SQE while the
controller can fetch from the live queue, and ufshcd_mcq_sq_cleanup()
returns without clearing the latched SQ_STOP bit in REG_SQRTC.

This happens because ufshcd_mcq_sqe_search() ignores the return value of
ufshcd_mcq_sq_stop(), and ufshcd_mcq_sq_cleanup() returns early before
calling ufshcd_mcq_sq_start().

Change ufshcd_mcq_sqe_search() to return int (1 if found or if
UFSHCD_QUIRK_MCQ_BROKEN_RTC is set, 0 if not found, or negative errno on
failure). Check ufshcd_mcq_sq_stop() in both ufshcd_mcq_sqe_search() and
ufshcd_mcq_sq_cleanup(), and on failure jump to out so
ufshcd_mcq_sq_start() clears the latched SQ_STOP bit before releasing
hwq->sq_mutex.

Update ufshcd_mcq_abort() to return FAILED on any non-zero result while
logging "cmd found in sq" only when the command was actually found or
UFSHCD_QUIRK_MCQ_BROKEN_RTC is set.

Fixes: 8d7290348992 ("scsi: ufs: mcq: Add supporting functions for MCQ abort")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 0e304f15e593..863e7b97d911 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -600,7 +600,7 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 	/* stop the SQ fetching before working on it */
 	err = ufshcd_mcq_sq_stop(hba, hwq);
 	if (err)
-		return err;
+		goto out;
 
 	/* SQCTI = EXT_IID, IID, LUN, Task Tag */
 	nexus = lrbp->lun << 8 | task_tag;
@@ -641,6 +641,7 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 				__func__, id, task_tag, err);
 	}
 
+out:
 	if (ufshcd_mcq_sq_start(hba, hwq))
 		err = -ETIMEDOUT;
 
@@ -668,31 +669,35 @@ static void ufshcd_mcq_nullify_sqe(struct utp_transfer_req_desc *utrd)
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
@@ -705,7 +710,7 @@ static bool ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 		match = le64_to_cpu(utrd->command_desc_base_addr) & CQE_UCD_BA;
 		if (addr == match) {
 			ufshcd_mcq_nullify_sqe(utrd);
-			ret = true;
+			ret = 1;
 			goto out;
 		}
 
@@ -749,13 +754,15 @@ int ufshcd_mcq_abort(struct scsi_cmnd *cmd)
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

