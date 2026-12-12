Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048193;
	b=xCGP4Ger1ZdXv3tGRRW9erJt3+V/wlyDoKSTAAijQqEZKaXEq/EfW1mf0dIGFn2Tln2b
	 CoFlw5OndZYog0foDvT8fwPJRl+iJ0okswzRALnwOJ3XWdgxmc4X/A02K8kmSOq1lizF2
	 QU+r5CjV8AjT3xVBHY2zrZoHV9/bjRzUnqaaQ+w38o8F0Y62M2a2S6uWGLlKnT1uqi39P
	 qWmlpuMW+nX2Q9y0BTS/thJDBrOd6TJFe8Arqq/l68nXDFimehPPnlGa4zccM8S2uvILI
	 tPpp9hEzO15s9BBJVr5fq/mXPDuVeWSMWXbRGX7fh2TTYuMh5VONqPoijIaT4HfZsjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048193;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=loSEhzPGY0bAemXtqNRkIaJaDxgChOOLVrw1aWJkk4w=;
	b=eERQHur/qMus/dht5N62v755ePFAkdOn++X//kIkljDQij9YeV4s6JZi4D59TK5xWPV9
	 y10CzjwpF6RR2gHUvc7+9gEmFjSm/8F7+xuBvro0pejlf3zS+JTqYouxjd3LXEn/MglJv
	 JrG2Vmql6fLBNofhmANfItaPcQ/8Rr+vt3EdskZ0urTHQt7cGcNPASDiESydZOxkHY8dg
	 f8EWffQ/RWNkLWbukU8Tq3b9cJ1x10Y7xudMLv67OdiUytZldNPVfbCTo8soNZTFyUCz7
	 MP1u9tytMkMfd1lq2MExBwuAqcaD5vsM+TPkqz4yY66/OPlQG+AVuuovsAJrKmE09tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="U44/ilcv";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD972606A68B;
	Sat, 12 Dec 2026 04:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD972606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=U44/ilcv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=lo
	SEhzPGY0bAemXtqNRkIaJaDxgChOOLVrw1aWJkk4w=; b=U44/ilcvZLc/a6Oj3D
	deciEqT9BjfOw/uwMB9JMlsZnEsMUUP8E8MN6yiaAm68Pb95Ek9x8RxTRNFgpfxH
	bR9MPwHXG0Zr+s0l7NwkP8oFSvYMzYdouSYbydXfH7fJ/YGWhSdjFGUmorioG3SH
	PC/Yn8zhXS5EuzaAxusyDUxpg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnHw1mxxxr1NNEPA--.33387S2;
	Sat, 12 Dec 2026 12:02:47 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: mvsas: lock mvi->lock and task_state_lock in SATA/STP abort path
Date: Sat, 12 Dec 2026 12:02:46 +0800
Message-ID: <20261212040246.44460-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDnHw1mxxxr1NNEPA--.33387S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw1DGFW7Jw4Utry7Cw1rZwb_yoW8uFW7pF
	s7Ga47Cr1vqw4jgw4xKF4DZ34rG3s7ZayDuFW7t3WUWF1UtFZYqF1xA39rtr18tFn3ZF13
	Xan8GrZ29a1qkwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j9AwxUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QfsPWscx2fKVgAA3w

In mvs_abort_task(), the SATA/STP branch updates task->task_state_flags and
calls mvs_slot_task_free() without holding mvi->lock or task_state_lock.
A concurrent mvs_slot_complete() interrupt can race on task_state_flags and
double-free the DMA slot and tag.

Acquire mvi->lock and task->task_state_lock (matching mvs_slot_complete()
lock order) and recheck task->lldd_task before aborting and freeing the
slot.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: b5762948263d ("[SCSI] mvsas: Add Marvell 6440 SAS/SATA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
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

