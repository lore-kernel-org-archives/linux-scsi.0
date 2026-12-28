Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465028;
	b=Ys4T4fdxMZ5VryooY1K8dTSUpqI/G5kCehPIpvdQlsXR+Si9WMnsnk1uSzfJuzj24prs
	 aF3Qq2xLyL7YuiME1/xo7v19FYgupGWno1iU3CAZGfEcdYcftxzph4U84x38zRLK0HiEV
	 +WGXSi2F5AbvunQ5ma9kg2UXM4KvEsEjLebcqpwrCPhD0t36UdXSruZIJiWHG8S8YLy2L
	 VTrYc/mf3Bn1H6YHNn8YK/ZGfp3x+ooBmIGHHFbdSM4JcsVwsP6zZvDsZpw/EgM0WhQgT
	 OKRiSIxTZiN5xdH/99jwoeWXAHbpHlGVXlzVFn7q0zmn3+toFjZljMadENBbN14ghKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465028;
	h=DMARC-Filter:DKIM-Signature:Cc:Date:Message-Id:Mime-Version:X-Mailer:
	 Content-Type:To:From:X-Original-From:X-Lms-Return-Path:Subject:
	 Content-Transfer-Encoding;
	bh=gXzVMU1fVROhVjqtpDSai+sMZhPCvdVH4NbG0MOPvE4=;
	b=v5+Ls3k+X9KoiHqy6/jwtDefN2zWXjUvpQ8O32sBsHahoiF6Wy1gqqbv6Zd+LLoR7mWI
	 g9hnm+iN8P7R5B9+9b6KT74mJPQMmoj159uzpjo+ZyyXE1wZ+Z4PWNXutoi3aHJ21+tiy
	 aKwoLTzSf4g7VthgVbzK63H8GUlLbJ0bd0DUy+nBPvAF5YUDXR1T5cBw7mwWbDu/2ESw3
	 rVoiWQLsqyu6BT0ykkkjJF+pkgvl7RZokYKvH90f9cInMRI/bzPbIUVtd0ezKOA/tUIDW
	 Q/vH4nmGT5LNrzu/+NxAQh8xiRv8wAuzTH/RyfJeIqKDrYHAY1YG2thMMvrQZCPbzEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=FLa2Zn95;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9420606A682
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 13:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9420606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=FLa2Zn95
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798465023; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=gXzVMU1fVROhVjqtpDSai+sMZhPCvdVH4NbG0MOPvE4=;
 b=FLa2Zn95YgtTQ7WeZ99u94Adt/bZEYB5lwfy13ZSWjeboyzq8jpwZynE8zQJUKvxkFvi0M
 bwLg46HKDX6ytoy/EOrtgj0RssaUBIDPkeIQ5ln4ctmupkrHHj03HQ6VXk+tVlJLkRW7Pa
 NQPTYwmx8Vq+R+ObtCjkw9GBI822FLnDbA1Vd1kkG9LlEa+eRNHP/BwYqLAhlUd0FnWqEI
 qFifxIB7hb7C7S4riPpiBdDDIMvBs+qP52n09QPHSPO9Tzg3XGgm6UwCQkPNQ7P/tafR/u
 u4oWi8GAtQI9iBHFEwbn9Z3zORBWd83kQgvXY8qNYIxHil8WwLrBrI5bbaZdxA==
Cc: "Laurence Oberman" <loberman@redhat.com>, 
	<MPT-FusionLinux.pdl@broadcom.com>, <linux-scsi@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Mon, 28 Dec 2026 21:36:58 +0800
Message-Id: <20261228133658.33904-1-zhujia.zj@bytedance.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
To: "Sathya Prakash" <sathya.prakash@broadcom.com>, 
	"Sreekanth Reddy" <sreekanth.reddy@broadcom.com>, 
	"Suganath Prabu Subramani" <suganath-prabu.subramani@broadcom.com>, 
	"Ranjan Kumar" <ranjan.kumar@broadcom.com>, 
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K . Petersen" <mkp@kernel.org>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
X-Lms-Return-Path: <lba+26b3265fd+4d2a40+vger.kernel.org+zhujia.zj@bytedance.com>
Subject: [PATCH] scsi: mpt3sas: Skip commands and resets on absent HBA teardown
Content-Transfer-Encoding: 7bit

When an HBA is hot-unplugged or its PCIe link goes down, scsih_remove()
detects !pci_device_is_present(pdev) and flushes running I/O, but keeps
issuing commands and resets to the dead card under pci_rescan_remove_lock:

  pci_stop_and_remove_bus_device()   /* holds pci_rescan_remove_lock */
    scsih_remove()
      !pci_device_is_present(pdev)   /* flushes running I/O */
      mpt3sas_config_set_ioc_pg1()   /* 15s in mpt3sas_wait_for_ioc() */
      _scsih_ir_shutdown()
      sas_remove_host()
        sd_shutdown()                /* 4 x 60s SYNCHRONIZE_CACHE */
      mpt3sas_base_detach()
        mpt3sas_base_make_ioc_ready()
          _base_diag_reset()         /* 0xffffffff & MPI2_DOORBELL_USED */

Because _scsih_allow_scmd_to_device() still permits SYNCHRONIZE_CACHE
and START_STOP when remove_host is set, each write-cached disk stalls
sd_shutdown() for ~4 minutes, blocking PCIe hotplug and sysfs rescan or
remove across the system. scsih_shutdown() hits the same firmware waits
and reset path when the device is already gone.

Record pci_device_absent when !pci_device_is_present(pdev) on remove or
shutdown to reject teardown SCSI commands and skip firmware requests,
IOC waits, and (while Doorbell still reads MPI2_IOC_STATE_MASK)
controller reset.

Fixes: 9029a72500b9 ("scsi: mpt3sas: Fix Sync cache command failure during driver unload")
Fixes: cc41f11a21a5 ("scsi: mpt3sas: Fix kernel panic observed on soft HBA unplug")
Cc: stable@vger.kernel.org
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
Tested in QEMU with a virtual SAS3916 (Aero) and a write-cached SCSI
disk, returning 0xffffffff from config space and MMIO on unplug:
scsih_remove() drops from 260s (15s IOC wait + 4 x 60s SYNCHRONIZE_CACHE
timeouts + diag reset) to 70ms, while normal removal still flushes the
cache and resets the IOC.

 drivers/scsi/mpt3sas/mpt3sas_base.c  |  6 ++++++
 drivers/scsi/mpt3sas/mpt3sas_base.h  |  2 ++
 drivers/scsi/mpt3sas/mpt3sas_scsih.c | 28 ++++++++++++++++++----------
 3 files changed, 26 insertions(+), 10 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
index 7d63511450b46..eab5cb4c83779 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -7018,6 +7018,9 @@ mpt3sas_wait_for_ioc(struct MPT3SAS_ADAPTER *ioc, int timeout)
 	u32 ioc_state;
 
 	do {
+		if (ioc->pci_device_absent)
+			return -EFAULT;
+
 		ioc_state = mpt3sas_base_get_iocstate(ioc, 1);
 		if (ioc_state == MPI2_IOC_STATE_OPERATIONAL)
 			break;
@@ -8134,6 +8137,9 @@ mpt3sas_base_make_ioc_ready(struct MPT3SAS_ADAPTER *ioc, enum reset_type type)
 		return 0;
 
 	ioc_state = mpt3sas_base_get_iocstate(ioc, 0);
+	if (ioc->pci_device_absent &&
+	    (ioc_state & MPI2_IOC_STATE_MASK) == MPI2_IOC_STATE_MASK)
+		return -EFAULT;
 	dhsprintk(ioc,
 		  ioc_info(ioc, "%s: ioc_state(0x%08x)\n",
 			   __func__, ioc_state));
diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.h b/drivers/scsi/mpt3sas/mpt3sas_base.h
index 47255bf9cdda1..79a6035522245 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.h
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.h
@@ -1178,6 +1178,7 @@ typedef void (*MPT3SAS_FLUSH_RUNNING_CMDS)(struct MPT3SAS_ADAPTER *ioc);
  * @ignore_loginfos: ignore loginfos during task management
  * @remove_host: flag for when driver unloads, to avoid sending dev resets
  * @pci_error_recovery: flag to prevent ioc access until slot reset completes
+ * @pci_device_absent: flag set when PCI device is absent during remove/shutdown
  * @wait_for_discovery_to_complete: flag set at driver load time when
  *                                               waiting on reporting devices
  * @is_driver_loading: flag set at driver load time
@@ -1373,6 +1374,7 @@ struct MPT3SAS_ADAPTER {
 	u8		ignore_loginfos;
 	u8		remove_host;
 	u8		pci_error_recovery;
+	u8		pci_device_absent;
 	u8		wait_for_discovery_to_complete;
 	u8		is_driver_loading;
 	u8		port_enable_failed;
diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
index 04255286a2a69..2e47f50c8dd88 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
@@ -4641,6 +4641,8 @@ inline bool _scsih_allow_scmd_to_device(struct MPT3SAS_ADAPTER *ioc,
 	}
 
 	if (ioc->remove_host) {
+		if (ioc->pci_device_absent)
+			return false;
 
 		switch (scmd->cmnd[0]) {
 		case SYNCHRONIZE_CACHE:
@@ -12561,6 +12563,7 @@ static void scsih_remove(struct pci_dev *pdev)
 	ioc->remove_host = 1;
 
 	if (!pci_device_is_present(pdev)) {
+		ioc->pci_device_absent = 1;
 		mpt3sas_base_pause_mq_polling(ioc);
 		_scsih_flush_running_cmds(ioc);
 	}
@@ -12577,11 +12580,13 @@ static void scsih_remove(struct pci_dev *pdev)
 	 * Copy back the unmodified ioc page1. so that on next driver load,
 	 * current modified changes on ioc page1 won't take effect.
 	 */
-	if (ioc->is_aero_ioc)
-		mpt3sas_config_set_ioc_pg1(ioc, &mpi_reply,
-				&ioc->ioc_pg1_copy);
-	/* release all the volumes */
-	_scsih_ir_shutdown(ioc);
+	if (!ioc->pci_device_absent) {
+		if (ioc->is_aero_ioc)
+			mpt3sas_config_set_ioc_pg1(ioc, &mpi_reply,
+						   &ioc->ioc_pg1_copy);
+		/* release all the volumes */
+		_scsih_ir_shutdown(ioc);
+	}
 	mpt3sas_destroy_debugfs(ioc);
 	mpt3sas_hwmon_unregister(ioc);
 	sas_remove_host(shost);
@@ -12661,6 +12666,7 @@ scsih_shutdown(struct pci_dev *pdev)
 	ioc->remove_host = 1;
 
 	if (!pci_device_is_present(pdev)) {
+		ioc->pci_device_absent = 1;
 		mpt3sas_base_pause_mq_polling(ioc);
 		_scsih_flush_running_cmds(ioc);
 	}
@@ -12677,12 +12683,14 @@ scsih_shutdown(struct pci_dev *pdev)
 	 * Copy back the unmodified ioc page1 so that on next driver load,
 	 * current modified changes on ioc page1 won't take effect.
 	 */
-	if (ioc->is_aero_ioc)
-		mpt3sas_config_set_ioc_pg1(ioc, &mpi_reply,
-				&ioc->ioc_pg1_copy);
+	if (!ioc->pci_device_absent) {
+		if (ioc->is_aero_ioc)
+			mpt3sas_config_set_ioc_pg1(ioc, &mpi_reply,
+						   &ioc->ioc_pg1_copy);
 
-	_scsih_ir_shutdown(ioc);
-	_scsih_nvme_shutdown(ioc);
+		_scsih_ir_shutdown(ioc);
+		_scsih_nvme_shutdown(ioc);
+	}
 	mpt3sas_base_mask_interrupts(ioc);
 	mpt3sas_base_stop_watchdog(ioc);
 	ioc->shost_recovery = 1;
-- 
2.39.5 (Apple Git-154)
