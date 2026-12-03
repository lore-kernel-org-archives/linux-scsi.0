Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265051;
	b=D6JZRdOeRv3CyRsr9PDG/desPp3+3wuMqPd5Xej29NmWEyw0HBQPWbPTyDBwOKI+SJwH
	 +f/r82V07DA9btlN9iQlw+8rBxrg/o4uI2IoKkyN5ObS8Qz7ccyxe5jRiZhaUh1XtYTd8
	 diDLe9M8MNgUfkRgnIOU9Vt6VbCXrnlv+JDnPi5eE3N8HXCB8vC2eO0qxhZDidBp4k2mQ
	 DmZkQkSNrN26UhcfoBNQPa7br2hIJgfKzNPOUd518txevmkdAEHKxtJWKrS0+m/7nKTlx
	 Df6DDba5VkRzmLNsFqe27XsbIoLE7c+n9PlgInXC276zrgJIGjDEV4z4T2CGShpWYQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265051;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=zBT8i90gPUBJAaZ/mMGMoTwhAPhqdSdQiYTsCLo82f8=;
	b=dd78EyWKqn4xNk0pWI6mFr2HnrPxsHmTxx8t0mzP33mia2UGkWail0Tem7DOckAtgyYC
	 OkTT+G9/PPL5JZ2F+9LGZ4yx5x6CGPCn2eykFDLerxWjHoslGkWgIavK/CodnZGp6B3B7
	 qjNZxF+y81GvB0uL70j2sLZ+w62R8lcdVfyGBn4fw18dJXF+yx15z469vTyUSgdJlqNqw
	 Rxex+DHPlRkejlWtkymy0UGnc3zGJulx7P2I977coO5YI4F7lr5AExLcnaO/bgHFNDio6
	 BzYgOTp0H3YuPLR+/rC6281pmaTY10iUBQ9PInV8SpytfUga2rWZXu0863EB3MK7dSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=afEpTRzR;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0E5606A322
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 02:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=afEpTRzR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=zB
	T8i90gPUBJAaZ/mMGMoTwhAPhqdSdQiYTsCLo82f8=; b=afEpTRzRNO+6QQCx/F
	wMHgMt2x2oDjL9giL+pT3O3KSMb9+w/2Cpb4uCEZaOUbBSVbzyCYUcXbyH0AO2F2
	9mkIdgviFJPz2o9JFh2ZIe2DCsfvSwRM5mQ/eCrbIwzuTeTf9Ndg60Ky+2zn+Gs7
	+kOD0feKwEgrTw2pideeI/36Y=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCXno451BBrRL81Jg--.13278S3;
	Thu, 03 Dec 2026 10:30:20 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	kewei@marvell.com,
	jgarzik@redhat.com,
	ayan@marvell.com,
	jasonchu@marvell.com
Cc: linux-scsi@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH 1/3] scsi: mvsas: drain the tasklet after freeing the IRQ
Date: Thu,  3 Dec 2026 10:29:45 +0800
Message-Id: <20261203022947.575455-2-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203022947.575455-1-fuwh1120@163.com>
References: <20261203022947.575455-1-fuwh1120@163.com>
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
X-CM-TRANSID:QCgvCgCXno451BBrRL81Jg--.13278S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFy3Zr43tr1DKw17KFWfKrg_yoW8XFW7pa
	yfG3yjkr48JF4j9w12kayUA3W5Xws7C34Iga9Fy343XF1UuF9YqFy7JFW2vFZ0yryxX3Wa
	v3Z5t3s5Wr1kJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UX6pdUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7R0jwmsQ1D2dLQAA3z

mvs_pci_remove() kills the tasklet while the shared IRQ handler
can still schedule it. If an interrupt arrives after tasklet_kill(),
the tasklet can run while the driver is freeing its core data.

Mask device interrupts and release the IRQ before killing the
tasklet. Mask interrupts again after the tasklet exits because the
tasklet can re-enable them.

Fixes: 6f8ac161b8b3 ("[SCSI] mvsas: Add support for interrupt tasklet")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/scsi/mvsas/mv_init.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/mvsas/mv_init.c b/drivers/scsi/mvsas/mv_init.c
index 5abc17a2e261..abb56f7429f8 100644
--- a/drivers/scsi/mvsas/mv_init.c
+++ b/drivers/scsi/mvsas/mv_init.c
@@ -588,15 +588,15 @@ static void mvs_pci_remove(struct pci_dev *pdev)
 	core_nr = ((struct mvs_prv_info *)sha->lldd_ha)->n_host;
 	mvi = ((struct mvs_prv_info *)sha->lldd_ha)->mvi[0];
 
-#ifdef CONFIG_SCSI_MVSAS_TASKLET
-	tasklet_kill(&((struct mvs_prv_info *)sha->lldd_ha)->mv_tasklet);
-#endif
-
 	sas_unregister_ha(sha);
 	sas_remove_host(mvi->shost);
 
 	MVS_CHIP_DISP->interrupt_disable(mvi);
 	free_irq(mvi->pdev->irq, sha);
+#ifdef CONFIG_SCSI_MVSAS_TASKLET
+	tasklet_kill(&((struct mvs_prv_info *)sha->lldd_ha)->mv_tasklet);
+	MVS_CHIP_DISP->interrupt_disable(mvi);
+#endif
 	for (i = 0; i < core_nr; i++) {
 		mvi = ((struct mvs_prv_info *)sha->lldd_ha)->mvi[i];
 		mvs_free(mvi);
-- 
2.25.1

