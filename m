Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.126.93.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717348;
	b=bDRx8/bOO/qumYjZlG/uU5ej4ZNnFOv+AFQ8zxKIdPiASQLB/K/YDUk+066fmOTFwvPe
	 OBfc/3HQVdQUuzVTgXBqCGOzmUQy9YIgG4JLGA5YXGQg83AZ5+w8ifYaxSFzOzgv1ykRe
	 a2vZLrB68qo49ItMqVbZOdLi2MXDa2BcvsTf3mF0LiPJS5IaHQypowjA4QkSssnQXH0Jy
	 8/Iu2QHx2m1AowDOmUURGCiYIsgI3THKMdIrWnnBDhbEi3aqeGanwV8dNbRu/VlTHfLfS
	 RAWv3+FfcIXLYHMUOBfxyr7kOak7G964HG34UW4TcirvUMy3sDde33fQnWZ61Fq7MuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717348;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=9LRalUACoDPRxhFU19t5HWUJU25Z+cxqiw46w8Jzwvs=;
	b=WljIVcPRu8V8sEoafYbkX/vantRMiITYS60iHTD26NotJeD6iDKB4vnKKpz8wahzBhTz
	 xkRbhjDVg/T7QmsQpcmr9fRY7l6ASG2tl+ygQQfbQcvg2l+0QQAU/5NaHjdXo2nyP9EVM
	 mzcm9Vf0rsnwTYjRuIisJE1Ie9qIb1d3ANRU7eVUnb+MclOyQqm46MsQ5+iTjRkzAbz86
	 3nwa2gVYj3LkXzn5nUiiIJM/yqDg6UDE25v7nXSxXZCWsp11DlH31eKNCammGgjyDG0bT
	 SD2TNCsFy3LOwOCwyoCVRvSR6KQeD+gOdibFAL5XTW905OFWeNn79/KTm7kDgWD6g9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b="Oo/VF0g+";
	arc=none smtp.remote-ip=103.126.93.212
Received: from mail-m93212.xmail.ntesmail.com (mail-m93212.xmail.ntesmail.com [103.126.93.212])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D289A606A68C;
	Thu, 31 Dec 2026 11:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D289A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=Oo/VF0g+
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72df5ed64;
	Thu, 31 Dec 2026 19:42:18 +0800 (GMT+08:00)
From: Dongdong Hao <doubled@leap-io-kernel.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: dlemoal@kernel.org,
	hare@kernel.org,
	doubled@leap-io-kernel.com,
	yjzhang@leap-io-kernel.com,
	kezijie@leap-io-kernel.com,
	baikefan@leap-io-kernel.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/5] scsi: leapraid: Fix structure member comments
Date: Thu, 31 Dec 2026 19:42:10 +0800
Message-Id: <20261231114211.602265-5-doubled@leap-io-kernel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231114211.602265-1-doubled@leap-io-kernel.com>
References: <20261231114211.602265-1-doubled@leap-io-kernel.com>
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
X-HM-Tid: 0aa2cbe871a403aekunmfec901ef188aab
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTEwYVh9JHkwdTUNISkxDH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=Oo/VF0g+mHRJlHCQnRHQ1Ra+fpqNoxOYeuXuismm2UukgYKTsjn4g2i9M6tTgfnITYaF5qmzVvwQ6A5ROQH2j/y8xPLX4tjsmzy9XOk2DPQV2ZQb1y0trRBK3DzNp+Yki9dCpkaSRB3SLneGBqBpHHVco+kdyBxvBYJodXPlfQPKuQoMm6CaMeiW+S25II3QeljJ86LeDVeQZ1n5nG+01gdNy4g+fL0NyG+N25uK9ZI+TBNQJ4+JfcrWimOg+2n6nL/Neab3PT+SLEt/MF9MT9VZDvUv/oAuBVuNdcTATw6UgMhxVoWnnNWUgVk5WJ8toJuKAtDylprvfILvrjdmhQ==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=9LRalUACoDPRxhFU19t5HWUJU25Z+cxqiw46w8Jzwvs=;
	h=date:mime-version:subject:message-id:from;

Correct inaccurate structure member descriptions and document
missing members. Align the order of the member descriptions with
their corresponding structure definitions.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>
---
 drivers/scsi/leapraid/leapraid.h      | 18 ++++++++++--------
 drivers/scsi/leapraid/leapraid_func.h |  9 ++++++++-
 2 files changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/scsi/leapraid/leapraid.h b/drivers/scsi/leapraid/leapraid.h
index c2d28359be5b..14b3fbab2083 100644
--- a/drivers/scsi/leapraid/leapraid.h
+++ b/drivers/scsi/leapraid/leapraid.h
@@ -418,7 +418,7 @@ struct leapraid_atomic_req_desc {
  * @dflt_rep.rep_flg: Reply flag indicating reply type or status.
  * @dflt_rep.msix_idx: MSI-X index for interrupt routing.
  * @dflt_rep.taskid: Task identifier matching the submitted request.
- * @r1: Reserved.
+ * @dflt_rep.r1: Reserved.
  *
  * @addr_rep: Address reply descriptor used when firmware returns a
  *            memory address associated with the reply.
@@ -1432,12 +1432,13 @@ struct leapraid_sep_req {
  * @func: Function code.
  * @act: Action performed.
  * @flg: Flags.
- * @msg_flag: Message flags.
  * @r1: Reserved.
- * @adapter_status: Adapter status.
+ * @msg_flag: Message flags.
  * @r2: Reserved.
- * @slot_status: Slot status.
+ * @adapter_status: Adapter status.
  * @r3: Reserved.
+ * @slot_status: Slot status.
+ * @r4: Reserved.
  * @slot: Slot number.
  * @enc_hdl: Enclosure handle.
  */
@@ -1467,7 +1468,7 @@ struct leapraid_sep_rep {
  * @func: Function code.
  * @r2: Reserved.
  * @msg_flg: Message flags.
- * @r3: Reserved.
+ * @driver_ver: Driver version.
  * @msg_ver: Message version.
  * @header_ver: Header version.
  * @host_buf_addr: Host buffer address (non adapter-ref).
@@ -1554,9 +1555,9 @@ struct leapraid_adapter_init_rep {
  * @type: Log type.
  * @chain_offset: Offset for chained SGE.
  * @func: Function code.
- * r1: Reserved.
+ * @r1: Reserved.
  * @msg_flag: Message flags.
- * r2: Reserved.
+ * @r2: Reserved.
  * @mbox: Mailbox for command-specific parameters.
  * @sge: Scatter-gather entry for data buffer.
  */
@@ -1630,11 +1631,12 @@ struct leapraid_adapter_features_req {
  * @r2: Reserved.
  * @adapter_status: Adapter status.
  * @r3: Reserved.
+ * @sata_max_qdepth: Max SATA queue depth.
  * @who_init: Who initialized the adapter.
  * @r4: Reserved.
  * @max_msix_vectors: Max MSI-X vectors supported.
  * @req_slot: Number of request slots.
- * @r5: Reserved.
+ * @product_id: Adapter product ID.
  * @adapter_caps: Adapter capabilities.
  * @fw_version: Firmware version.
  * @sas_wide_max_qdepth: Max wide SAS queue depth.
diff --git a/drivers/scsi/leapraid/leapraid_func.h b/drivers/scsi/leapraid/leapraid_func.h
index 00e4b8105f5e..b9c51efb9932 100644
--- a/drivers/scsi/leapraid/leapraid_func.h
+++ b/drivers/scsi/leapraid/leapraid_func.h
@@ -66,7 +66,7 @@
 
 #define LEAPRAID_PCI_VENDOR_ID_MASK     0xFFFF
 
- /* RAID virtual channel ID. */
+/* RAID virtual channel ID. */
 #define RAID_CHANNEL    1
 
 /* Scatter-gather (SG) segment limits. */
@@ -240,8 +240,12 @@
  * @hp_slot: Number of high-priority slots supported by the adapter.
  * @adapter_caps: Adapter capabilities.
  * @fw_version: Firmware version of the adapter.
+ * @max_msix_vectors: Maximum number of MSI-X vectors.
+ * @max_volumes: Maximum number of RAID volumes.
  * @max_dev_handle: Maximum device handle supported by the adapter.
  * @min_dev_handle: Minimum device handle supported by the adapter.
+ * @msg_ver: Firmware message version.
+ * @product_id: Adapter product ID.
  */
 struct leapraid_adapter_features {
 	u16 req_slot;
@@ -682,6 +686,7 @@ struct leapraid_reset_desc {
  *
  * @wait_scan_dev_done: Flag indicating if scan device operation is done.
  * @driver_loading: Flag indicating if driver is loading.
+ * @wait_driver_loading: Wait queue for driver loading to complete.
  * @first_scan_dev_fired: Flag indicating if first scan device operation fired.
  * @scan_dev_failed: Flag indicating if scan device operation failed.
  * @scan_start: Flag indicating if scan operation started.
@@ -702,6 +707,7 @@ struct leapraid_scan_dev_desc {
  *
  * @pci_access_lock: Mutex for PCI access control.
  * @shost_recovering: Flag indicating if host is recovering.
+ * @recovery_waitq: Wait queue for host recovery to complete.
  * @shost_recover_async: Flag indicating if host is recovering
  *                       and the 0xFFFF event.
  * @shost_recover_wq: Wait queue for threads waiting on shost_recover_async.
@@ -842,6 +848,7 @@ struct leapraid_topo_node {
  * @sas_dev_init_list: List of SAS devices being initialized.
  * @raid_volume_list: List of RAID volumes.
  * @card_port_list: List of card ports.
+ * @pd_hdls_sz: Size of the physical disk handle bitmap in bytes.
  * @pd_hdls: Array of physical disk handles.
  * @blocking_hdls: Array of blocking handles.
  */
-- 
2.25.1

