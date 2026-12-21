Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861835;
	b=Tz5hMOxIb/R5h6RDhLUFsrrUdWsGlid3Fpz138/e9WsSEyf0LjtW/eARphTztVqzC8us
	 FFUNecRm647EZMB+qXn/O61cpYkkPc/bFH/TUY1ZH07/cfme2NU/W5zr11vOFjxxm6tPI
	 qMsGoM/jUGWFQM4SQDKJGltChwcycgMNZ3v9frHtoBSRozAMnrw/nHYjYTx1eJStNCzzB
	 uEeD3PEcpoPWCxIamPfxb8QMQE3nK5J3NVQtp6reBliBBvLtHxra08iDLER/7K/G+QJfn
	 KSq5FAgZHJxcO5Yk3hxtKC2B8NME3nnnkZ/hTWoE7ZCAFhHRKoxb3q19q5/AXgsjo7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861835;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:
	 Content-Transfer-Encoding:X-Lms-Return-Path:Content-Type:Mime-Version:
	 Message-Id:To:Subject:Date:X-Mailer:Cc:From;
	bh=+53bNOVlSQ8eSwUsq8Fj1WMCAY7xm0dek2k6GAeZnao=;
	b=RZ2GgVbPPshkQRzp3pc1koerxcxpHsRYHP6jNDlTJZO4F7Qc8B6y42pCiycKdPbD0HY2
	 tolaQbfJghK+7p/i3987Y79Z9NQ9J61eZffAPn4hShJz/GIXJmOUvrDZ6C2K4SUIucFB/
	 X3Pfw2LpVkl3i5FTKiUPF4/d+Oi9sCoC7M19XD7XaxuG6JEY7bTdOGsGdmEhJ9PnbVWyd
	 5cHM7IBYfLyPI48Vng23ZdsDIONy5OF5XK5hPRLYSKNc/hiXazvUP/lGCJJqHCyyxDrXr
	 81niMNgs0lgCJLup1rgyV6phcCp/Dqbarnheic7pqCis2BL83lCFfz1zSEGttRwEb1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=iAcKojaL;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B95B606A333
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 14:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B95B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=iAcKojaL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797861829; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=+53bNOVlSQ8eSwUsq8Fj1WMCAY7xm0dek2k6GAeZnao=;
 b=iAcKojaLO+NKLZqkaes5XtdMTXOHegE8HcJz0fUAYgR95SezJ+yAH3vYF7+62viXROL3NT
 y7TD0nf4ohTzdpCkrIrtiwPPSV4ALG01IZzHKQemRzPp/+awIPYlLEIqX7QV6bDkKWOme/
 eyoAfoHb1CtgzQ2cfrzl84hzzmRWHiOBtk3P913wU8hj1AmjQMbKAVcu8ZTrEOURgLw/7T
 e2HT6nL56Gyjb6KMltex2d5QQ4c8fovkaW0Y0UUCzM9llhk5/o26kv2iyIKo/HT4BKOb4S
 1FUCHTVyCtTKC4Xenl9tEEPQSyZ717I+nyDhkQwSCvmEI3lp7GS3l+V75DlG2A==
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b2931c3+72f589+vger.kernel.org+zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-Id: <20261221140344.4310-1-zhujia.zj@bytedance.com>
To: "Sathya Prakash" <sathya.prakash@broadcom.com>, 
	"Sreekanth Reddy" <sreekanth.reddy@broadcom.com>, 
	"Suganath Prabu Subramani" <suganath-prabu.subramani@broadcom.com>, 
	"Ranjan Kumar" <ranjan.kumar@broadcom.com>, 
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K . Petersen" <mkp@kernel.org>
Subject: [PATCH] scsi: mpt3sas: Fix use-after-free when dead IOC removal races with hotplug
Date: Mon, 21 Dec 2026 22:03:44 +0800
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Cc: <MPT-FusionLinux.pdl@broadcom.com>, <linux-scsi@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>

When an HBA drops off the PCIe bus, PCIe hotplug removal (pciehp) and
the driver's fault watchdog (_base_fault_reset_work()) trigger at the
same time:

  pciehp                          fault_reset_work / dead_ioc kthread
  ------                          -----------------------------------
                                  _base_fault_reset_work()
                                    /* doorbell == 0xffffffff */
                                    kthread_run(..., ioc, ...)
  pciehp_unconfigure_device()
    pci_lock_rescan_remove()
    pci_stop_and_remove_bus_device()
      scsih_remove()
        /* watchdog still active */
        scsi_host_put()           mpt3sas_remove_dead_ioc_func(ioc)
          /* ioc freed */           pdev = ioc->pdev; /* UAF */
      pci_destroy_dev()             pci_stop_and_remove_bus_device_locked()
        /* pdev freed */              /* UAF on pdev */
    pci_unlock_rescan_remove()

If mpt3sas is unloaded right after removal, the detached kthread can
also still be executing freed module text.

Pin pci_dev and THIS_MODULE before spawning the removal kthread, pass
pdev instead of ioc, and check device_is_registered() under
pci_rescan_remove_lock before removing the device. Also stop the fault
watchdog at the start of scsih_remove() and scsih_shutdown().

Fixes: f92363d12359 ("[SCSI] mpt3sas: add new driver supporting 12GB SAS")
Cc: stable@vger.kernel.org
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
Testing:
Verified in QEMU (CONFIG_KASAN=y, CONFIG_PROVE_LOCKING=y) with an
out-of-tree virtual SAS2008 harness injecting doorbell 0xffffffff while
racing sysfs PCI removal and rmmod against mpt3sas_dead_ioc:
- Unpatched: deterministically triggers KASAN use-after-free in
  mpt3sas_remove_dead_ioc_func+0x59/0x70 reading freed ioc->pdev, and
  kernel panic (Oops: int3) if rmmod completes before the kthread exits.
- Patched: 10/10 concurrent remove + rmmod/insmod cycles pass with zero
  KASAN, lockdep, or oops warnings.

 drivers/scsi/mpt3sas/mpt3sas_base.c  | 47 ++++++++++++++++++----------
 drivers/scsi/mpt3sas/mpt3sas_scsih.c |  3 +-
 2 files changed, 32 insertions(+), 18 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
index b33a3e49608dd..ee4716bd2fa90 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -599,24 +599,21 @@ static void _clone_sg_entries(struct MPT3SAS_ADAPTER *ioc,
 
 /**
  *  mpt3sas_remove_dead_ioc_func - kthread context to remove dead ioc
- * @arg: input argument, used to derive ioc
+ * @arg: input argument, used to derive pci_dev
  *
- * Return:
- * 0 if controller is removed from pci subsystem.
- * -1 for other case.
+ * Return: 0 on exit.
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
+	pci_dev_put(pdev);
+	module_put_and_kthread_exit(0);
 	return 0;
 }
 
@@ -703,6 +700,10 @@ _base_fault_reset_work(struct work_struct *work)
 
 
 	spin_lock_irqsave(&ioc->ioc_reset_in_progress_lock, flags);
+	if (ioc->remove_host) {
+		spin_unlock_irqrestore(&ioc->ioc_reset_in_progress_lock, flags);
+		return;
+	}
 	if ((ioc->shost_recovery && (ioc->ioc_coredump_loop == 0)) ||
 			ioc->pci_error_recovery)
 		goto rearm_timer;
@@ -710,6 +711,8 @@ _base_fault_reset_work(struct work_struct *work)
 
 	doorbell = mpt3sas_base_get_iocstate(ioc, 0);
 	if ((doorbell & MPI2_IOC_STATE_MASK) == MPI2_IOC_STATE_MASK) {
+		struct pci_dev *pdev;
+
 		ioc_err(ioc, "SAS host is non-operational !!!!\n");
 
 		/* It may be possible that EEH recovery can resolve some of
@@ -740,15 +743,25 @@ _base_fault_reset_work(struct work_struct *work)
 		 * take some time to execute.
 		 */
 		ioc->remove_host = 1;
-		/*Remove the Dead Host */
-		p = kthread_run(mpt3sas_remove_dead_ioc_func, ioc,
-		    "%s_dead_ioc_%d", ioc->driver_name, ioc->id);
-		if (IS_ERR(p))
+		/* Remove the Dead Host */
+		pdev = pci_dev_get(ioc->pdev);
+		if (!pdev)
+			return;
+		if (!try_module_get(THIS_MODULE)) {
+			pci_dev_put(pdev);
+			return;
+		}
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
 
diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
index 04255286a2a69..43d0183abe68c 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
@@ -12559,6 +12559,7 @@ static void scsih_remove(struct pci_dev *pdev)
 		return;
 
 	ioc->remove_host = 1;
+	mpt3sas_base_stop_watchdog(ioc);
 
 	if (!pci_device_is_present(pdev)) {
 		mpt3sas_base_pause_mq_polling(ioc);
@@ -12659,6 +12660,7 @@ scsih_shutdown(struct pci_dev *pdev)
 		return;
 
 	ioc->remove_host = 1;
+	mpt3sas_base_stop_watchdog(ioc);
 
 	if (!pci_device_is_present(pdev)) {
 		mpt3sas_base_pause_mq_polling(ioc);
@@ -12684,7 +12686,6 @@ scsih_shutdown(struct pci_dev *pdev)
 	_scsih_ir_shutdown(ioc);
 	_scsih_nvme_shutdown(ioc);
 	mpt3sas_base_mask_interrupts(ioc);
-	mpt3sas_base_stop_watchdog(ioc);
 	ioc->shost_recovery = 1;
 	mpt3sas_base_make_ioc_ready(ioc, SOFT_RESET);
 	ioc->shost_recovery = 0;
-- 
2.39.5 (Apple Git-154)
