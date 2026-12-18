Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612494;
	b=QCmlPMYqYOLg9MTStqVoc5szOky3jM3DpXWzrNshm1cI8u1deQtjCLJbaP5sscxoQqvU
	 2zL8k7ZvIJSpR6kk+FgI/BRehTxn+BaHkjk3sIWy6U6XUZWKVtURpLT1DCMGKmYb9F58v
	 NQc6vevMwc61FMvV7q53TyDC/FxXIH4hIAPIN1veLEXT5LTMZdvsbSbyfsz1UJlgISW7q
	 61LOMyzGmFNjzA8k+TWojp3V1EwUiPIwl8/QFF74t9heKaQ+EhIGNyj6gFeiZ7OLtKbaq
	 DSilwaavfh7JBCLytgotq7zbfOUqcZDaAijlRIGT6MztNVcv0xRfxUFNmSv51T9TH0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UnsMxXsQKf48u64XDeNcloVQyGcercvjs01IEwJfqo8=;
	b=BXGtZzKiUQKdn0C1mN6pvJHo+HBVwZJRreRAnMzVgS5aLp6jQePT9/5eR9gTnR6HxshZ
	 VHAFxFycshGsbLcboUgganWL+sj3B2nqrjx2iInLAjbjinYp519QZ4aeRxGz3+v1DEJDF
	 U+CW09k4y0WVXyZF5eDR98kOUsVwd+UL0tPFZPdsgXmZaCldeoxKhN3MzaDvvj4ZV9u4I
	 02bKHlbpoUxOSerW7w4b6XAmambPTHthSHz+Tk3NrKv1MBR+uDdOj7Qkprlw3Nk8in7ZD
	 ssVLc5RXWQrG9aEDoLVVWqu5gcHnWaSX0mFxHqbJJRp5efalHIqXU2Uo9l++kGUYrWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3D3Thz7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C70606A682
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 16:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3D3Thz7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99EFF1F000DB;
	Fri, 18 Dec 2026 16:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612494;
	bh=UnsMxXsQKf48u64XDeNcloVQyGcercvjs01IEwJfqo8=;
	h=From:To:Cc:Subject:Date;
	b=I3D3Thz7EziU8kqL8/3MA1KuUF1xAlzhiQ8YaRkZ7aZ6PIZzEx3cN1K58V+/ZkJCA
	 pJm+1wXht8BH/AHu6pF9EzDwlWVdLeOjouo7nhOSPjjpmOth24ICC/v1ijqnIjVjES
	 txwkEFdXhA8+qMi7ry0G3vNj3Cc1WGfW0/GcVAjBnqDCCYfT4Ru2GUYxQ8jOt7xinx
	 6Zzl6GydWNw2bJzCGgcXrQWj4qJRnnMzzuFLIHLcrdcpiC8EAc5UR0ePs3vmynocJ7
	 rKtSMiXlj6WbkIAr+QRJR3yqZqkUnUrQ3AMoclJ13K8feebwB5YPxFsWaZrpcBem++
	 7B2QNkfW3E78g==
From: Sasha Levin <sashal@kernel.org>
To: Xingui Yang <yangxingui@huawei.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: John Garry <john.garry@linux.dev>,
	linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: hisi_sas: Don't hold hisi_hba->lock in the v1 CQ interrupt handler
Date: Fri, 18 Dec 2026 11:48:12 -0500
Message-ID: <20261218164812.3544432-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

cq_interrupt_v1_hw() holds hisi_hba->lock across its completion loop, and
hisi_sas_slot_index_free(), called from slot_complete_v1_hw() through
hisi_sas_slot_task_free(), takes it again for each reserved IPTT. v1 uses
those for TMFs and SMP requests, so the first such completion, such as the
ABORT TASK SET sent at disk probe, deadlocks in the interrupt handler.

The index helpers lock the IPTT bitmap themselves, the slot lists have
their own lock and the read pointer is per queue, so drop the lock as the
v2 handler does.

Found with slockdep.

Fixes: e85d93b21267 ("scsi: hisi_sas: Use device lock to protect slot alloc/free")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
This leaves the hard-IRQ vs process-context use of hisi_hba->lock and
sas_dev->lock in hisi_sas_main.c alone. That is a separate problem and
needs a threaded v1 CQ handler or irqsave locking.

If I read the code right, no v1 controller has completed a TMF or SMP
request without hanging since v4.18. If nobody uses v1 any more, removing
the driver may be the better fix.

 drivers/scsi/hisi_sas/hisi_sas_v1_hw.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c b/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c
index 5fcb8d5002f52..be241e90b19b3 100644
--- a/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c
+++ b/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c
@@ -1491,7 +1491,6 @@ static irqreturn_t cq_interrupt_v1_hw(int irq, void *p)
 			hisi_hba->complete_hdr[queue];
 	u32 rd_point = cq->rd_point, wr_point;
 
-	spin_lock(&hisi_hba->lock);
 	hisi_sas_write32(hisi_hba, OQ_INT_SRC, 1 << queue);
 	wr_point = hisi_sas_read32(hisi_hba,
 			COMPL_Q_0_WR_PTR + (0x14 * queue));
@@ -1522,7 +1521,6 @@ static irqreturn_t cq_interrupt_v1_hw(int irq, void *p)
 	/* update rd_point */
 	cq->rd_point = rd_point;
 	hisi_sas_write32(hisi_hba, COMPL_Q_0_RD_PTR + (0x14 * queue), rd_point);
-	spin_unlock(&hisi_hba->lock);
 
 	return IRQ_HANDLED;
 }
-- 
2.53.0

