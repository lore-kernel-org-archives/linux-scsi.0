Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512676;
	b=ht7RYsQCga5jICMpUqeasT8uRQf2pL5/2Acfgcb8tx0gErZodKI+KBlfQ62+oCQ/x/p1
	 Ft7lPoNPYyLRADj6kjUM+LbSUl9GXFwgcoY3r0XzpON4Zjsu8w61TsQFZsl+Mc7uIe8Ge
	 XlVQ//UOFFSSwE1AbI+J5CqkgLkYFzTD/xVMd6OSnUAfOduDEmMoFfpzbpZMm4kZaT8/q
	 WdWYZ+TwmesaAkH7g6+rKRGKrBtUYNOVyNdScSUaipHCKfMemSqe+5x05EQ9uxUMr8grQ
	 5E2fLtzfJ7wJh3ogRDCWaHL2IX4NZ7zLTGscU0ywXY9P7qteKqCalXkXE4zu4w6YeGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512676;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H8DBKiBhDVvdtl9duKL3Vd/XFp/1gNVrIdxiiNvYnKE=;
	b=eB0ANeYQrUfNXkteHf+fl7ktjhQ6UT0aIHCkRXE3lSL7Pklx0YD46sxscavG2W3yj1H0
	 2UeHm9xHh8RsJ0Oa8zd25tNhk2bbl32uvEapdwmorpEfoQ1wRvMD89bD7U2zzlK6h3K9u
	 wmr1CQuIGSq1WRTx83MLufCMtPb4gJOlyNPeM3epZifbELOVhT6ywUXScOxW649FItefO
	 62xdMgqdJHdZdsE1iTZhfqjgMwaRZ9acx9+TUK7A29Vu41c+qdWQaqu6i7a9wHViEoQIU
	 l/a6dELrLeqSeUJbIHwHczVxNwraSIJFB+LHgsUCwX//qNUO9aIwzaH7maii/XExxwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMHIeM4h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EB1606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 13:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMHIeM4h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 299761F01566;
	Thu, 17 Dec 2026 13:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512675;
	bh=H8DBKiBhDVvdtl9duKL3Vd/XFp/1gNVrIdxiiNvYnKE=;
	h=From:To:Cc:Subject:Date;
	b=eMHIeM4hdPrRpiAY0X+pqw2YEg6lfX0bvzMKLfrjzxSs/2BK+ILxnHhbPVLtBbCyH
	 FPFwmUw/QEBtg/O6p4X6LvbeXiMmtInzhS8azv03zcL/9Dq1yxvRXyL7Mi+Ycpjt5c
	 SM7jwexrgaMyo/jCD7I1tlsNGSymrL4LkGk3jmIoA3F9M+a3brz4Ooh2tNqUeCfBbZ
	 Sc3R0DWpuV4RAUmMUrXf4rxzIv+0p2axZBp0g4kDIG3IlK80WSui0m10jD/Tzg0hn0
	 sDmg8bg8VWI0IyTL3JEeC4qk0Ekz2cMfoIutISk7Yk7DfCLJynYOE+abjubZTw+MMP
	 E+l/8gm4TFqmg==
From: Sasha Levin <sashal@kernel.org>
To: Xingui Yang <yangxingui@huawei.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	Yihang Li <liyihang9@huawei.com>
Subject: [PATCH] scsi: hisi_sas: Do not call cond_resched() under the poll queue lock
Date: Thu, 17 Dec 2026 08:04:34 -0500
Message-ID: <20261217130434.2742182-1-sashal@kernel.org>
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

With poll queues enabled (experimental_iopoll_q_cnt > 0), polled I/O to a
disk behind a v3 HBA, through io_uring with IORING_SETUP_IOPOLL, reaches
queue_complete_v3_hw(). It calls complete_v3_hw() under
spin_lock(&cq->poll_lock), and complete_v3_hw() ends with cond_resched().
Any user who can do polled direct I/O on a disk or file behind the HBA
can trigger this.

With CONFIG_DEBUG_ATOMIC_SLEEP polled I/O prints "BUG: sleeping function
called from invalid context". On kernels built with PREEMPT_NONE or
PREEMPT_VOLUNTARY and without PREEMPT_COUNT, which arm64 allows up to
v6.19 (the 6.6 to 6.19 stable trees carry this cond_resched()), it
really schedules out with poll_lock held. Another poller of the same
queue then spins on the lock until the holder runs again, and so does
the abort path, which syncs the poll queue under task_state_lock with
interrupts disabled. The caller also holds rcu_read_lock()
(iocb_bio_iopoll()), and with non-preemptible RCU the context switch
ends that read-side section early.

The cond_resched() is there for the threaded interrupt handler, which
can loop on completions long enough to starve the soft lockup watchdog.
Call it from cq_thread_v3_hw() instead, so the poll path no longer does.

Found with slockdep.

Fixes: 2233c4a0b948 ("scsi: hisi_sas: Add cond_resched() for no forced preemption model")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/hisi_sas/hisi_sas_v3_hw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
index 9391d031f5df0..18a87d60fa028 100644
--- a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
+++ b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
@@ -2570,7 +2570,6 @@ static int complete_v3_hw(struct hisi_sas_cq *cq)
 	/* update rd_point */
 	cq->rd_point = rd_point;
 	hisi_sas_write32(hisi_hba, COMPL_Q_0_RD_PTR + (0x14 * queue), rd_point);
-	cond_resched();
 
 	return completed;
 }
@@ -2593,6 +2592,7 @@ static irqreturn_t cq_thread_v3_hw(int irq_no, void *p)
 	struct hisi_sas_cq *cq = p;
 
 	complete_v3_hw(cq);
+	cond_resched();
 
 	return IRQ_HANDLED;
 }
-- 
2.53.0

