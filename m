Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915627;
	b=hoY6CAX4uKbuvpyhc5mvEIWcESTbaVBjlf/RunScgZXWxUXCNbQlfZabCJ9g3FLwFfgC
	 vI0NPWF2ZuuuvzzuyLVwxyDRD86d8x1K4xHcL5J6lGZi2q/fwzX+zv7p0MOsY0bV6PZmw
	 PGWdzBSk17cVB8z6UExIsYkGLHFyzZqu0+kiPsf3MWxIpdah4CWzIWTU5cQqVZnS1SlBo
	 zn7j5aQx2geZZINGDC6o6/EiyMzT5LCuJ0PDg1odW8/v/0eNTw5J6QDp1Q/CMtw+4lWnM
	 WgV0lA5br1SzzyMdAIoeCcmO7SpsH2CME4ecD/XOB+V94LIB1aGdXCP0FkqX7zyInPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915627;
	h=DMARC-Filter:DKIM-Signature:Cc:Date:Content-Type:From:Message-Id:
	 Subject:X-Mailer:X-Lms-Return-Path:Content-Transfer-Encoding:To:
	 Mime-Version:X-Original-From;
	bh=atTUFKKBWvohApCOe8qMwxM5fL1dlzsCCwz6YIQFrFI=;
	b=tOoLY9VpBv+0iPaJ8wYe6nNyMkJAGaGlxgUnk4jbQsJmw8ttXqNGNs4xYxRLATEZWrsJ
	 0q4CiTbhM4G7/w4Nu2vJaXQYRfLXxQoEj1hBj9OeMMUk/n/8YIWGkzKSLCi/uM/9uDgvY
	 ifm4wIRFKkXPlkqlG3rHmKaQqu4MXJU2TrJOK1As+/74rLTdPRJLucLQfPVfI1DZGR8pR
	 L/7rUyJu50qYoo3lyTi8u2KowMhmEkULYL/iZU5JKEbBD0RsW6rOckgiGI2F2foQr6kDT
	 SXtm/I2vpvb7/zmOLCKR1hXN9SRHX0KZsvfw4m17Q8D94AOmGE7T6eDRmJMIriyvAgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="WL/jE1ZA";
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78645606A31A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 05:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78645606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WL/jE1ZA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797915620; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=atTUFKKBWvohApCOe8qMwxM5fL1dlzsCCwz6YIQFrFI=;
 b=WL/jE1ZAcqoMI68c4miE6oTq79QR41NqNYiaIqOojmwIf9aYGJ9n4k9VOiCwo/bPisgtAJ
 cpuEP/wHCGmDtKXNu3Zdb1o6HdnjeWtTKQP05FM61h0vxmzMBzStJroALFqRAEePefLJE5
 Un274fDF8Vzjun4FioQd5+z685FHbIrM/kgVqtQ+jWhalkqPOIKyPG6xaPe0SnM6xkkIP3
 NdTy4mMhDUZDdFf3Nd0PSl1DPIg434HLzWNx25umuVAU1VYAjnBS834DgLYxV2CY8g1wTb
 cDUV0aBjN89N38XhBBQ4tGdf47qGu3u45dBe2vIfZx3k4FcrXEPv6ALdSKbp8A==
Cc: "Laurence Oberman" <loberman@redhat.com>, 
	<MPT-FusionLinux.pdl@broadcom.com>, <linux-scsi@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Tue, 22 Dec 2026 13:00:14 +0800
Content-Type: text/plain; charset=UTF-8
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Message-Id: <20261222050014.12237-1-zhujia.zj@bytedance.com>
Subject: [PATCH v2] scsi: mpt3sas: Fix use-after-free when dead IOC removal races with hotplug
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Lms-Return-Path: <lba+26b2a03e2+c465d8+vger.kernel.org+zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
To: "Sathya Prakash" <sathya.prakash@broadcom.com>, 
	"Sreekanth Reddy" <sreekanth.reddy@broadcom.com>, 
	"Suganath Prabu Subramani" <suganath-prabu.subramani@broadcom.com>, 
	"Ranjan Kumar" <ranjan.kumar@broadcom.com>, 
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K . Petersen" <mkp@kernel.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>

The fault watchdog starts a kthread to remove a dead IOC. If PCIe
hotplug removes the device first, scsih_remove() can free the SCSI host
and its embedded IOC before the kthread uses them. The PCI device can
also be freed. Module unload can free the driver's text while the
kthread is still running.

Take references to the PCI device and the module before starting the
kthread, and pass the PCI device as its argument. Check whether the
device is still registered under the PCI rescan/remove lock before
removing it. Release the references if thread creation fails or when
the thread exits.

Fixes: f92363d12359 ("[SCSI] mpt3sas: add new driver supporting 12GB SAS")
Cc: stable@vger.kernel.org
Tested-by: Laurence Oberman <loberman@redhat.com>
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
Changes in v2:
- Drop the unneeded watchdog and remove_host changes (Laurence Oberman,
  Sashiko).
- Add Laurence Oberman's Tested-by tag from SAS3224 hardware testing.
- Link to v1: https://lore.kernel.org/r/20261221140344.4310-1-zhujia.zj@bytedance.com

 drivers/scsi/mpt3sas/mpt3sas_base.c | 44 +++++++++++++++++------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
index b33a3e49608dd..7d63511450b46 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -599,25 +599,21 @@ static void _clone_sg_entries(struct MPT3SAS_ADAPTER *ioc,
 
 /**
  *  mpt3sas_remove_dead_ioc_func - kthread context to remove dead ioc
- * @arg: input argument, used to derive ioc
+ * @arg: PCI device to remove
  *
- * Return:
- * 0 if controller is removed from pci subsystem.
- * -1 for other case.
+ * Return: Does not return (the thread exits with status 0).
  */
 static int mpt3sas_remove_dead_ioc_func(void *arg)
 {
-	struct MPT3SAS_ADAPTER *ioc = (struct MPT3SAS_ADAPTER *)arg;
-	struct pci_dev *pdev;
+	struct pci_dev *pdev = arg;
 
-	if (!ioc)
-		return -1;
+	pci_lock_rescan_remove();
+	if (device_is_registered(&pdev->dev))
+		pci_stop_and_remove_bus_device(pdev);
+	pci_unlock_rescan_remove();
 
-	pdev = ioc->pdev;
-	if (!pdev)
-		return -1;
-	pci_stop_and_remove_bus_device_locked(pdev);
-	return 0;
+	pci_dev_put(pdev);
+	module_put_and_kthread_exit(0);
 }
 
 /**
@@ -710,6 +706,8 @@ _base_fault_reset_work(struct work_struct *work)
 
 	doorbell = mpt3sas_base_get_iocstate(ioc, 0);
 	if ((doorbell & MPI2_IOC_STATE_MASK) == MPI2_IOC_STATE_MASK) {
+		struct pci_dev *pdev;
+
 		ioc_err(ioc, "SAS host is non-operational !!!!\n");
 
 		/* It may be possible that EEH recovery can resolve some of
@@ -740,15 +738,25 @@ _base_fault_reset_work(struct work_struct *work)
 		 * take some time to execute.
 		 */
 		ioc->remove_host = 1;
-		/*Remove the Dead Host */
-		p = kthread_run(mpt3sas_remove_dead_ioc_func, ioc,
-		    "%s_dead_ioc_%d", ioc->driver_name, ioc->id);
-		if (IS_ERR(p))
+		pdev = pci_dev_get(ioc->pdev);
+		if (!pdev)
+			return;
+		if (!try_module_get(THIS_MODULE)) {
+			pci_dev_put(pdev);
+			return;
+		}
+
+		p = kthread_run(mpt3sas_remove_dead_ioc_func, pdev,
+				"%s_dead_ioc_%d", ioc->driver_name, ioc->id);
+		if (IS_ERR(p)) {
+			module_put(THIS_MODULE);
+			pci_dev_put(pdev);
 			ioc_err(ioc, "%s: Running mpt3sas_dead_ioc thread failed !!!!\n",
 				__func__);
-		else
+		} else {
 			ioc_err(ioc, "%s: Running mpt3sas_dead_ioc thread success !!!!\n",
 				__func__);
+		}
 		return; /* don't rearm timer */
 	}
 
-- 
2.39.5 (Apple Git-154)
