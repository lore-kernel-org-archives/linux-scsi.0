Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619699;
	b=a3Hx1tGhTmnbY7Q0V0/6C5LYIGOXDB9GNo5uBOR10YGOgk857oKn4nTq08NDqGYuNcSw
	 CabvD1EbOVNhPJnzg/M8kuuw/A/KfLrGOFweF3PddaKqlDuNHXUIb/lvpZgRJfpCGUc8m
	 7waAKU4XcUOE0nPvyNnUFDgS1TA8DPqBNldOrAYAkCLmnDc0puqC9w12ptZjYwDnmE2JX
	 dWt1FBbDZ3wLj1+umrzFWAS4PE9hH7939Ia79gEj6jTokb2HIkYs2GgGolrkPwHusy3y1
	 XHH6LQ/clvjXWDjNeEOsU+aT3wNd2B9LDKIgrl9FR9ji/d6r3JnEZmmKFbDpChbQcEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619699;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=vNlbk/Y142h9CbC16PCbMWcB+cTla2Fk6jtc8UfK01w=;
	b=xa8WT7nqkmwBIOrcznvWl9sSJZt31zBJw7Xp+NjZ3O8iIK/ENnz22XERtG9povfzSeAp
	 kBqFLyetyPqdWfLRoSHmVDQwSr0W+uaRhVjf2gHArhMRpzcr7PD0zlIadWO9DRCB3LpOo
	 50FVRIkDQIMdt7vxYW0H9kyKfJzlBggcXVSQ8QclqVMLfWNYb5PUU2ndw1V3xveHuv7R7
	 qsWaEr3qw7tVG6avHXrrdvOBSZyskHj6FQbdLh/vxgCoT03InCzsSEjc/+5oH0g+8UZ2R
	 nOsMLPu3SiYSuicsweisiRhMDyTWo24FAPeK86Y+ClTcWtd6Y5MLnMnvG5tBZ6jbD9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=OwNxh2zS;
	arc=none smtp.remote-ip=103.209.128.150
Received: from mail-m128150.netease.com (mail-m128150.netease.com [103.209.128.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749B2606A692;
	Wed, 30 Dec 2026 08:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 749B2606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=OwNxh2zS
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72b8ebfdf;
	Wed, 30 Dec 2026 16:34:46 +0800 (GMT+08:00)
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
Subject: [PATCH 4/5] scsi: leapraid: Fix structure member comments
Date: Wed, 30 Dec 2026 16:34:42 +0800
Message-Id: <20261230083443.464248-5-doubled@leap-io-kernel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230083443.464248-1-doubled@leap-io-kernel.com>
References: <20261230083443.464248-1-doubled@leap-io-kernel.com>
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
X-HM-Tid: 0aa2c61666e403aekunm37e18f50a678c
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCShgYVkNKTE0dQkNLTxpPGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=OwNxh2zSXi2V4ogJ+y44/k6nivZNr5tPB5zuaUT2VxDaFeDuR1+UbDGUFGuE/qz9fQnPitENB1JX+uLOSr5zYienoWkaHEcUMkVMv+lnxe9rgZUIYNMuZIu6mYPj0fWzycj0jElssNbx5nTjcv/vMqPRKIIR/CAZ4bfJLzwHDJptgYhOufoeOIvS05mJbB/DpWNqLwVf9ZxFwWH7Og+f1TvOdEC9ObmNv5eKtVARkuYuxOZQahb7t3ORE0I4oFwEEqSdAf07amzjTtCq8nL0ZqP0v+IftHcQTaOOJfUsLOFYOhTKu8Befhbf70WHn2EDb8CQlMF0aTm14WzwEjkxsA==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=vNlbk/Y142h9CbC16PCbMWcB+cTla2Fk6jtc8UfK01w=;
	h=date:mime-version:subject:message-id:from;

Correct inaccurate structure member descriptions and document
missing members. Align the order of the member descriptions with
their corresponding structure definitions.

These changes were prepared with the assistance of an LLM and
manually reviewed for accuracy.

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
index a16390a71662..4a89ca2b2280 100644
--- a/drivers/scsi/leapraid/leapraid_func.h
+++ b/drivers/scsi/leapraid/leapraid_func.h
@@ -66,7 +66,7 @@
 
 #define LEAPRAID_PCI_VENDOR_ID_MASK     0xFFFF
 
- /* RAID virtual channel ID. */
+/* RAID virtual channel ID. */
 #define RAID_CHANNEL    1
 
 /* Scatter-gather (SG) segment limits. */
@@ -242,8 +242,12 @@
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
@@ -684,6 +688,7 @@ struct leapraid_reset_desc {
  *
  * @wait_scan_dev_done: Flag indicating if scan device operation is done.
  * @driver_loading: Flag indicating if driver is loading.
+ * @wait_driver_loading: Wait queue for driver loading to complete.
  * @first_scan_dev_fired: Flag indicating if first scan device operation fired.
  * @scan_dev_failed: Flag indicating if scan device operation failed.
  * @scan_start: Flag indicating if scan operation started.
@@ -704,6 +709,7 @@ struct leapraid_scan_dev_desc {
  *
  * @pci_access_lock: Mutex for PCI access control.
  * @shost_recovering: Flag indicating if host is recovering.
+ * @recovery_waitq: Wait queue for host recovery to complete.
  * @shost_recover_async: Flag indicating if host is recovering
  *                       and the 0xFFFF event.
  * @shost_recover_wq: Wait queue for threads waiting on shost_recover_async.
@@ -844,6 +850,7 @@ struct leapraid_topo_node {
  * @sas_dev_init_list: List of SAS devices being initialized.
  * @raid_volume_list: List of RAID volumes.
  * @card_port_list: List of card ports.
+ * @pd_hdls_sz: Size of the physical disk handle bitmap in bytes.
  * @pd_hdls: Array of physical disk handles.
  * @blocking_hdls: Array of blocking handles.
  */
-- 
2.25.1

