Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044915;
	b=tij7untCFTVxO355l604JZ41nlY+eN5MRjcAUF5/juCC+1JZCc8CCGqq8CDwMGea2lPs
	 tWiun3bBpn/w+iWTt8zmq5N7FgomsiJkE7dZW8jHjUPRW6ZTVTd90XY/BMmAg4tNhyiff
	 64i5MswEmosDiCBPecrZ1WaWyKZP/HQxMtQmYjAIBcbBnp1uq2is9xTcl0tOf3WT89KtO
	 i2gHrgxIT5fUBeXs1GRchzgZIBwEEQkBV9o3N1+mQuJbZnydwtFZVyGZJ4nmlWgfGJQGa
	 2UrWjSiZo5cwpDtj8Fh1xnxY9uP+tx2BaoK7jPnzDSdzKoX8iWS7TdWHYAIXRdFpyFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044915;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VRrvO5k73MKz1a5nwMKn6geCMB4StoxbxK2KJ5IQCJo=;
	b=LSHrzJeAPz9O9NXR7/si+J/DRj9afCzRRUIxnCbXrvl2F0VT3ZjYs4LnAbKZGmgzCV13
	 hd8P9urOqJbHXAz10YzepSKOGKD+NjlAJ51+pVBnaqUZP9B/JPEt/0ec4uUNvlbHbm59Y
	 FR/t0/9hWXnj6RaBhswyMDPzIO2zMNmmfPJPT5TDtle2uxVzA8YwFU96KqswZUx0q4Crf
	 LuDdHLl9TqgDEfkDRa84Jy85vd8T46Ka0UcaPv6kAQgadUoSZG/H/7319U1N+WY4B6Fwz
	 h/OpPVZ4vH5JF/F5OiKZDp3oTWpprNHXxRg3I1BiWVUpKVjw/JSDFlpvobS3NUwyg2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvCJMNKU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F04160A5BEB;
	Mon, 30 Nov 2026 13:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvCJMNKU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 124BB1F00A28;
	Mon, 30 Nov 2026 13:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044915;
	bh=VRrvO5k73MKz1a5nwMKn6geCMB4StoxbxK2KJ5IQCJo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CvCJMNKUHQgzVQDg6tR/jnWDNaNmRvuMCu1Hbub8947uqGHO7W6n1pT74ziVnyX+U
	 /jnSj29IMYXBFJj4KVuDMdDsQbJH7IZgyLvbvrw9UDK7Cpdyo87vUs3MDCoWqYlK0O
	 njR4KXqQ225+PamOsQCIlpUIk61NY8glynKFbZYFeCBUq/50QgMWwsCxruknO4Lw6N
	 Fy3dNu+87mRI24+Ftr9wh8Pnzd2V7Lk1DUH9VzvfdahiouIClCqYzV9LIu32ylg6f0
	 7Q/I+gd/Q8TdtwZnh1RJUTvbxiyxxMGACLzMUpQ/f/g1hrTkwMfoeCPKezyz5JjBHy
	 2+hfcprKuUYQQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 30 Nov 2026 08:21:13 -0500
Subject: [PATCH v5 11/12] scsi: mpt3sas: Don't use freed hostdata while
 polling devices
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-sas-abba-v5-11-487c39d1114f@kernel.org>
References: <20261130-sas-abba-v5-0-487c39d1114f@kernel.org>
In-Reply-To: <20261130-sas-abba-v5-0-487c39d1114f@kernel.org>
To: Sathya Prakash <sathya.prakash@broadcom.com>, 
 Sreekanth Reddy <sreekanth.reddy@broadcom.com>, 
 Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>, 
 Ranjan Kumar <ranjan.kumar@broadcom.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Nagalakshmi Nandigama <Nagalakshmi.Nandigama@lsi.com>, 
 James Bottomley <JBottomley@Parallels.com>
Cc: Keith Busch <kbusch@kernel.org>, 
 Sreekanth Reddy <Sreekanth.Reddy@lsi.com>, MPT-FusionLinux.pdl@broadcom.com, 
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=16604; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=gIUjtsvkGfVi6tzvzwqZz9aPPPltosD4hy101RY0y4s=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrDXhdR64K8cEsgvKBW/ZTgciqk2QaOVlZMNYo8
 7FCgDJPxNGJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaw14XQAKCRAADmhBGVaC
 FdWgD/47BMxqebiRN/eZOFa1MhbNVFtoo969Jlf/97jwyejyrZZMk/wlbPb7BbIIaMQt2f3dB+2
 +BipNqORDgLMctAa5djTEXIUm9YOW5AHd/FYmFylrd3sSVLJllSuDJGD6WyfZhH5eGKBSGPgzM3
 KqiVwF1NqTKiOOTYQoBFLkcB66fQagoEFs9cgWB2mZn8uizfZLS6aQGsU4V7rPZLD5h1Cricu/l
 cVk/xUOu0mr3W9a5D4qg2zEmNtkqNi8wxZKfFX0/ALZfx0JD5Hqx3vwv6hlPEgyrFtc3ecjFKEH
 e/JQBeJZ+q8A8WDkyEhnVesgsSkENZQnBYnBZp1Cv0Ef7x4T5N4K1zYn95Mq7gf7TsiQnWigjkJ
 seFWnGdukzAjPZIyJiMnDP37XK76cWgV85nBkTpt0fcrmnH8ncBnKMOI9fZQyR1Y6gXuCqYOYNp
 rc55F4QqcpjI2EoCNIJch0K8CiVVxr2Dw7v9MYlkoTt0aiIJLG3P3NotGbjJwbjp+AbYJozVJGW
 eLHcTBPOyRM16mmeg1ozb713OZ60/5IrsOtyoR+3NF696nftS0JiMsZezpNDv6ePYEnYfUQPcfr
 FIrSoFx60KNI3Clk3+ugYRXg8q9s81CHXHJ61huMSp7Op5+MN8VQhu4X1UZzhdrt7PTOHHDwaw3
 jKiEQTKMdbMGNFA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

_scsih_ublock_io_all_device() and _scsih_ublock_io_device_wait() send
TURs to each blocked sdev until it is ready, for up to
command_retry_count rounds. They sleep between retries. They read
sdev->hostdata and its sas_target once. Then they use both during
polling and after it.

The sdev reference pins only the scsi_device. __scsi_remove_device()
can call ->sdev_destroy() during this time. For example, this occurs
when a scan fails to probe a new LUN, or when the device is deleted
through sysfs. ->sdev_destroy() frees the hostdata. If the sdev was the
last LUN, scsi_target_reap() then frees the hostdata of the target.
Thus the worker reads and writes freed memory.

Select the sdevs to poll or unblock under block_lock. Before each TUR,
read the handle and the target flags under block_lock. If the hostdata
is gone, stop polling. Do the final unblock under the lock, and only if
the hostdata is unchanged. Copy the target fields that the offline
logging needs. Take block_lock in the other worker-side walkers that
block or unblock sdevs too.

Fixes: aee682fad6cd ("scsi: mpt3sas: Improve device discovery and readiness handling for slow devices")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 drivers/scsi/mpt3sas/mpt3sas_base.h  |   3 +-
 drivers/scsi/mpt3sas/mpt3sas_scsih.c | 243 +++++++++++++++++++++++++++--------
 2 files changed, 191 insertions(+), 55 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.h b/drivers/scsi/mpt3sas/mpt3sas_base.h
index 419fdf164fc6..f5e1edf1a280 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.h
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.h
@@ -1249,7 +1249,8 @@ typedef void (*MPT3SAS_FLUSH_RUNNING_CMDS)(struct MPT3SAS_ADAPTER *ioc);
  * @pcie_device_list: pcie device object list
  * @pcie_device_init_list: pcie device object list (used only at init time)
  * @pcie_device_lock:
- * @block_lock: serializes sdev blocking against sdev hostdata teardown
+ * @block_lock: serializes sdev blocking and unblocking against sdev
+ *	hostdata teardown
  * @io_missing_delay: time for IO completed by fw when PDR enabled
  * @device_missing_delay: time for device missing by fw when PDR enabled
  * @sas_id : used for setting volume target IDs
diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
index de77bf0137f3..faba6e90243a 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
@@ -4084,6 +4084,99 @@ _scsih_internal_device_unblock(struct scsi_device *sdev,
 	}
 }
 
+/*
+ * Target fields the firmware event worker uses while it polls a device
+ * without holding block_lock.
+ */
+struct _scsih_target_ids {
+	u64 sas_address;
+	struct hba_port *port;
+	u16 handle;
+	u8 raid_component;
+};
+
+/*
+ * Copy the target fields of @sdev into @ids, if @sas_device_priv_data is
+ * still its hostdata.  The caller holds block_lock.
+ */
+static bool
+__scsih_get_target_ids(struct scsi_device *sdev,
+		       struct MPT3SAS_DEVICE *sas_device_priv_data,
+		       struct _scsih_target_ids *ids)
+{
+	struct MPT3SAS_TARGET *sas_target;
+
+	if (sdev->hostdata != sas_device_priv_data)
+		return false;
+	sas_target = sas_device_priv_data->sas_target;
+	ids->sas_address = sas_target->sas_address;
+	ids->port = sas_target->port;
+	ids->handle = sas_target->handle;
+	ids->raid_component =
+	    !!(sas_target->flags & MPT_TARGET_FLAGS_RAID_COMPONENT);
+	return true;
+}
+
+/**
+ * _scsih_get_target_ids - read the target fields of a polled device
+ * @ioc: per adapter object
+ * @sdev: scsi device struct
+ * @sas_device_priv_data: hostdata of @sdev when polling began
+ * @ids: filled in with the target fields
+ *
+ * A host reset can change the handle while the device is polled, so
+ * the handle is read again before each command.
+ *
+ * Return: false if @sdev lost its hostdata, true otherwise.
+ */
+static bool
+_scsih_get_target_ids(struct MPT3SAS_ADAPTER *ioc, struct scsi_device *sdev,
+		      struct MPT3SAS_DEVICE *sas_device_priv_data,
+		      struct _scsih_target_ids *ids)
+{
+	unsigned long flags;
+	bool live;
+
+	spin_lock_irqsave(&ioc->block_lock, flags);
+	live = __scsih_get_target_ids(sdev, sas_device_priv_data, ids);
+	spin_unlock_irqrestore(&ioc->block_lock, flags);
+	return live;
+}
+
+/**
+ * _scsih_end_poll - unblock a device after polling it
+ * @ioc: per adapter object
+ * @sdev: scsi device struct
+ * @sas_device_priv_data: hostdata of @sdev when polling began
+ * @ready: the device passed the readiness check
+ * @ids: filled in with the target fields, if true is returned
+ *
+ * Unblock @sdev, and mark it deleted if it is not @ready.  Nothing is
+ * done if @sdev lost its hostdata while it was polled.
+ *
+ * Return: true if the caller should act on @ready, false otherwise.
+ */
+static bool
+_scsih_end_poll(struct MPT3SAS_ADAPTER *ioc, struct scsi_device *sdev,
+		struct MPT3SAS_DEVICE *sas_device_priv_data,
+		bool ready, struct _scsih_target_ids *ids)
+{
+	unsigned long flags;
+	bool ret = false;
+
+	spin_lock_irqsave(&ioc->block_lock, flags);
+	if (!__scsih_get_target_ids(sdev, sas_device_priv_data, ids))
+		goto out;
+	if (!ready)
+		sas_device_priv_data->deleted = 1;
+	if (sas_device_priv_data->block)
+		_scsih_internal_device_unblock(sdev, sas_device_priv_data);
+	ret = true;
+out:
+	spin_unlock_irqrestore(&ioc->block_lock, flags);
+	return ret;
+}
+
 /**
  * _scsih_unresponding_scan_cancelled - should polling devices stop
  * @ioc: per adapter object
@@ -4115,41 +4208,56 @@ _scsih_ublock_io_all_device(struct MPT3SAS_ADAPTER *ioc, u8 no_turs)
 	enum device_responsive_state rc;
 	struct _sas_device *sas_device = NULL;
 	struct _pcie_device *pcie_device = NULL;
+	struct _scsih_target_ids ids;
 	int count;
 	u8 tr_method = 0;
 	u8 tr_timeout = 30;
-
+	unsigned long flags;
+	bool poll;
 
 	shost_for_each_device(sdev, ioc->shost) {
+		/* sdev_destroy() frees the hostdata under block_lock */
+		poll = false;
+		spin_lock_irqsave(&ioc->block_lock, flags);
 		sas_device_priv_data = sdev->hostdata;
-		if (!sas_device_priv_data)
-			continue;
-
+		if (!sas_device_priv_data || !sas_device_priv_data->block)
+			goto next;
 		sas_target = sas_device_priv_data->sas_target;
 		if (!sas_target || sas_target->deleted)
-			continue;
-
-		if (!sas_device_priv_data->block)
-			continue;
-
-		if ((no_turs) || (!issue_scsi_cmd_to_bringup_drive)) {
-			sdev_printk(KERN_WARNING, sdev, "device_unblocked handle(0x%04x)\n",
-				sas_device_priv_data->sas_target->handle);
-			_scsih_internal_device_unblock(sdev, sas_device_priv_data);
-			continue;
+			goto next;
+		if (no_turs || !issue_scsi_cmd_to_bringup_drive) {
+			sdev_printk(KERN_WARNING, sdev,
+			    "device_unblocked handle(0x%04x)\n",
+			    sas_target->handle);
+			_scsih_internal_device_unblock(sdev,
+			    sas_device_priv_data);
+			goto next;
 		}
+		poll = true;
+next:
+		spin_unlock_irqrestore(&ioc->block_lock, flags);
+		if (!poll)
+			continue;
 
+		/*
+		 * Polling can take minutes, and sdev_destroy() and
+		 * scsi_target_reap() can free the hostdata meanwhile.
+		 */
+		rc = DEVICE_ERROR;
 		count = 0;
 		do {
-			pcie_device = mpt3sas_get_pdev_by_handle(ioc, sas_target->handle);
+			if (!_scsih_get_target_ids(ioc, sdev,
+			    sas_device_priv_data, &ids))
+				break;
+			pcie_device = mpt3sas_get_pdev_by_handle(ioc, ids.handle);
 			if (pcie_device && (!ioc->tm_custom_handling) &&
 				(!(mpt3sas_scsih_is_pcie_scsi_device(pcie_device->device_info)))) {
 				tr_timeout = pcie_device->reset_timeout;
 				tr_method = MPI26_SCSITASKMGMT_MSGFLAGS_PROTOCOL_LVL_RST_PCIE;
 			}
 			rc = _scsih_wait_for_device_to_become_ready(ioc,
-			    sas_target->handle, 0, (sas_target->flags &
-			    MPT_TARGET_FLAGS_RAID_COMPONENT), sdev->lun, tr_timeout, tr_method);
+			    ids.handle, 0, ids.raid_component, sdev->lun,
+			    tr_timeout, tr_method);
 			if (rc == DEVICE_RETRY || rc == DEVICE_START_UNIT ||
 			    rc == DEVICE_STOP_UNIT || rc == DEVICE_RETRY_UA)
 				ssleep(1);
@@ -4166,26 +4274,23 @@ _scsih_ublock_io_all_device(struct MPT3SAS_ADAPTER *ioc, u8 no_turs)
 			scsi_device_put(sdev);
 			return;
 		}
-		sas_device_priv_data->block = 0;
-		if (rc != DEVICE_READY)
-			sas_device_priv_data->deleted = 1;
-
-		_scsih_internal_device_unblock(sdev, sas_device_priv_data);
+		if (!_scsih_end_poll(ioc, sdev, sas_device_priv_data,
+		    rc == DEVICE_READY, &ids))
+			continue;
 
 		if (rc != DEVICE_READY) {
 			sdev_printk(KERN_WARNING, sdev, "%s: device_offlined,\n"
 			    "handle(0x%04x)\n",
-			    __func__, sas_device_priv_data->sas_target->handle);
+			    __func__, ids.handle);
 			scsi_device_set_state(sdev, SDEV_OFFLINE);
 			sas_device = mpt3sas_get_sdev_by_addr(ioc,
-					sas_device_priv_data->sas_target->sas_address,
-					sas_device_priv_data->sas_target->port);
+					ids.sas_address, ids.port);
 			if (sas_device) {
 				_scsih_display_enclosure_chassis_info(NULL, sas_device, sdev, NULL);
 				sas_device_put(sas_device);
 			} else {
 				pcie_device = mpt3sas_get_pdev_by_wwid(ioc,
-						    sas_device_priv_data->sas_target->sas_address);
+						    ids.sas_address);
 				if (pcie_device) {
 					if (pcie_device->enclosure_handle != 0)
 						sdev_printk(KERN_INFO, sdev, "enclosure logical id\n"
@@ -4203,7 +4308,7 @@ _scsih_ublock_io_all_device(struct MPT3SAS_ADAPTER *ioc, u8 no_turs)
 		} else
 			sdev_printk(KERN_WARNING, sdev, "device_unblocked,\n"
 			    "handle(0x%04x)\n",
-			    sas_device_priv_data->sas_target->handle);
+			    ids.handle);
 	}
 }
 
@@ -4226,47 +4331,66 @@ _scsih_ublock_io_device_wait(struct MPT3SAS_ADAPTER *ioc, u64 sas_address,
 	int host_reset_completion_count;
 	struct _sas_device *sas_device;
 	struct _pcie_device *pcie_device;
+	struct _scsih_target_ids ids;
 	u8 tr_timeout = 30;
 	u8 tr_method = 0;
 	int count;
+	unsigned long flags;
+	bool poll;
 
 	/* moving devices from SDEV_OFFLINE to SDEV_BLOCK */
 	shost_for_each_device(sdev, ioc->shost) {
+		spin_lock_irqsave(&ioc->block_lock, flags);
 		sas_device_priv_data = sdev->hostdata;
 		if (!sas_device_priv_data)
-			continue;
+			goto next;
 		sas_target = sas_device_priv_data->sas_target;
 		if (!sas_target)
-			continue;
+			goto next;
 		if (sas_target->sas_address != sas_address ||
 		    sas_target->port != port)
-			continue;
+			goto next;
 		if (sdev->sdev_state == SDEV_OFFLINE) {
 			sas_device_priv_data->block = 1;
 			sas_device_priv_data->deleted = 0;
 			scsi_device_set_state(sdev, SDEV_RUNNING);
 			scsi_internal_device_block_nowait(sdev);
 		}
+next:
+		spin_unlock_irqrestore(&ioc->block_lock, flags);
 	}
 
 	/* moving devices from SDEV_BLOCK to SDEV_RUNNING state */
 	shost_for_each_device(sdev, ioc->shost) {
+		poll = false;
+		spin_lock_irqsave(&ioc->block_lock, flags);
 		sas_device_priv_data = sdev->hostdata;
-		if (!sas_device_priv_data)
-			continue;
+		if (!sas_device_priv_data || !sas_device_priv_data->block)
+			goto unlock;
 		sas_target = sas_device_priv_data->sas_target;
 		if (!sas_target)
-			continue;
+			goto unlock;
 		if (sas_target->sas_address != sas_address ||
 		    sas_target->port != port)
-			continue;
-		if (!sas_device_priv_data->block)
+			goto unlock;
+		poll = true;
+unlock:
+		spin_unlock_irqrestore(&ioc->block_lock, flags);
+		if (!poll)
 			continue;
 
+		/*
+		 * Polling can take minutes, and sdev_destroy() and
+		 * scsi_target_reap() can free the hostdata meanwhile.
+		 */
+		rc = DEVICE_ERROR;
 		count = 0;
 		do {
 			host_reset_completion_count = 0;
-			pcie_device = mpt3sas_get_pdev_by_handle(ioc, sas_target->handle);
+			if (!_scsih_get_target_ids(ioc, sdev,
+			    sas_device_priv_data, &ids))
+				break;
+			pcie_device = mpt3sas_get_pdev_by_handle(ioc, ids.handle);
 			if (pcie_device && (!ioc->tm_custom_handling) &&
 				(!(mpt3sas_scsih_is_pcie_scsi_device(pcie_device->device_info)))) {
 				tr_timeout = pcie_device->reset_timeout;
@@ -4275,8 +4399,8 @@ _scsih_ublock_io_device_wait(struct MPT3SAS_ADAPTER *ioc, u64 sas_address,
 			if (pcie_device)
 				pcie_device_put(pcie_device);
 			rc = _scsih_wait_for_device_to_become_ready(ioc,
-			      sas_target->handle, 0, (sas_target->flags &
-			      MPT_TARGET_FLAGS_RAID_COMPONENT), sdev->lun, tr_timeout, tr_method);
+			      ids.handle, 0, ids.raid_component, sdev->lun,
+			      tr_timeout, tr_method);
 			if (rc == DEVICE_RETRY || rc == DEVICE_START_UNIT ||
 			    rc == DEVICE_STOP_UNIT || rc == DEVICE_RETRY_UA) {
 				do {
@@ -4285,10 +4409,13 @@ _scsih_ublock_io_device_wait(struct MPT3SAS_ADAPTER *ioc, u64 sas_address,
 				} while (rc == DEVICE_RETRY &&
 							ioc->shost_recovery);
 				if (host_reset_completion_count > 1) {
+					/* the reset may have changed the handle */
+					if (!_scsih_get_target_ids(ioc, sdev,
+					    sas_device_priv_data, &ids))
+						break;
 					rc = _scsih_wait_for_device_to_become_ready(ioc,
-						sas_target->handle, 0, (sas_target->flags &
-						MPT_TARGET_FLAGS_RAID_COMPONENT), sdev->lun,
-						tr_timeout, tr_method);
+						ids.handle, 0, ids.raid_component,
+						sdev->lun, tr_timeout, tr_method);
 					if (rc == DEVICE_RETRY || rc == DEVICE_START_UNIT ||
 					    rc == DEVICE_STOP_UNIT || rc == DEVICE_RETRY_UA)
 						msleep(500);
@@ -4299,23 +4426,23 @@ _scsih_ublock_io_device_wait(struct MPT3SAS_ADAPTER *ioc, u64 sas_address,
 		    rc == DEVICE_STOP_UNIT || rc == DEVICE_RETRY_UA)
 			&& count++ <= command_retry_count);
 
-		if (rc != DEVICE_READY)
-			sas_device_priv_data->deleted = 1;
-		_scsih_internal_device_unblock(sdev, sas_device_priv_data);
+		if (!_scsih_end_poll(ioc, sdev, sas_device_priv_data,
+		    rc == DEVICE_READY, &ids))
+			continue;
 
 		if (rc != DEVICE_READY) {
 			sdev_printk(KERN_WARNING, sdev,
 			    "%s: device_offlined, handle(0x%04x)\n",
-			    __func__, sas_device_priv_data->sas_target->handle);
+			    __func__, ids.handle);
 
 			sas_device = mpt3sas_get_sdev_by_handle(ioc,
-				sas_device_priv_data->sas_target->handle);
+				ids.handle);
 			if (sas_device) {
 				_scsih_display_enclosure_chassis_info(NULL, sas_device, sdev, NULL);
 				sas_device_put(sas_device);
 			} else {
 				pcie_device = mpt3sas_get_pdev_by_handle(ioc,
-							sas_device_priv_data->sas_target->handle);
+							ids.handle);
 				if (pcie_device) {
 					if (pcie_device->enclosure_handle != 0)
 						sdev_printk(KERN_INFO, sdev,
@@ -4336,7 +4463,7 @@ _scsih_ublock_io_device_wait(struct MPT3SAS_ADAPTER *ioc, u64 sas_address,
 		} else {
 			sdev_printk(KERN_WARNING, sdev,
 				"device_unblocked, handle(0x%04x)\n",
-				sas_device_priv_data->sas_target->handle);
+				ids.handle);
 		}
 	}
 }
@@ -4355,19 +4482,23 @@ _scsih_ublock_io_device(struct MPT3SAS_ADAPTER *ioc,
 {
 	struct MPT3SAS_DEVICE *sas_device_priv_data;
 	struct scsi_device *sdev;
+	unsigned long flags;
 
 	shost_for_each_device(sdev, ioc->shost) {
+		spin_lock_irqsave(&ioc->block_lock, flags);
 		sas_device_priv_data = sdev->hostdata;
 		if (!sas_device_priv_data || !sas_device_priv_data->sas_target)
-			continue;
+			goto next;
 		if (sas_device_priv_data->sas_target->sas_address
 		    != sas_address)
-			continue;
+			goto next;
 		if (sas_device_priv_data->sas_target->port != port)
-			continue;
+			goto next;
 		if (sas_device_priv_data->block)
 			_scsih_internal_device_unblock(sdev,
 				sas_device_priv_data);
+next:
+		spin_unlock_irqrestore(&ioc->block_lock, flags);
 	}
 }
 
@@ -4382,20 +4513,24 @@ _scsih_block_io_all_device(struct MPT3SAS_ADAPTER *ioc)
 {
 	struct MPT3SAS_DEVICE *sas_device_priv_data;
 	struct scsi_device *sdev;
+	unsigned long flags;
 
 	shost_for_each_device(sdev, ioc->shost) {
+		spin_lock_irqsave(&ioc->block_lock, flags);
 		sas_device_priv_data = sdev->hostdata;
 		if (!sas_device_priv_data)
-			continue;
+			goto next;
 		if (sas_device_priv_data->block)
-			continue;
+			goto next;
 		if (sas_device_priv_data->ignore_delay_remove) {
 			sdev_printk(KERN_INFO, sdev,
 			"%s skip device_block for SES handle(0x%04x)\n",
 			__func__, sas_device_priv_data->sas_target->handle);
-			continue;
+			goto next;
 		}
 		_scsih_internal_device_block(sdev, sas_device_priv_data);
+next:
+		spin_unlock_irqrestore(&ioc->block_lock, flags);
 	}
 }
 

-- 
2.56.1

