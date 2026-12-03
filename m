Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265048;
	b=LY3uYpxHr/88RJBbLGqAmBF8h/mPN/CM9B/Ib3xoIpXRgIyntqKjAJyNhAR4ZK24ZFx5
	 3s7meBXkPAnL2hYNjzCHbgKjqFJCCpg71AooSngn9wnw8YW7R4ZTKUeHr0sHEs7XE7HRe
	 zFLILcceYxQDnONXk4pK8j4pUy95N6ZGT1vkhL/0Il1aoTFZCcQ4n6XwDsNK5s+WsJ2Tc
	 +5TLcxWgg+1MBMK1AQDeKB351EPJICa5OcQZ+Unu8Z5efsYHUvjAALnqPK4F+UIoF3SQ9
	 AJFGE3ju4usbcULDODW3mY23equACnTJHrQyQSgS42AD/NANQcyIPGnb1eK9JL+RCvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265048;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=E3PX65mWzZ7nC8M/0LVLDcZweTsXjo0j9ETkJmF42Lc=;
	b=f14Oi0ktNe4BwQthDBjkH2q3XQjJt156XC1M5lpeUIFGH/k0sPDw1BUvnL1makcNj9N3
	 RE6PtQYguhyowA0H7ATv+GZLwEdlJ6bije/nN/VCrxniYpbDaAAKlIc2SIFxxLTviTyTF
	 sK1KIVsprmzp+tpYvAguez/XrK9sLmuwkAvoem/yHfI2n9YBajLJ3ivYl8zq3m0FQSSTO
	 dITLsmhLP0L7GczzZNEB6AOpjAwcsAr8ZwdsCNr65cQaher+UtI13dDQT4syVoC0iYvjV
	 M1DHk9WD23+mCJQ9sC87Z+79arxm5znMy/hrktFoyLZXYsNtqwB2QKQspqKFGt8gFTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=akeinf0Q;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7B7606A32F
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 02:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C7B7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=akeinf0Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=E3
	PX65mWzZ7nC8M/0LVLDcZweTsXjo0j9ETkJmF42Lc=; b=akeinf0Q9XiKAM7aJB
	hnxJ93TYtFlERH6jdN/5M0QTPH0S+H2KbTFi1pTOgqVERfMiQhRBu2s7gKHIfeXS
	VQtp1n3YqkwF6l6iCdKskvdS9Zbz5+D5Gpd6PGo/r2bVxjvX5f8i978ddAx/+NnX
	JK+wAsrPhKD4s+sjXyC5VImGM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCXno451BBrRL81Jg--.13278S4;
	Thu, 03 Dec 2026 10:30:21 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	kewei@marvell.com,
	jgarzik@redhat.com,
	ayan@marvell.com,
	jasonchu@marvell.com
Cc: linux-scsi@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH 2/3] scsi: mvsas: release the shared SCSI host reference once
Date: Thu,  3 Dec 2026 10:29:46 +0800
Message-Id: <20261203022947.575455-3-fuwh1120@163.com>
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
X-CM-TRANSID:QCgvCgCXno451BBrRL81Jg--.13278S4
X-Coremail-Antispam: 1Uf129KBjvJXoW3XF4UurWrZF4kZF1rWr4UJwb_yoW7AFy5pa
	y5W3y5KrW8GrnFgr1UGF4UA3Zxtws7A3yYgw4fG34fGr4Yk34vqF1kuFW7ZFZxArZ7t3W3
	tFWDt3W8WFy8Ga7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U773PUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7h0jwmsQ1D2rpwAA3M

mvs_pci_init() allocates one SCSI host per PCI device and passes it
to every core. mvs_free() drops the same host reference each time a
core is freed, which can release the host too early on multicore
adapters. Probe failures can also bypass the last put.

Keep the reference with the PCI driver. Unwind any allocated cores
on probe failure after disabling PCI bus mastering, including the
current core if chip initialization fails. Remove the SCSI host only
if scsi_add_host() succeeded. Drop the host reference once, after
the cores are freed, on both probe failure and driver removal.

Fixes: 20b09c2992fe ("[SCSI] mvsas: add support for 94xx; layout change; bug fixes")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/scsi/mvsas/mv_init.c | 76 +++++++++++++++++-------------------
 1 file changed, 36 insertions(+), 40 deletions(-)

diff --git a/drivers/scsi/mvsas/mv_init.c b/drivers/scsi/mvsas/mv_init.c
index abb56f7429f8..13b37b5e6511 100644
--- a/drivers/scsi/mvsas/mv_init.c
+++ b/drivers/scsi/mvsas/mv_init.c
@@ -121,8 +121,6 @@ static void mvs_free(struct mvs_info *mvi)
 				  mvi->bulk_buffer1, mvi->bulk_buffer_dma1);
 
 	MVS_CHIP_DISP->chip_iounmap(mvi);
-	if (mvi->shost)
-		scsi_host_put(mvi->shost);
 	list_for_each_entry(mwq, &mvi->wq_list, entry)
 		cancel_delayed_work_sync(&mwq->work_q);
 	kfree(mvi->rsvd_tags);
@@ -477,6 +475,8 @@ static int mvs_pci_init(struct pci_dev *pdev, const struct pci_device_id *ent)
 	irq_handler_t irq_handler = mvs_interrupt;
 	struct Scsi_Host *shost = NULL;
 	const struct mvs_chip_info *chip;
+	struct sas_ha_struct *sha;
+	struct mvs_prv_info *mpi;
 
 	dev_printk(KERN_INFO, &pdev->dev,
 		"mvsas: driver version %s\n", DRV_VERSION);
@@ -501,28 +501,27 @@ static int mvs_pci_init(struct pci_dev *pdev, const struct pci_device_id *ent)
 	}
 
 	chip = &mvs_chips[ent->driver_data];
-	SHOST_TO_SAS_HA(shost) =
-		kzalloc_objs(struct sas_ha_struct, 1);
-	if (!SHOST_TO_SAS_HA(shost)) {
-		scsi_host_put(shost);
+	sha = kzalloc_obj(*sha);
+	if (!sha) {
 		rc = -ENOMEM;
-		goto err_out_regions;
+		goto err_put_host;
 	}
 
+	SHOST_TO_SAS_HA(shost) = sha;
 	rc = mvs_prep_sas_ha_init(shost, chip);
 	if (rc) {
-		scsi_host_put(shost);
 		rc = -ENOMEM;
-		goto err_out_regions;
+		goto err_put_host;
 	}
 
-	pci_set_drvdata(pdev, SHOST_TO_SAS_HA(shost));
+	mpi = sha->lldd_ha;
+	pci_set_drvdata(pdev, sha);
 
 	do {
 		mvi = mvs_pci_alloc(pdev, ent, shost, nhost);
 		if (!mvi) {
 			rc = -ENOMEM;
-			goto err_out_regions;
+			goto err_free_cores;
 		}
 
 		memset(&mvi->hba_info_param, 0xFF,
@@ -531,33 +530,25 @@ static int mvs_pci_init(struct pci_dev *pdev, const struct pci_device_id *ent)
 		mvs_init_sas_add(mvi);
 
 		mvi->instance = nhost;
-		rc = MVS_CHIP_DISP->chip_init(mvi);
-		if (rc) {
-			mvs_free(mvi);
-			goto err_out_regions;
-		}
 		nhost++;
+		rc = MVS_CHIP_DISP->chip_init(mvi);
+		if (rc)
+			goto err_free_cores;
 	} while (nhost < chip->n_host);
 #ifdef CONFIG_SCSI_MVSAS_TASKLET
-	{
-	struct mvs_prv_info *mpi = SHOST_TO_SAS_HA(shost)->lldd_ha;
-
-	tasklet_init(&(mpi->mv_tasklet), mvs_tasklet,
-		     (unsigned long)SHOST_TO_SAS_HA(shost));
-	}
+	tasklet_init(&mpi->mv_tasklet, mvs_tasklet, (unsigned long)sha);
 #endif
 
 	mvs_post_sas_ha_init(shost, chip);
 
 	rc = scsi_add_host(shost, &pdev->dev);
 	if (rc)
-		goto err_out_shost;
+		goto err_free_cores;
 
-	rc = sas_register_ha(SHOST_TO_SAS_HA(shost));
+	rc = sas_register_ha(sha);
 	if (rc)
 		goto err_out_shost;
-	rc = request_irq(pdev->irq, irq_handler, IRQF_SHARED,
-		DRV_NAME, SHOST_TO_SAS_HA(shost));
+	rc = request_irq(pdev->irq, irq_handler, IRQF_SHARED, DRV_NAME, sha);
 	if (rc)
 		goto err_not_sas;
 
@@ -568,9 +559,15 @@ static int mvs_pci_init(struct pci_dev *pdev, const struct pci_device_id *ent)
 	return 0;
 
 err_not_sas:
-	sas_unregister_ha(SHOST_TO_SAS_HA(shost));
+	sas_unregister_ha(sha);
 err_out_shost:
-	scsi_remove_host(mvi->shost);
+	sas_remove_host(shost);
+err_free_cores:
+	pci_clear_master(pdev);
+	while (nhost)
+		mvs_free(mpi->mvi[--nhost]);
+err_put_host:
+	scsi_host_put(shost);
 err_out_regions:
 	pci_release_regions(pdev);
 err_out_disable:
@@ -581,26 +578,25 @@ err_out_enable:
 
 static void mvs_pci_remove(struct pci_dev *pdev)
 {
-	unsigned short core_nr, i = 0;
 	struct sas_ha_struct *sha = pci_get_drvdata(pdev);
-	struct mvs_info *mvi = NULL;
-
-	core_nr = ((struct mvs_prv_info *)sha->lldd_ha)->n_host;
-	mvi = ((struct mvs_prv_info *)sha->lldd_ha)->mvi[0];
+	struct mvs_prv_info *mpi = sha->lldd_ha;
+	struct mvs_info *mvi = mpi->mvi[0];
+	unsigned short i;
 
 	sas_unregister_ha(sha);
-	sas_remove_host(mvi->shost);
+	sas_remove_host(sha->shost);
 
 	MVS_CHIP_DISP->interrupt_disable(mvi);
-	free_irq(mvi->pdev->irq, sha);
+	free_irq(pdev->irq, sha);
 #ifdef CONFIG_SCSI_MVSAS_TASKLET
-	tasklet_kill(&((struct mvs_prv_info *)sha->lldd_ha)->mv_tasklet);
+	tasklet_kill(&mpi->mv_tasklet);
 	MVS_CHIP_DISP->interrupt_disable(mvi);
 #endif
-	for (i = 0; i < core_nr; i++) {
-		mvi = ((struct mvs_prv_info *)sha->lldd_ha)->mvi[i];
-		mvs_free(mvi);
-	}
+	pci_clear_master(pdev);
+	for (i = 0; i < mpi->n_host; i++)
+		mvs_free(mpi->mvi[i]);
+
+	scsi_host_put(sha->shost);
 	kfree(sha->sas_phy);
 	kfree(sha->sas_port);
 	kfree(sha);
-- 
2.25.1

