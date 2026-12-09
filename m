Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800919;
	b=3DQw8BazH7xHh0bvGi7/mxx4YmePAmZ6ISxii9rfwTOFu3K+M8J+c08e8Ouxl5RNz6dz
	 0jeALF0zsMELXQ8V9U4cVVH48J6JpALLIuretCHh0e6sOq3MTUyuUkkfDlkHxHWzSXEPM
	 Dj76ZbB8aqipmBDNmAAbLZ6PiZvzI1dgQHjlgY0aNQ5NspLdzmdv3v/gtmd0l1A5xDSKP
	 B+BYFu7RbYPXXkM6qFX6RMTT8bYcH17dTy1t5KV8surlTlNsBi/4+1r+AVkZIdh3Wb+aB
	 JRMG/mlQ4ihNNLFVeDl0HvBI1GGcIl548M/F3FHyAdNlIeJygT28D89DXcXYiSYDPwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=c3KlRkNfeZR8W271ia0FcS4vENp+BiqRn87JX3LEJpw=;
	b=q9TY5CGlFxhCYBHkFggQydYSAildNQXJwFzR2KJexf8Xa1lcAEJvkBJrsgnQR1XkvJw0
	 ldY4mHsGbr4NSPw97DRvtuMT2QbKHNolz0fppZ8VqbnTrQnNi6IawfrLnYs4Iye95oBGj
	 gAov/6IWDOozfvjfaORilB3FYPfQQTIhQaZaa3pil8w4UJbQGNN8HxYuOQqV76nVFGsas
	 or7zPc+NG5MlZ1jBka6y7JWZq7uWX8ADRXCcd2ZQEAJRz1juwG9Wkqf1g4dEEknz7QrFB
	 BmDEbPg147kL4kr85RzudmMT993NIB/yeYdYTihuk6kBuN1dLreYuWSCO6PIYTGGM0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TQzgMhPK;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D670606A33A
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 07:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D670606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TQzgMhPK
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so337871a12.3
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 23:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796800918; x=1797405718; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c3KlRkNfeZR8W271ia0FcS4vENp+BiqRn87JX3LEJpw=;
        b=TQzgMhPKMOyTcCEVQX643KUG2k9PszpX7rLipqbSB+ltYfSXTpjetzqN8scYkPsDu4
         0y9LtCnYh7TO4J6v9rXejpWsJHHm9n2o/t2uBACQ3DKVno1rbd435PBmvtadjLGzUFnd
         xU75r5sQg9LCQLMbh1IaAMWp3Rcb73RpkxHvP3NoRbPWtEfNhnhddEBGAtVyle1oqz/J
         gvpMLXmI2PNJfhJrZKUHoVMJhUQfajB12/+ArBGvgHnI9iIVblv1rJJza0omJhrafCHr
         QZzGyva/sLpWdZtUmxnoTRXuk/PMzpPgB5ukzgdcikELZ1siArHgAoeICrkL8xvhQGu7
         7/mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800918; x=1797405718;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3KlRkNfeZR8W271ia0FcS4vENp+BiqRn87JX3LEJpw=;
        b=Ize09Csq7LeoA9Hu01vt2yESBv3/LUbmuHzrov7zMjhA/mil5k8koT3TVZ+Ch5sWQV
         skbgMpiw6eqJNQ/NxOnULZC895S4NsJCRDUWEKkZep4fXKY3yO+ytom9JBf4AZofOwaR
         9TxrXkgFPjDHUJoKDVuZlUU6BDDQnk0zYgF7V8td4xTsx5TSSY55PMcej+NrNdpA1bk0
         /CB/XEwRciLFsQUA+sC+7fIg0Hl05xEYMVpuBkcs4xwWe022dzm6oD4APXgUbgPG2kbJ
         Eao/eQU8gr1AjL0LWPPomieEnMMshkdt+0LyCeJhCn7AokZxz89R8Qk3J4mgGlCqfxwf
         hqVA==
X-Gm-Message-State: APuU4Z/H/G28lYVjIq7yLqtETtPOUMn7P3/SUwo+Wz//Qnllnv48Q3X/
	mC0Hk6C8F8tD3EApjbe78b0iUYbMIEcB049OISQO2ITWLyc3o0E4UbN9ta2O/b7g+ajGSh+8IuL
	cR9c27ryISSbQX9P2VUKldRy4jES+TYqSA/w/qIbe0w6wj+Uio3OecH6lm/ONJu/MfxXjN/xDL5
	0K7ey+hhWoztIM83OLm5SMW0RySqjCUR7X0YvmakxXxh44OJJeFPsV
X-Received: from pgcd9.prod.google.com ([2002:a05:6a02:4c49:b0:cdd:8b79:746e])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6372:45a6:b0:3db:4e0a:df51 with SMTP id adf61e73a8af0-41c5a70a778mr2177873637.22.1796800917365;
 Tue, 08 Dec 2026 23:21:57 -0800 (PST)
Date: Wed,  9 Dec 2026 15:21:43 +0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209072155.24354-1-powenkao@google.com>
Subject: [PATCH v2] scsi: ufs: core: Validate CQE_UCD_BA before completing CQE
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Peter Wang <peter.wang@mediatek.com>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, vamshi gajjela <vamshigajjela@google.com>, 
	Chanwoo Lee <cw9316.lee@samsung.com>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Shawn Lin <shawn.lin@rock-chips.com>, Stanley Chu <stanley.chu@mediatek.com>, 
	Can Guo <quic_cang@quicinc.com>, "Bao D. Nguyen" <quic_nguyenb@quicinc.com>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

In MCQ completion queue entries, command_desc_base_addr packs the UCD
base address in bits [63:7] as CQE_UCD_BA and the SQID in bits [4:0].

Both ufshcd_mcq_process_cqe() and ufshcd_mcq_compl_all_cqes_lock() test
the unmasked field to check whether a CQE is valid. If a misbehaving
controller emits a malformed CQE with a zero UCD base address and a
non-zero SQID, the unmasked check treats it as valid. On UFSHCI 4.0
controllers, or on any controller before v7.1, subtracting
hba->ucdl_dma_addr from 0 underflows in ufshcd_mcq_get_tag(), causing an
out-of-bounds LRB access on v6.5-v6.18 or a WARN_ONCE() on v6.19+. On
UFSHCI 4.1+ controllers from v7.1 onward, it can spuriously complete
cqe->task_tag.

Move CQE validation and ratelimited logging of the raw
command_desc_base_addr into ufshcd_mcq_compl_cqe(), masking with
CQE_UCD_BA so only entries with a non-zero UCD base address are
completed, and drop the now-redundant ufshcd_mcq_process_cqe() wrapper.
Always clear command_desc_base_addr to zero afterwards so a malformed
entry is not left stale in the queue and revisited by the full-ring
sweep in ufshcd_mcq_compl_all_cqes_lock(), while keeping its unmasked
non-zero check to skip empty all-zero slots.

Fixes: ab248643d3d6 ("scsi: ufs: core: Add error handling for MCQ mode")
Cc: stable@vger.kernel.org # v6.5+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Changes in v2:
- Clear command_desc_base_addr on malformed CQEs instead of leaving a
  stale entry in the queue (Peter Wang).
- Print the raw command_desc_base_addr value on abnormal CQEs so
  all-zero and non-zero SQID entries can be distinguished (Peter Wang),
  using dev_err_ratelimited().
- Consolidate validation, logging, and clearing into
  ufshcd_mcq_compl_cqe() and drop the redundant ufshcd_mcq_process_cqe()
  wrapper.

Link: https://lore.kernel.org/linux-scsi/20261208034459.2086771-1-powenkao@google.com/

 drivers/ufs/core/ufs-mcq.c | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 005a70462473..0e304f15e593 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -314,24 +314,18 @@ static int ufshcd_mcq_get_tag(struct ufs_hba *hba, struct cq_entry *cqe)
 
 static void ufshcd_mcq_compl_cqe(struct ufs_hba *hba, struct cq_entry *cqe)
 {
-	int tag = ufshcd_mcq_get_tag(hba, cqe);
+	u64 addr = le64_to_cpu(cqe->command_desc_base_addr);
 
-	ufshcd_compl_one_cqe(hba, tag, cqe);
+	if (addr & CQE_UCD_BA)
+		ufshcd_compl_one_cqe(hba, ufshcd_mcq_get_tag(hba, cqe), cqe);
+	else
+		dev_err_ratelimited(hba->dev,
+				    "Abnormal CQ entry! command_desc_base_addr = %#llx\n",
+				    addr);
 	/* After processing the CQE, mark it as an empty (invalid) entry. */
 	cqe->command_desc_base_addr = 0;
 }
 
-static void ufshcd_mcq_process_cqe(struct ufs_hba *hba,
-				   struct ufs_hw_queue *hwq)
-{
-	struct cq_entry *cqe = ufshcd_mcq_cur_cqe(hwq);
-
-	if (cqe->command_desc_base_addr)
-		ufshcd_mcq_compl_cqe(hba, cqe);
-	else
-		dev_err(hba->dev, "Abnormal CQ entry!\n");
-}
-
 /*
  * This function is called from the UFS error handler with the UFS host
  * controller disabled (HCE = 0). Reading host controller registers, e.g. the
@@ -367,7 +361,7 @@ unsigned long ufshcd_mcq_poll_cqe_lock(struct ufs_hba *hba,
 	spin_lock_irqsave(&hwq->cq_lock, flags);
 	ufshcd_mcq_update_cq_tail_slot(hwq);
 	while (!ufshcd_mcq_is_cq_empty(hwq)) {
-		ufshcd_mcq_process_cqe(hba, hwq);
+		ufshcd_mcq_compl_cqe(hba, ufshcd_mcq_cur_cqe(hwq));
 		ufshcd_mcq_inc_cq_head_slot(hwq);
 		completed_reqs++;
 	}

base-commit: aa4c3f7f1c683cbe2da332774e439376d651faa0
-- 
2.56.1.987.g2ec0ab4260-goog

