Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065309;
	b=Ra3fXi6GLS60NAwLwSLqVMeiPaZSVFaYoTz4R/zA0Y1VOY9G2QEfFMl+2b/igQoVSRo0
	 a/lHhemdUBFKnL/EGWOHYcnow5QaYljNSfugYDwkMYWTywVhJywS2Dc7kQckVqyK3/MJ2
	 55Jj4L0/AYCf3Z/KMcS0yGUqU2W2A3QOMWrNzVdo+dvEg92dKO2F2SbvFC0GwkoCjfjj3
	 WLfEYJ28Lc/nG9qEESMMf0nhIdL3bppxAOBhsxzy8lZltip67wviyzT79ehkV7gtaeSi3
	 M0SawPJFyLKFFjdcFi3mAs8531SfWBV4kkca3nNFGzibKQRQWKnooFHEd3KmwPTCe/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065309;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=E1ErGgOv7r1rZ5uT1XHKvzp6J2cgxSRAh5N/aj1VdGY=;
	b=ARAELSUozMelzQQ5pCtraMR2bAXE/c5IUS06KwOmxJzBvJy40hZOh3n4dUwFj4xQfic1
	 YdP0DeZMbrTGG/2rfImQut2opmqcbMfwb8ObtLiJGpVw7fnqPOZK0awJw5pU7xnkxNT/3
	 6JzfUEtUE3/u/ckxJB82jl+CoZ97cgeYDAROp1FY0yv5Lf+4+UQZbtN0P4nDvBt8zMXgK
	 EbdvgvCf8+KLsp5M8xuSdr5efjHJ6osbZjCe2bApi7prwnYoKZXDJKWZNieFra6UMupwj
	 SZCA1yt7gpU1vwcn0Wa4FBhIvW2Zx8t/ghxt6tm38lrwBie46+0g+PMDBMnQv5R59qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R9Du7jvc;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537AA606A325;
	Sat, 12 Dec 2026 08:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537AA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R9Du7jvc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=E1
	ErGgOv7r1rZ5uT1XHKvzp6J2cgxSRAh5N/aj1VdGY=; b=R9Du7jvcDZCG4O3BDE
	fX/kXYMoPq9amsMhAwImUWplyemRrc5ioOGWAo6aw6mhKRjyQOXtL1w+UajN2vSS
	pMATig4lOoLkn2XiVCo1z3LpikZ9l77EAbnjGyjjY4k1/8duoPsCcmWKVFBqJDVV
	b57TVsxD0ej0u//hFgXIjzCcM=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDXX7hMCh1r7jyvNw--.46524S2;
	Sat, 12 Dec 2026 16:48:13 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] scsi: mvsas: lock mvi->lock and task_state_lock in SATA/STP abort path
Date: Sat, 12 Dec 2026 16:48:12 +0800
Message-ID: <20261212084812.58888-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDXX7hMCh1r7jyvNw--.46524S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw1DGFW7Jw4Utry7Cw1rZwb_yoW5JryrpF
	Z7G347CF1vqw40gw4xKF4UZ34rG3s7XayDurW7t3W8WF1jqFZ5XF18A39Iqr18ta4IvF13
	Xan8Grs293WqywUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jg9N3UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q23CGsdCk1TbgAA3T

In mvs_abort_task(), the SATA/STP branch updates task->task_state_flags and
calls mvs_slot_task_free() without holding mvi->lock or task_state_lock.
A concurrent mvs_slot_complete() interrupt can race on task_state_flags and
double-free the DMA slot and tag.

Acquire mvi->lock and task->task_state_lock (matching mvs_slot_complete()
lock order) and recheck task->lldd_task before aborting and freeing the
slot.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 9dc9fd9484c5 ("[SCSI] mvsas: fix hot plug handling and IO issues")
Fixes: 95ab00038897 ("[SCSI] mvsas: Fix oops when ata commond timeout.")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v2:
- Fix the Fixes: trailers to cite 9dc9fd9484c5 and 95ab00038897 instead
  of b5762948263d (Sashiko-bot). No code changes.
- v1: https://lore.kernel.org/r/20261212040246.44460-1-zihengw03@163.com
 drivers/scsi/mvsas/mv_sas.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/scsi/mvsas/mv_sas.c b/drivers/scsi/mvsas/mv_sas.c
index d604aaac1..f64c00450 100644
--- a/drivers/scsi/mvsas/mv_sas.c
+++ b/drivers/scsi/mvsas/mv_sas.c
@@ -1375,13 +1375,19 @@ int mvs_abort_task(struct sas_task *task)
 	} else if (task->task_proto & SAS_PROTOCOL_SATA ||
 		task->task_proto & SAS_PROTOCOL_STP) {
 		if (SAS_SATA_DEV == dev->dev_type) {
-			struct mvs_slot_info *slot = task->lldd_task;
-			u32 slot_idx = (u32)(slot - mvi->slot_info);
-			mv_dprintk("mvs_abort_task() mvi=%p task=%p "
-				   "slot=%p slot_idx=x%x\n",
-				   mvi, task, slot, slot_idx);
-			task->task_state_flags |= SAS_TASK_STATE_ABORTED;
-			mvs_slot_task_free(mvi, task, slot, slot_idx);
+			spin_lock_irqsave(&mvi->lock, flags);
+			if (task->lldd_task) {
+				struct mvs_slot_info *slot = task->lldd_task;
+				u32 slot_idx = (u32)(slot - mvi->slot_info);
+
+				mv_dprintk("%s() mvi=%p task=%p slot=%p slot_idx=x%x\n",
+					   __func__, mvi, task, slot, slot_idx);
+				spin_lock(&task->task_state_lock);
+				task->task_state_flags |= SAS_TASK_STATE_ABORTED;
+				spin_unlock(&task->task_state_lock);
+				mvs_slot_task_free(mvi, task, slot, slot_idx);
+			}
+			spin_unlock_irqrestore(&mvi->lock, flags);
 			rc = TMF_RESP_FUNC_COMPLETE;
 			goto out;
 		}

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

