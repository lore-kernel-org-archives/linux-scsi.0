Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236974;
	b=g0vk7R3SPW9liJX+mL/HeCGAduHHftWxK3EGsyyzAUfLuMmrpu6oJ/03EAK6V2ljBun7
	 ZyOcSkpKInGKZrLiHCVdpbzq9z8ckx+5mjlLwo+HiLRJbX020Eikc6MqttgOHBicjnYr9
	 +TmG2buaTDhLaSQQBrhLQl73CVbH3l/5XHoa6PaQ/Y/59XgDmOGpc/9w1r7XnrzQHD/z6
	 hx9YNGqQrecNO5aclkvqI5GUSP6KCu+jAaGkp9PAgkNwrEa7VfcTan5M6Pubhm7OLeZOY
	 KjneEeS9uXCqhxH09Oji6ZgyHsI1ukDN89Ssk6wJ4SQArJMam1IsPEgLbSydPRVNyAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236974;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=1Z6SNjbk44zRwhme3nKAQmQl/Ys35gQTZNhtf548CQg=;
	b=rvqpRvZglzWzhTkqAeXAF4o4NmHMCNjNjgq4R5bzUPjsPKi3znfHz4/kGGLJDtBoJjWt
	 hKeZWAgiQcD8Y9FCxY4arFlhWSCglTTFkm+0y5nCNZIgdlq4tKsBJ+PFtkpjidxdaYz/N
	 I8WF+FRb6sOtSzviuDdLbtIfOmqePoD2PLzLSMDr/mGZXM5LH7jHhGaioHnHk3TVNsQR5
	 NaXdNEsupNbtdT4OwKbUbLQ2H+05qTd3rrWbKy04/E+lFYbojHqRGHlVAu5uDRl2YA9WJ
	 unRzwZpLbROAJ5FOih483eQqZohYG50LiNu7FTKUYoD1BqdEPEk54CjQOH9sLaL8l0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=S+UzJoOb;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B18606A6B9;
	Mon, 14 Dec 2026 08:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B18606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=S+UzJoOb
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d387f70;
	Mon, 14 Dec 2026 16:29:29 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jack Wang <jinpu.wang@cloud.ionos.com>,
	linux-scsi@vger.kernel.org
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: pm8001: register IRQs after the CCB table is allocated
Date: Mon, 14 Dec 2026 16:29:29 +0800
Message-ID: <20261214082929.2497433-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa273abd1c203a1kunmf17720621902a8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQh1JVkxKHU9DTkIeGUhCHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=S+UzJoObHLEPbNaXwS8FINHKAJzUInwUNc8zmNZ1Vj6xDTGGxJsBVUc0adG+yTZTxiBrQIjQ6G/OjUMdwRIzpfpSt5XtCbqdUI5abtPubypJRjlevPTXkFBPvn07ARJp+JUj6Iwxk5krZvRPYxzvRyUWvVFLe+8NdeemBLJlT3E=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=1Z6SNjbk44zRwhme3nKAQmQl/Ys35gQTZNhtf548CQg=;
	h=date:mime-version:subject:message-id:from;

pm8001_alloc() requests the interrupt handlers before the queue locks
are initialized, and pm8001_pci_probe() does so long before
chip_init() and pm8001_init_ccb_tag() allocate the CCB table.  An
interrupt in that window, on the shared INTx line or from a stale
MSI-X vector, runs process_oq() on an uninitialized oq_lock and can
queue IO_FATAL_ERROR work that dereferences the still-NULL ccb_info.

Split the MSI-X vector setup, which pm8001_alloc() needs to size the
queues, from handler registration, and request the handlers in
pm8001_pci_probe() after pm8001_init_ccb_tag() succeeded.

Fixes: 05c6c029a44d ("scsi: pm80xx: Increase number of supported queues")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested (default and W=1) with the patch on v7.3
(c03c1a14507d); the patched object builds without new warnings.  The
patch applies to v7.4-rc6 (292ac9b693fa) and to the master snapshot
b3b75d4f18c4.  Runtime testing was not possible: the shared test kernel
has no libsas, and there is no PMC-Sierra adapter or MPI model.  The
resume path still goes through the combined setup-and-register helper.
checkpatch --strict is clean.

 drivers/scsi/pm8001/pm8001_init.c | 51 +++++++++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 8 deletions(-)

diff --git a/drivers/scsi/pm8001/pm8001_init.c b/drivers/scsi/pm8001/pm8001_init.c
index 5af81c73a8f8..3ba957af8ddd 100644
--- a/drivers/scsi/pm8001/pm8001_init.c
+++ b/drivers/scsi/pm8001/pm8001_init.c
@@ -301,6 +301,8 @@ static irqreturn_t pm8001_interrupt_handler_intx(int irq, void *dev_id)
 	return pm8001_handle_irq(pm8001_ha, 0);
 }
 
+static u32 pm8001_setup_irq(struct pm8001_hba_info *pm8001_ha);
+static u32 pm8001_register_irq(struct pm8001_hba_info *pm8001_ha);
 static u32 pm8001_request_irq(struct pm8001_hba_info *pm8001_ha);
 static void pm8001_free_irq(struct pm8001_hba_info *pm8001_ha);
 
@@ -322,8 +324,8 @@ static int pm8001_alloc(struct pm8001_hba_info *pm8001_ha,
 	pm8001_dbg(pm8001_ha, INIT, "pm8001_alloc: PHY:%x\n",
 		   pm8001_ha->chip->n_phy);
 
-	/* Request Interrupt */
-	rc = pm8001_request_irq(pm8001_ha);
+	/* Set up interrupt vectors */
+	rc = pm8001_setup_irq(pm8001_ha);
 	if (rc)
 		goto err_out;
 
@@ -1041,10 +1043,10 @@ static u32 pm8001_request_msix(struct pm8001_hba_info *pm8001_ha)
 }
 
 /**
- * pm8001_request_irq - register interrupt
+ * pm8001_setup_irq - set up interrupt vectors
  * @pm8001_ha: our ha struct.
  */
-static u32 pm8001_request_irq(struct pm8001_hba_info *pm8001_ha)
+static u32 pm8001_setup_irq(struct pm8001_hba_info *pm8001_ha)
 {
 	struct pci_dev *pdev = pm8001_ha->pdev;
 	int rc;
@@ -1060,10 +1062,6 @@ static u32 pm8001_request_irq(struct pm8001_hba_info *pm8001_ha)
 		if (!pdev->msix_cap || !pci_msi_enabled())
 			goto use_intx;
 
-		rc = pm8001_request_msix(pm8001_ha);
-		if (rc)
-			return rc;
-
 		pm8001_ha->use_msix = true;
 
 		return 0;
@@ -1076,11 +1074,45 @@ static u32 pm8001_request_irq(struct pm8001_hba_info *pm8001_ha)
 	pm8001_ha->irq_vector[0].irq_id = 0;
 	pm8001_ha->irq_vector[0].drv_inst = pm8001_ha;
 
+	return 0;
+}
+
+/**
+ * pm8001_register_irq - register interrupt handlers
+ * @pm8001_ha: our ha struct.
+ */
+static u32 pm8001_register_irq(struct pm8001_hba_info *pm8001_ha)
+{
+	struct pci_dev *pdev = pm8001_ha->pdev;
+	int rc;
+
+	if (pm8001_ha->use_msix) {
+		rc = pm8001_request_msix(pm8001_ha);
+		if (rc)
+			return rc;
+		return 0;
+	}
+
 	return request_irq(pdev->irq, pm8001_interrupt_handler_intx,
 			   IRQF_SHARED, pm8001_ha->name,
 			   SHOST_TO_SAS_HA(pm8001_ha->shost));
 }
 
+/**
+ * pm8001_request_irq - set up and register interrupt
+ * @pm8001_ha: our ha struct.
+ */
+static u32 pm8001_request_irq(struct pm8001_hba_info *pm8001_ha)
+{
+	u32 rc;
+
+	rc = pm8001_setup_irq(pm8001_ha);
+	if (rc)
+		return rc;
+
+	return pm8001_register_irq(pm8001_ha);
+}
+
 static void pm8001_free_irq(struct pm8001_hba_info *pm8001_ha)
 {
 	struct pci_dev *pdev = pm8001_ha->pdev;
@@ -1180,6 +1212,9 @@ static int pm8001_pci_probe(struct pci_dev *pdev,
 	if (rc)
 		goto err_out_enable;
 
+	rc = pm8001_register_irq(pm8001_ha);
+	if (rc)
+		goto err_out_ha_free;
 
 	PM8001_CHIP_DISP->chip_post_init(pm8001_ha);
 
-- 
2.43.0
