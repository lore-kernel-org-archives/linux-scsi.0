Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921227;
	b=4lV4ZT/UzW0C/TSAwEgk85CqSzviTIHEBVtNiz8vQjHW0EeXXqMrxN4fIkj9vS/p/mf7
	 i99TnC9I7MXXSC+PQAeODZ8OEz8YuhzNVGDoVIo/BMXq8qL1ivYCZs+Azd/iuNZRI7Tpz
	 Ugg8wtBRJ3mtUgirkGn8wfHKZMiCHWT4LV0KX1xqAyRiBe3vR9pxOl0CWaCROF4txZwfv
	 teAoJBtg9Xq4Ll/wWguBgGbLQHe+cWkVuKQeJ9cN4YQKocCUkEIQ71ZfXcqMrjASvDE+A
	 MkfAuEjbzuEbXdxsV/Z/7YIeyXY2GJlUWC2l/5iWM0qUwEebllrDJMcpZfjit0lU+6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921227;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=y6h5an0gY+lAZ3wXjaue4NqnyJL7ThM7976M/uCV4UM=;
	b=J7cqXHlQBG7knhMMht+vwCzhX3x4LowWHMecpDF5X9gFO4fnURLOp9plNmsZ18HmlqZz
	 E/+j/+g5iqCW7/1t+yyAcRpIlUuI6bN3hP1jv4UjPc5lfFFATyFPDVtj2LgrFVObayJX/
	 +ddO4ul1Xz1eEvO3Fa4Msoj8r3PkDs76Im5LS0j3ugwlJalZwYJoevERoLC4T2YrWpCze
	 U/48ENgzosit94WBKcz7pRH8P8DL/4V0cWzrrHw9Hl7lyOu3b5kSQWF2+0XSvjN6wlkY+
	 jAwdVYOPPjFq7TaK1m1OsAbmwjGw8SMs4Dl0Ud0eGdOWcolFmTPs0FsQ3FwjrKmO03Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Spd8w/hP";
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06746606A31A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 06:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06746606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Spd8w/hP
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so157548a91.2
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 22:33:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921226; x=1798526026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y6h5an0gY+lAZ3wXjaue4NqnyJL7ThM7976M/uCV4UM=;
        b=xSlikyRR2LcD5kPvJhpnXTggvv3Q5AzMf5rlMZrF1f/IemZJFYWqbV15EEBVvpUgps
         WzyGb3Mkw1iPrWh3b/RytZ733xrC5q9HT2Y/eNZa4FxingPrVehQZt0Gc/ZWouSu6xdU
         kYY2rRuzz/blZGoX8a64f7mbUrPnGTHFMB3gsUD5psZUiZK7zpyvNl/Wl4fqyETv+ySm
         sh6fkQ9YWb+97fQZT6Mqgn33SX132RB1yIeOD8R52X8Jexfi2D/xNFkE4xBbC/DVP7Mr
         o6D02aRrsX8IpRrhzD85um1GOWvH+IjfVgmmLqaOEGBudVEE05JvAybqTJxs+ttKNo26
         Lf5A==
X-Forwarded-Encrypted: i=1; AL+hErFok5A4MN0GaPoEVtkwIjUc+QfjDLS7dKO8a8fsk1t6PCgRunYkxcSgg7QdOBgYJ7n2vFRsjfEkbW9g@vger.kernel.org
X-Gm-Message-State: AB4q+uGnC9VqUPB3wd9nKcmdE9xiYO9XVpKSaJ8/o9frsVA2PnLE00wo
	+4aHpCt4nMVCAknWLT7LXsPw19IXeUo+NYXf/+iKy9BH4pXg70MnWK7FG+8mgzpTDAVdOKNAWBz
	oExdUHu/Ic2V8WIsrQkizin7uMdMSxepOucEgm4JiFa7sNfxRTsDKssXOwHgjZQ4lKduCIN1t5P
	18PTpjuBUpNDNqwy5w5V9YaVs3s8KDVVd7D4kQaP8UF+G29lDT4RFMYGbW+ilK24qG+a8C19alP
	Unmw9BRA3CJ
X-Gm-Gg: AZFdTZfWqqhP0vPTg/GTaRmvHmWw6yAQcPwCpxRpWQkU8Tvp0QKcE9AosCOxoryAGL9
	+C9oZ6K0PDLK3mO/aYscdKOwxhLb09qKgfHXwEvRvqjwk/b7NnR8NwKljwKGqAnXt039nKsp8/6
	7DlJeq3n+TrJAuQhBJm+j+ypfytgrQ9gm2CnI+fXQv6N7FmEjKAXms6QDbZzJcswvMNMDwaPGhq
	hZKD9RhBqrN6ZuiMRga9x27MbZV07OhVXw4/levvb8RIzxV4TP5nlGJI7WEFrGZ8gsN5F1YTdRV
	M21n3JIBzGIcauwhynhzYzorHPgpipqHatSfZxesiGqVrmC4ovKlxO64zwhaQoQ1UHBFVRbkIki
	LJn3BdfIGCfbo/MF9J5EG3AqVQ6445wKQ6n1HrddglRuTboWpA0abVsMpqYteviiZ+xxQpWWs+l
	AXyAeTbmmX6P6bwkkLxC6q7m43+RX83mOtB4pPiQNinW8G
X-Received: by 2002:a17:90a:c10f:b0:3bb:a7c3:3377 with SMTP id 98e67ed59e1d1-3bbbadee60amr1133400a91.0.1797921226280;
        Mon, 21 Dec 2026 22:33:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f58a15a5cfsm4458495ad.6.2026.12.21.22.33.45
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:33:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso914545eec.1
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 22:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797921225; x=1798526025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y6h5an0gY+lAZ3wXjaue4NqnyJL7ThM7976M/uCV4UM=;
        b=Spd8w/hPimkwmIANYcFu3V0GlFJk9LhD27OvPJctpGP3tJUNLOD64QD3Ys5y5G1PDG
         5osVRj7Ucw8Bgeikwdlg1a6Rt/7x10yvkmQ8OoNFSs3stfHyC47aBYIm4IU9t2yq50zH
         t9qKYRIQbLxsAJ3TZ6y1MucOsZwxGYs9P5Pbs=
X-Forwarded-Encrypted: i=1; AL+hErE/APaPdWtVrPV4kNmDp8e1wXm4hOUFenTN67NOJbmyZ+rg4w9B5WfPmxbCRNkvW4xMfeY6dUdAbJ1r@vger.kernel.org
X-Received: by 2002:a05:693c:a79e:20b0:38a:cc6f:fbdc with SMTP id 5a478bee46e88-38b2794c362mr1023127eec.26.1797921224523;
        Mon, 21 Dec 2026 22:33:44 -0800 (PST)
X-Received: by 2002:a05:693c:a79e:20b0:38a:cc6f:fbdc with SMTP id 5a478bee46e88-38b2794c362mr1023088eec.26.1797921223470;
        Mon, 21 Dec 2026 22:33:43 -0800 (PST)
Received: from matt-workstation.dhcp.broadcom.net ([192.19.38.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm38181405eec.24.2026.12.21.22.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:33:42 -0800 (PST)
From: Matt Wang <matt.wang@broadcom.com>
To: vishal.bhakta@broadcom.com,
	James.Bottomley@HansenPartnership.com,
	martin.petersen@oracle.com,
	linux-kernel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	bcm-kernel-feedback-list@broadcom.com
Cc: Matt Wang <matt.wang@broadcom.com>
Subject: [PATCH] scsi: vmw_pvscsi: add validation on ring entry mask
Date: Tue, 22 Dec 2026 14:33:25 +0800
Message-ID: <20261222063325.273707-1-matt.wang@broadcom.com>
X-Mailer: git-send-email 2.47.3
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Validate and save the PVSCSI ring buffer mask during probing, and use
the saved value directly. Previously, an unvalidated mask could lead
to out-of-bounds ring buffer access.

Signed-off-by: Matt Wang <matt.wang@broadcom.com>
---
 drivers/scsi/vmw_pvscsi.c | 77 ++++++++++++++++++++++++++++++++++-----
 drivers/scsi/vmw_pvscsi.h |  4 ++
 2 files changed, 72 insertions(+), 9 deletions(-)

diff --git a/drivers/scsi/vmw_pvscsi.c b/drivers/scsi/vmw_pvscsi.c
index 4c9de0f4b..43448d763 100644
--- a/drivers/scsi/vmw_pvscsi.c
+++ b/drivers/scsi/vmw_pvscsi.c
@@ -91,6 +91,10 @@ struct pvscsi_adapter {
 	struct PVSCSIRingsState		*rings_state;
 	dma_addr_t			ringStatePA;
 
+	u32				reqNumEntriesLog2;
+	u32				cmpNumEntriesLog2;
+	u32				msgNumEntriesLog2;
+
 	struct pci_dev			*dev;
 	struct Scsi_Host		*host;
 
@@ -486,10 +490,21 @@ static int pvscsi_allocate_rings(struct pvscsi_adapter *adapter)
 	return 0;
 }
 
-static void pvscsi_setup_all_rings(const struct pvscsi_adapter *adapter)
+static bool pvscsi_validate_cmdring_log2(u32 num_ent_log2,
+					unsigned ring_num_pages,
+					unsigned max_ent_per_page)
+{
+	return (num_ent_log2 <= 31) &&
+	       ((1u << num_ent_log2) == (u32)(ring_num_pages * max_ent_per_page));
+}
+
+static bool pvscsi_setup_all_rings(struct pvscsi_adapter *adapter)
 {
 	struct PVSCSICmdDescSetupRings cmd = { 0 };
+	struct PVSCSIRingsState *s = adapter->rings_state;
+	struct device *dev = &adapter->dev->dev;
 	dma_addr_t base;
+	bool result;
 	unsigned i;
 
 	cmd.ringsStatePPN   = adapter->ringStatePA >> PAGE_SHIFT;
@@ -514,6 +529,25 @@ static void pvscsi_setup_all_rings(const struct pvscsi_adapter *adapter)
 
 	pvscsi_write_cmd_desc(adapter, PVSCSI_CMD_SETUP_RINGS,
 			      &cmd, sizeof(cmd));
+	adapter->cmpNumEntriesLog2 = s->cmpNumEntriesLog2;
+	result = pvscsi_validate_cmdring_log2(adapter->cmpNumEntriesLog2,
+					      adapter->cmp_pages,
+					      PVSCSI_MAX_NUM_CMP_ENTRIES_PER_PAGE);
+	if (!result) {
+		dev_err(dev, "invalid cmpNumEntriesLog2: %u\n",
+			adapter->cmpNumEntriesLog2);
+		goto clear_ring_sizes;
+	}
+
+	adapter->reqNumEntriesLog2 = s->reqNumEntriesLog2;
+	result = pvscsi_validate_cmdring_log2(adapter->reqNumEntriesLog2,
+					      adapter->req_pages,
+					      PVSCSI_MAX_NUM_REQ_ENTRIES_PER_PAGE);
+	if (!result) {
+		dev_err(dev, "invalid reqNumEntriesLog2: %u\n",
+			adapter->reqNumEntriesLog2);
+		goto clear_ring_sizes;
+	}
 
 	if (adapter->use_msg) {
 		struct PVSCSICmdDescSetupMsgRing cmd_msg = { 0 };
@@ -529,7 +563,23 @@ static void pvscsi_setup_all_rings(const struct pvscsi_adapter *adapter)
 
 		pvscsi_write_cmd_desc(adapter, PVSCSI_CMD_SETUP_MSG_RING,
 				      &cmd_msg, sizeof(cmd_msg));
+		adapter->msgNumEntriesLog2 = s->msgNumEntriesLog2;
+		result = pvscsi_validate_cmdring_log2(adapter->msgNumEntriesLog2,
+						      adapter->msg_pages,
+						      PVSCSI_MAX_NUM_MSG_ENTRIES_PER_PAGE);
+		if (!result) {
+			dev_err(dev, "invalid msgNumEntriesLog2: %u\n",
+				adapter->msgNumEntriesLog2);
+			goto clear_ring_sizes;
+		}
 	}
+	return true;
+
+clear_ring_sizes:
+	adapter->cmpNumEntriesLog2 = 0;
+	adapter->reqNumEntriesLog2 = 0;
+	adapter->msgNumEntriesLog2 = 0;
+	return false;
 }
 
 static int pvscsi_change_queue_depth(struct scsi_device *sdev, int qdepth)
@@ -677,7 +727,7 @@ static void pvscsi_process_completion_ring(struct pvscsi_adapter *adapter)
 {
 	struct PVSCSIRingsState *s = adapter->rings_state;
 	struct PVSCSIRingCmpDesc *ring = adapter->cmp_ring;
-	u32 cmp_entries = s->cmpNumEntriesLog2;
+	u32 cmp_entries = adapter->cmpNumEntriesLog2;
 
 	while (s->cmpConsIdx != s->cmpProdIdx) {
 		struct PVSCSIRingCmpDesc *e = ring + (s->cmpConsIdx &
@@ -707,7 +757,7 @@ static int pvscsi_queue_ring(struct pvscsi_adapter *adapter,
 
 	s = adapter->rings_state;
 	sdev = cmd->device;
-	req_entries = s->reqNumEntriesLog2;
+	req_entries = adapter->reqNumEntriesLog2;
 
 	/*
 	 * If this condition holds, we might have room on the request ring, but
@@ -914,6 +964,7 @@ static int pvscsi_host_reset(struct scsi_cmnd *cmd)
 	struct pvscsi_adapter *adapter = shost_priv(host);
 	unsigned long flags;
 	bool use_msg;
+	bool rings_ready;
 
 	scmd_printk(KERN_INFO, cmd, "SCSI Host reset\n");
 
@@ -954,12 +1005,16 @@ static int pvscsi_host_reset(struct scsi_cmnd *cmd)
 
 	pvscsi_reset_all(adapter);
 	adapter->use_msg = use_msg;
-	pvscsi_setup_all_rings(adapter);
-	pvscsi_unmask_intr(adapter);
+	rings_ready = pvscsi_setup_all_rings(adapter);
+	if (rings_ready) {
+		pvscsi_unmask_intr(adapter);
+	} else {
+		pvscsi_mask_intr(adapter);
+	}
 
 	spin_unlock_irqrestore(&adapter->hw_lock, flags);
 
-	return SUCCESS;
+	return rings_ready ? SUCCESS : FAILED;
 }
 
 static int pvscsi_bus_reset(struct scsi_cmnd *cmd)
@@ -1052,7 +1107,7 @@ static void pvscsi_process_msg(const struct pvscsi_adapter *adapter,
 	struct scsi_device *sdev;
 
 	printk(KERN_INFO "vmw_pvscsi: msg type: 0x%x - MSG RING: %u/%u (%u) \n",
-	       e->type, s->msgProdIdx, s->msgConsIdx, s->msgNumEntriesLog2);
+	       e->type, s->msgProdIdx, s->msgConsIdx, adapter->msgNumEntriesLog2);
 
 	BUILD_BUG_ON(PVSCSI_MSG_LAST != 2);
 
@@ -1113,7 +1168,7 @@ static void pvscsi_process_msg_ring(const struct pvscsi_adapter *adapter)
 {
 	struct PVSCSIRingsState *s = adapter->rings_state;
 	struct PVSCSIRingMsgDesc *ring = adapter->msg_ring;
-	u32 msg_entries = s->msgNumEntriesLog2;
+	u32 msg_entries = adapter->msgNumEntriesLog2;
 
 	while (pvscsi_msg_pending(adapter)) {
 		struct PVSCSIRingMsgDesc *e = ring + (s->msgConsIdx &
@@ -1489,7 +1544,11 @@ static int pvscsi_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	 * From this point on we should reset the adapter if anything goes
 	 * wrong.
 	 */
-	pvscsi_setup_all_rings(adapter);
+	if (!pvscsi_setup_all_rings(adapter)) {
+		dev_err(&pdev->dev, "failed to initialize PVSCSI rings\n");
+		error = -EINVAL;
+		goto out_reset_adapter;
+	}
 
 	adapter->cmd_map = kzalloc_objs(struct pvscsi_ctx, adapter->req_depth);
 	if (!adapter->cmd_map) {
diff --git a/drivers/scsi/vmw_pvscsi.h b/drivers/scsi/vmw_pvscsi.h
index 9d16cf925..126b5b984 100644
--- a/drivers/scsi/vmw_pvscsi.h
+++ b/drivers/scsi/vmw_pvscsi.h
@@ -430,6 +430,10 @@ struct PVSCSIConfigPageController {
 
 #define PVSCSI_MAX_NUM_REQ_ENTRIES_PER_PAGE \
 				(PAGE_SIZE / sizeof(struct PVSCSIRingReqDesc))
+#define PVSCSI_MAX_NUM_CMP_ENTRIES_PER_PAGE \
+				(PAGE_SIZE / sizeof(struct PVSCSIRingCmpDesc))
+#define PVSCSI_MAX_NUM_MSG_ENTRIES_PER_PAGE \
+				(PAGE_SIZE / sizeof(struct PVSCSIRingMsgDesc))
 
 #define PVSCSI_MAX_REQ_QUEUE_DEPTH \
 	(PVSCSI_MAX_NUM_PAGES_REQ_RING * PVSCSI_MAX_NUM_REQ_ENTRIES_PER_PAGE)
-- 
2.47.3

