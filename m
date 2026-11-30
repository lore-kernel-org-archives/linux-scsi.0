Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044913;
	b=FVFtXnIs9pCFk5OqV/ZMz5h98qCj96dMlvEkcajFlcT7TOQInHHeWP3TVQ21b0uFunnN
	 rdDQfkB3xrFvsxpiS5wcgbl+oafblXbXrEsk/RuvLYvUvhgA9j6aZBoP1AO3rGdcRIErk
	 WknEdz+Qq4nzgpn9U0GKoDGWBbi/bvXv7jlw+/16bBpnWJbbaG8Uwd5t5b2GqDu953gCB
	 ONr0kEJ1eYo6juqR0amctkq7uXpkD1U221KVE7YMG7ZXM38V3Bz+8cTN530pkahBs0eeW
	 Hd78qWRJLitL7OQbnbZYITZMm2O68el2YEWy5jmRxOLBaPqwu0UBGq+NeyNO6JKlK+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044913;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uFml7h4SxcBy433JQBRqgnzoiIy9yRXbSxjOlAwT4z4=;
	b=QEZJ+ULtze7uNc+8GWE7/3uKQaBnSsu+VkDmSWtVa4siNivao7uJjcMm3t0/wOqtK6s3
	 oad5y0F1WVQdP0mda0tbzuqPygR7Ns8UdmzmZ1H7BSthxGbDkfR9Kp23+Yj6BdkNZLg4H
	 Usx92X4PnqR3tSgb2v91cSgi9gEDaCB8GCbvb70s8LD8itwBXC7FZ7nPAEbUiVs8tRXIK
	 2+x5XPAEiSA9W81g0dD6RuhjmkF848oUY7JIcxwVCoYinS3leb+KM5/4pLxB62RZKTbOr
	 J7iN1ykqRooLJULmJBEjVqylgcFCId5Z44Hu95rgsp+2bPxJUbiZ2GTDOiVecSm20iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qa84gSUq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB8660A5BC6;
	Mon, 30 Nov 2026 13:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qa84gSUq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 350E71F01804;
	Mon, 30 Nov 2026 13:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044913;
	bh=uFml7h4SxcBy433JQBRqgnzoiIy9yRXbSxjOlAwT4z4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Qa84gSUqDa/6bgQ4E5lAJlzjzYgPj//7pUBdt7RYSSPGHNxcdOJ7A9NtjPxlxZvjx
	 uLkcphpAvAuu6Nsvehm/bBjWiSY0o6eDxPvBKXYQDNi25JO577YOCtB7It3qHWeHWo
	 Ax37VuA18XRwVs/gbmZovLo8tF54aKZTfymHTbENncHCchcPlIhSDC5Vno1878C3BV
	 wfXr4/+fgH1ZrSjfJG7itMBhvylBc1aDAdYoPLoCJ2FbytwQWseoRUTIxj/ADrLgpF
	 9gvUaQ7OEFu5V6b0zE6IirSZmFlDKX9LZE5Z+cXECT8JEVbo87HMcvc6rckF7WfsrY
	 kncVLrs/ktdzg==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 30 Nov 2026 08:21:12 -0500
Subject: [PATCH v5 10/12] scsi: mpt3sas: Serialize interrupt-time sdev
 block with hostdata teardown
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
Message-Id: <20261130-sas-abba-v5-10-487c39d1114f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5427; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=eMzEtQH2M5nJP1Q8QUICxe7fT+8mSOQos42HK9g5knY=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrDXhd44+CToCWxpaW0GEB19U0IpxGRs3NZTftR
 6W6D8n4PQSJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaw14XQAKCRAADmhBGVaC
 FankD/9N5o0WQsZEGyjE9oSwbeAvsecACgWx4uZ6J45cIGX3wqBDFHC+UqNxria4V/efRuT7LMW
 evBMQfCp2L7iR+zSJhwRWxutSjS6zmh5GqTNI3gQfsBSXZH8VzvIF9zv75+aAi1/GG8DtDi4COJ
 mWhd6otmon3wq/wUE/Y4/7X40y8x8OQ3Vd5dBWdUkWAeTwkOyj56TFCDkYbr4totUkYilIB+rQl
 O8hpuP5Ts1RWopcOsHp7LOdvD38fOR12oRu55sx+/2eD+J4Xm1Zk0l3wrqa7PJD3Yl6llKS8ZmQ
 zV+ZcSJBRQT2Tp/X01vbO1kRBY60g5yzyTnyW/YhkOD3JWhQsW318uKyYjfl9brg24MECrBMBfB
 LcsXgeg7mDe5jYyL7cmZjkE34sQ0bqVJPlhu7lE1lld7+GFXCb6qRmzuoQv3UuY4eVRSD1i1X3/
 ANa8fWfO/IM+gAo//JtK4rM8vqO/h4YJGyd6yrW99fRWYInu/E0I3mqwm0CP40F0kqo+w5sZIQk
 pOk49u5N5kngO9QOakdwBXbErZW8Abkv7ngZYWbehuGK6zVPEPSv95rxZiCQXqH5Tury+GxVWdI
 WocfT8rK/T+ymSjbXm+fOEHQV1vqR6OTxeLTxDfCAlE5P6KAHnpxgr4oXJTAxXsW8H77XbRmY6q
 8X+nG8MtYuGeLPA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

On DELAY_NOT_RESPONDING, the event callback runs
_scsih_block_io_device() at interrupt time. This function walks the
sdevs with shost_for_each_device(). It uses sdev->hostdata and its
sas_target, and holds no lock.

The sdev reference pins only the scsi_device. __scsi_remove_device()
can still call ->sdev_destroy() at the same time, for example when a
scan fails to probe a new LUN. scsih_sdev_destroy() frees hostdata,
which causes a use-after-free. scsi_target_reap() frees the hostdata of
the target, after sdev_destroy.

Add ioc->block_lock. Take it:

 - in _scsih_block_io_device(), for each sdev
 - around the code that sets and clears sdev->hostdata in
   scsih_sdev_init() and scsih_sdev_destroy()

The sdev is on shost->__devices before sdev_init. Because the driver
publishes hostdata under the lock, the lock also orders the sas_target
store. While the lock is held and hostdata is non-NULL, hostdata and
its target are live.

Fixes: f92363d12359 ("[SCSI] mpt3sas: add new driver supporting 12GB SAS")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 drivers/scsi/mpt3sas/mpt3sas_base.h  |  2 ++
 drivers/scsi/mpt3sas/mpt3sas_scsih.c | 30 ++++++++++++++++++++++--------
 2 files changed, 24 insertions(+), 8 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.h b/drivers/scsi/mpt3sas/mpt3sas_base.h
index 47255bf9cdda..419fdf164fc6 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.h
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.h
@@ -1249,6 +1249,7 @@ typedef void (*MPT3SAS_FLUSH_RUNNING_CMDS)(struct MPT3SAS_ADAPTER *ioc);
  * @pcie_device_list: pcie device object list
  * @pcie_device_init_list: pcie device object list (used only at init time)
  * @pcie_device_lock:
+ * @block_lock: serializes sdev blocking against sdev hostdata teardown
  * @io_missing_delay: time for IO completed by fw when PDR enabled
  * @device_missing_delay: time for device missing by fw when PDR enabled
  * @sas_id : used for setting volume target IDs
@@ -1482,6 +1483,7 @@ struct MPT3SAS_ADAPTER {
 	struct list_head pcie_device_list;
 	struct list_head pcie_device_init_list;
 	spinlock_t      pcie_device_lock;
+	spinlock_t	block_lock;
 
 	struct list_head raid_device_list;
 	spinlock_t	raid_device_lock;
diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
index e2973fbb8814..de77bf0137f3 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
@@ -2132,12 +2132,17 @@ scsih_sdev_init(struct scsi_device *sdev)
 	sas_target_priv_data = starget->hostdata;
 	sas_target_priv_data->num_luns++;
 	sas_device_priv_data->sas_target = sas_target_priv_data;
+
+	shost = dev_to_shost(&starget->dev);
+	ioc = shost_priv(shost);
+
+	/* _scsih_block_io_device() may already see this sdev */
+	spin_lock_irqsave(&ioc->block_lock, flags);
 	sdev->hostdata = sas_device_priv_data;
+	spin_unlock_irqrestore(&ioc->block_lock, flags);
 	if ((sas_target_priv_data->flags & MPT_TARGET_FLAGS_RAID_COMPONENT))
 		sdev->no_uld_attach = 1;
 
-	shost = dev_to_shost(&starget->dev);
-	ioc = shost_priv(shost);
 	if (starget->channel == RAID_CHANNEL) {
 		spin_lock_irqsave(&ioc->raid_device_lock, flags);
 		raid_device = _scsih_raid_device_find_by_id(ioc,
@@ -2189,6 +2194,7 @@ scsih_sdev_init(struct scsi_device *sdev)
 static void
 scsih_sdev_destroy(struct scsi_device *sdev)
 {
+	struct MPT3SAS_DEVICE *sas_device_priv_data;
 	struct MPT3SAS_TARGET *sas_target_priv_data;
 	struct scsi_target *starget;
 	struct Scsi_Host *shost;
@@ -2231,8 +2237,11 @@ scsih_sdev_destroy(struct scsi_device *sdev)
 		spin_unlock_irqrestore(&ioc->sas_device_lock, flags);
 	}
 
-	kfree(sdev->hostdata);
+	spin_lock_irqsave(&ioc->block_lock, flags);
+	sas_device_priv_data = sdev->hostdata;
 	sdev->hostdata = NULL;
+	spin_unlock_irqrestore(&ioc->block_lock, flags);
+	kfree(sas_device_priv_data);
 }
 
 /**
@@ -4403,26 +4412,30 @@ _scsih_block_io_device(struct MPT3SAS_ADAPTER *ioc, u16 handle)
 	struct MPT3SAS_DEVICE *sas_device_priv_data;
 	struct scsi_device *sdev;
 	struct _sas_device *sas_device;
+	unsigned long flags;
 
 	sas_device = mpt3sas_get_sdev_by_handle(ioc, handle);
 
 	shost_for_each_device(sdev, ioc->shost) {
+		spin_lock_irqsave(&ioc->block_lock, flags);
 		sas_device_priv_data = sdev->hostdata;
 		if (!sas_device_priv_data)
-			continue;
+			goto next;
 		if (sas_device_priv_data->sas_target->handle != handle)
-			continue;
+			goto next;
 		if (sas_device_priv_data->block)
-			continue;
+			goto next;
 		if (sas_device && sas_device->pend_sas_rphy_add)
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
 
 	if (sas_device)
@@ -13724,6 +13737,7 @@ _scsih_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	spin_lock_init(&ioc->raid_device_lock);
 	spin_lock_init(&ioc->pcie_device_lock);
 	spin_lock_init(&ioc->diag_trigger_lock);
+	spin_lock_init(&ioc->block_lock);
 
 	INIT_LIST_HEAD(&ioc->sas_device_list);
 	INIT_LIST_HEAD(&ioc->sas_device_init_list);

-- 
2.56.1

