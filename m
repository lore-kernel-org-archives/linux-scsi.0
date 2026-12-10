Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915852;
	b=N12hprhEaTNQjRfEg17iZdXd3kZGwkpfhNnEdJNK2DTGBKtXMLdtZyrBXKWXO4pmk9/Y
	 yWeYVeSrp7Lww7K2aqugZowVR6RkwWgnlfzW0chZKj8D7hXCQ81nM08/XmFArdsOYGyDo
	 uX4fUD9HbeSMMagFP5zkQwX1DRUpuwQYHQnRvU3+ETFsUJaNLcWgR9pfQVRWc9CV0WkAL
	 pc8vOvTAuTKaXxLQo/iP2wv++owMOeZS5okjlOnojjtA085X5Xn9SI4jxxKJ+K4rhHWvR
	 aETxprAsz+3M0ZXysduf213yEoaT3yr41jat4zq/ZDRPcK8tkNa4U1qInEIogGLCtpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915852;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=5qHDvLGFFGG4pAP91CXWmW0ZnDnc6gtj0Dv18hkfFcg=;
	b=CLHnUDDdUEMmUv7F/4QMIJL86+p5QzqvbC3K797x1Q6RFBKt070FlQXibkFt5XyTZLfV
	 DgW1MaRkv6xQ+eHQS64n+fZVL5e/Dsj445U9CyEt3qvZWJjvBxlKKfVMdRFEO2X12z0lQ
	 YnDmz0MHF4x9lMvok9jd4b34LUB6sw5KbTmYfRxLnPJ42ljs73L/uT+nmGs+JNbfDR7lS
	 d1Rjm1/bGUdZ0I2xieLdHKRuzgQDtSsUNnL435djCaKAXlK3tj63TwMe98x/zSp3uxy31
	 50L66aMcBMyJfOHPvf4XCT8UV6wSmI8h9H/heHLiTjwcUzV7KHbAEJNbGiXAhBTiULg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=czL1Wqo3;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1827E606A690;
	Thu, 10 Dec 2026 15:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1827E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=czL1Wqo3
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079acb8e;
	Thu, 10 Dec 2026 23:17:21 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: jinpu.wang@cloud.ionos.com
Cc: james.bottomley@hansenpartnership.com,
	mkp@kernel.org,
	viswas.g@microchip.com,
	ruksar.devadi@microchip.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: pm80xx: Fix potential resource leaks on CCB setup failure
Date: Thu, 10 Dec 2026 23:17:20 +0800
Message-ID: <20261210151720.428976-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26087c8f303a1kunm33fed4319a561
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQhlNVh5MGUsaTEJNTh4aSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=czL1Wqo30XBXROzcyUmgG2H4lQj67t2BkiR0UWEl+FgXPvGmEevZGr2/ly6mAEWmzSjMBwyA3evRT0vqRnMmGEvD9xxWJPzNzx1AsLGX3MKtx/vA5ZFqgOa40qybGN4etBK2d60aRpiC1vmF65igVPk/WnOUpNUlNNgSxbF/x2o=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=5qHDvLGFFGG4pAP91CXWmW0ZnDnc6gtj0Dv18hkfFcg=;
	h=date:mime-version:subject:message-id:from;

CCB initialization errors return directly from probe, bypassing HBA
cleanup. Later probe errors do run pm8001_free(), but that helper
omits the CCB array and its PRD buffers.

Move CCB and device storage cleanup into the common destructor and
allow partially allocated CCB arrays. Route CCB setup errors through
probe rollback, stopping interrupts and tasklets before freeing the
HBA, and release the SAS PHY and port arrays.

This issue was found by our static analysis tool under development.

Fixes: 5a141315ed7c ("scsi: pm80xx: Increase the number of outstanding I/O supported to 1024")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/scsi/pm8001/pm8001_init.c | 35 ++++++++++++++++++-------------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/drivers/scsi/pm8001/pm8001_init.c b/drivers/scsi/pm8001/pm8001_init.c
index 5af81c73a8f8..d709855e7665 100644
--- a/drivers/scsi/pm8001/pm8001_init.c
+++ b/drivers/scsi/pm8001/pm8001_init.c
@@ -198,6 +198,19 @@ static void pm8001_free(struct pm8001_hba_info *pm8001_ha)
 	}
 	PM8001_CHIP_DISP->chip_iounmap(pm8001_ha);
 	flush_workqueue(pm8001_wq);
+	if (pm8001_ha->ccb_info) {
+		size_t prd_size = sizeof(struct pm8001_prd) * PM8001_MAX_DMA_SG;
+
+		for (i = 0; i < pm8001_ha->ccb_count; i++) {
+			struct pm8001_ccb_info *ccb = &pm8001_ha->ccb_info[i];
+
+			if (ccb->buf_prd)
+				dma_free_coherent(&pm8001_ha->pdev->dev, prd_size,
+						  ccb->buf_prd, ccb->ccb_dma_handle);
+		}
+		kfree(pm8001_ha->ccb_info);
+	}
+	kfree(pm8001_ha->devices);
 	bitmap_free(pm8001_ha->rsvd_tags);
 	kfree(pm8001_ha);
 }
@@ -1178,7 +1191,7 @@ static int pm8001_pci_probe(struct pci_dev *pdev,
 
 	rc = pm8001_init_ccb_tag(pm8001_ha);
 	if (rc)
-		goto err_out_enable;
+		goto err_out_ha_free;
 
 
 	PM8001_CHIP_DISP->chip_post_init(pm8001_ha);
@@ -1228,7 +1241,13 @@ static int pm8001_pci_probe(struct pci_dev *pdev,
 err_out_shost:
 	scsi_remove_host(pm8001_ha->shost);
 err_out_ha_free:
+	PM8001_CHIP_DISP->interrupt_disable(pm8001_ha, 0xFF);
+	PM8001_CHIP_DISP->chip_soft_rst(pm8001_ha);
+	pm8001_free_irq(pm8001_ha);
+	pm8001_kill_tasklet(pm8001_ha);
 	pm8001_free(pm8001_ha);
+	kfree(sha->sas_phy);
+	kfree(sha->sas_port);
 err_out_free:
 	kfree(sha);
 err_out_free_host:
@@ -1268,7 +1287,7 @@ static int pm8001_init_ccb_tag(struct pm8001_hba_info *pm8001_ha)
 	if (!pm8001_ha->ccb_info) {
 		pm8001_dbg(pm8001_ha, FAIL,
 			   "Unable to allocate memory for ccb\n");
-		goto err_out_noccb;
+		goto err_out;
 	}
 	for (i = 0; i < ccb_count; i++) {
 		pm8001_ha->ccb_info[i].buf_prd = dma_alloc_coherent(dev,
@@ -1287,8 +1306,6 @@ static int pm8001_init_ccb_tag(struct pm8001_hba_info *pm8001_ha)
 
 	return 0;
 
-err_out_noccb:
-	kfree(pm8001_ha->devices);
 err_out:
 	return -ENOMEM;
 }
@@ -1297,7 +1314,6 @@ static void pm8001_pci_remove(struct pci_dev *pdev)
 {
 	struct sas_ha_struct *sha = pci_get_drvdata(pdev);
 	struct pm8001_hba_info *pm8001_ha = sha->lldd_ha;
-	int i;
 
 	sas_unregister_ha(sha);
 	sas_remove_host(pm8001_ha->shost);
@@ -1309,15 +1325,6 @@ static void pm8001_pci_remove(struct pci_dev *pdev)
 	pm8001_kill_tasklet(pm8001_ha);
 	scsi_host_put(pm8001_ha->shost);
 
-	for (i = 0; i < pm8001_ha->ccb_count; i++) {
-		dma_free_coherent(&pm8001_ha->pdev->dev,
-			sizeof(struct pm8001_prd) * PM8001_MAX_DMA_SG,
-			pm8001_ha->ccb_info[i].buf_prd,
-			pm8001_ha->ccb_info[i].ccb_dma_handle);
-	}
-	kfree(pm8001_ha->ccb_info);
-	kfree(pm8001_ha->devices);
-
 	pm8001_free(pm8001_ha);
 	kfree(sha->sas_phy);
 	kfree(sha->sas_port);

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
