Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810662;
	b=Ip+kUmp7SFf0j1L0zvyWzdA3/D08W9IO9eJL2Snjz+QOGdyGjBPBO9NWnA6doEQSb8Wa
	 oTl58iioYLDfli+4xBQiun++M7JoJ/6cuLothW6y5pkYcJ2HBK97J5Auuyw2thKqzEpQz
	 U/u0jbw7nZTnzXjr4QUZo9y12iORK36FwEXIEqpXE8xbu/A04ev+3+zevxwWVmC1sJyuY
	 EjSOlaZnBVDC4h5X/nvGWTtyK28Fn6Ayg1wxQkIQ86aubH9FQPGjb7ECZc2gNqWN5M2U2
	 0Ygs3gvS5dhPnGO5acFzFSj2ynLp8apHc8Lalds3THAb7tQmaIc1kCfJ0oaaJqgpFbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810662;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ZW4Y2w2LuUcYMsuSQzZ0b/V1rV5CJxjDqliqKc3vNzE=;
	b=neJeQWLhWsLlpEA8gol/zoEehba4rKG1WCziHyFEM72SjQCE6tSmdjQLDX95ZRw/wDNV
	 XLnvKoyi7t1k4+WqtoUAPpYUAGwHe2QWGOmf+HsIBrUV+PchElQhIMa04ckwK5c0nQo+i
	 pBg1NUgEIWi2yC29GjTb7RXZq751JT0EcWYRz9benH1SxUH74F6P8PTdoXGgkGp6lhXk1
	 +rSZUz0OOyr2VLI6sAHI1TZQIgqB9tvE0poQxA0Ae6itpyi4UbrJnYmk9kcNOqm162Lgz
	 PXU7w87H+904wovmXKLS0nv8iWKDe4EO/3NKlIRW1FfnuskkpHjbOj+B/0WQo5gbfJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=h+ewrUWU;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26B4606A32D;
	Wed,  9 Dec 2026 10:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26B4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=h+ewrUWU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ZW
	4Y2w2LuUcYMsuSQzZ0b/V1rV5CJxjDqliqKc3vNzE=; b=h+ewrUWUnTSDGWtqWw
	aFtg1DJtAJXNVns0FY8gSWMYkY9WWyR97l4zHEJHReIuxh6uCPUdv5n7VLDUYS26
	brew3l3oQTa7VAHPI/f5mycPvcqbhlnyMNZpZKtyvRYXhfwsyVEJDwR6xwsve+Sp
	VTNsFati4netEtI1zZE89JYdQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD3_yWDJxlrwsC2KA--.47324S2;
	Wed, 09 Dec 2026 18:03:47 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Nilesh Javali <njavali@marvell.com>,
	Manish Rangankar <mrangankar@marvell.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] scsi: qla4xxx: guard and synchronize fw_ddb_index during session teardown
Date: Wed,  9 Dec 2026 18:03:47 +0800
Message-ID: <20261209100347.2310096-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206075110.91357-1-zihengw03@163.com>
References: <20261206075110.91357-1-zihengw03@163.com>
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
X-CM-TRANSID:PSgvCgD3_yWDJxlrwsC2KA--.47324S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3uw17Gw17try5XryDtF1DZFb_yoWkCrWfpF
	48AFyY9r40yr1UKw4kAw4UuFWq934Yg3yxCw43Way8C3WagFy7uanrtF9aqa4DZrs3C3W7
	XFnFg3s5XFsxJrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jRnQbUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gQMXGsZJ4SttAAA3y

qla4xxx_setup_flash_ddb_entry() initializes ddb_entry->fw_ddb_index to
INVALID_ENTRY (0xFFFF).  If qla4xxx_sysfs_ddb_logout_sid() or
qla4xxx_session_destroy() runs on a session that never obtained a valid
firmware DDB index, passing fw_ddb_index == 0xFFFF to
qla4xxx_get_fwddb_entry(), qla4xxx_session_logout_ddb(),
qla4xxx_clear_ddb_entry(), qla4xxx_free_ddb(), and
clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map) sends invalid
mailbox commands and writes out of bounds past both
ha->fw_ddb_index_map[MAX_DDB_ENTRIES] and ha->ddb_idx_map.

Additionally, qla4xxx_login_flash_ddb() on ha->dpc_thread allocates and
publishes ddb_entry->fw_ddb_index, ha->fw_ddb_index_map[], and
ha->tot_ddbs without checking DF_DISABLE_RELOGIN or holding
ha->hardware_lock, so checking fw_ddb_index during teardown can race
with a concurrent flash DDB login and leave a freed ddb_entry in
ha->fw_ddb_index_map[].  Finally, qla4xxx_sysfs_ddb_logout_sid() calls
clear_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags) after
iscsi_session_teardown(ddb_entry->sess), writing to freed memory.

Fix these issues by:
- Checking DF_DISABLE_RELOGIN in qla4xxx_login_flash_ddb() and
  publishing ddb_entry->fw_ddb_index, ha->fw_ddb_index_map[], and
  ha->tot_ddbs atomically under ha->hardware_lock (cleaning up the
  allocated index if teardown raced in).
- Setting DF_DISABLE_RELOGIN and flushing ha->dpc_work in both teardown
  paths before checking fw_ddb_index, skipping firmware logout/poll
  mailbox commands when fw_ddb_index >= MAX_DDB_ENTRIES, and detaching
  fw_ddb_index once under ha->hardware_lock before calling
  qla4xxx_clear_ddb_entry() and clear_bit().
- Removing the post-teardown clear_bit(DF_DISABLE_RELOGIN, ...) UAF
  write in qla4xxx_sysfs_ddb_logout_sid().

Found by LLM-assisted static analysis. Compile-tested on x86_64; no
QLogic ISP4xxx/ISP8xxx hardware available for runtime testing.

Fixes: 13483730a13b ("[SCSI] qla4xxx: fix flash/ddb support")
Fixes: 99c6a33b47c8 ("[SCSI] qla4xxx: Allow removal of failed session using logout.")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v2:
- Check DF_DISABLE_RELOGIN and publish ddb_entry->fw_ddb_index,
  ha->fw_ddb_index_map[], and ha->tot_ddbs under ha->hardware_lock in
  qla4xxx_login_flash_ddb() to close the race with ha->dpc_thread
  (reported by Sashiko-bot).
- Set DF_DISABLE_RELOGIN and flush ha->dpc_work before mailbox logout
  and polling in both teardown paths, skip firmware mailbox commands
  when fw_ddb_index >= MAX_DDB_ENTRIES, and detach fw_ddb_index once
  under ha->hardware_lock before clearing the firmware DDB entry and
  ddb_idx_map bit.
- Drop the post-iscsi_session_teardown() clear_bit(DF_DISABLE_RELOGIN)
  use-after-free write in qla4xxx_sysfs_ddb_logout_sid().
- Add Fixes: 13483730a13b alongside 99c6a33b47c8.
- v1: https://lore.kernel.org/r/20261206075110.91357-1-zihengw03@163.com
 drivers/scsi/qla4xxx/ql4_init.c | 31 ++++++++++++---
 drivers/scsi/qla4xxx/ql4_os.c   | 68 +++++++++++++++++++++++++--------
 2 files changed, 78 insertions(+), 21 deletions(-)

diff --git a/drivers/scsi/qla4xxx/ql4_init.c b/drivers/scsi/qla4xxx/ql4_init.c
index 301bc09c8..a59b84011 100644
--- a/drivers/scsi/qla4xxx/ql4_init.c
+++ b/drivers/scsi/qla4xxx/ql4_init.c
@@ -1208,6 +1208,8 @@ void qla4xxx_login_flash_ddb(struct iscsi_cls_session *cls_session)
 	struct dev_db_entry *fw_ddb_entry = NULL;
 	dma_addr_t fw_ddb_dma;
 	uint32_t mbx_sts = 0;
+	unsigned long flags;
+	u16 ddb_index;
 	int ret;
 
 	sess = cls_session->dd_data;
@@ -1223,6 +1225,9 @@ void qla4xxx_login_flash_ddb(struct iscsi_cls_session *cls_session)
 		goto exit_login;
 	}
 
+	if (test_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags))
+		goto exit_login;
+
 	fw_ddb_entry = dma_pool_alloc(ha->fw_ddb_dma_pool, GFP_KERNEL,
 				      &fw_ddb_dma);
 	if (fw_ddb_entry == NULL) {
@@ -1230,20 +1235,34 @@ void qla4xxx_login_flash_ddb(struct iscsi_cls_session *cls_session)
 		goto exit_login;
 	}
 
-	if (ddb_entry->fw_ddb_index == INVALID_ENTRY) {
-		ret = qla4xxx_get_ddb_index(ha, &ddb_entry->fw_ddb_index);
+	spin_lock_irqsave(&ha->hardware_lock, flags);
+	ddb_index = ddb_entry->fw_ddb_index;
+	spin_unlock_irqrestore(&ha->hardware_lock, flags);
+
+	if (ddb_index == INVALID_ENTRY) {
+		ret = qla4xxx_get_ddb_index(ha, &ddb_index);
 		if (ret == QLA_ERROR)
 			goto exit_login;
 
-		ha->fw_ddb_index_map[ddb_entry->fw_ddb_index] = ddb_entry;
+		spin_lock_irqsave(&ha->hardware_lock, flags);
+		if (test_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags) ||
+		    ddb_entry->fw_ddb_index != INVALID_ENTRY) {
+			spin_unlock_irqrestore(&ha->hardware_lock, flags);
+			qla4xxx_clear_ddb_entry(ha, ddb_index);
+			clear_bit(ddb_index, ha->ddb_idx_map);
+			goto exit_login;
+		}
+		ddb_entry->fw_ddb_index = ddb_index;
+		ha->fw_ddb_index_map[ddb_index] = ddb_entry;
 		ha->tot_ddbs++;
+		spin_unlock_irqrestore(&ha->hardware_lock, flags);
 	}
 
 	memcpy(fw_ddb_entry, &ddb_entry->fw_ddb_entry,
 	       sizeof(struct dev_db_entry));
-	ddb_entry->sess->target_id = ddb_entry->fw_ddb_index;
+	ddb_entry->sess->target_id = ddb_index;
 
-	ret = qla4xxx_set_ddb_entry(ha, ddb_entry->fw_ddb_index,
+	ret = qla4xxx_set_ddb_entry(ha, ddb_index,
 				    fw_ddb_dma, &mbx_sts);
 	if (ret == QLA_ERROR) {
 		DEBUG2(ql4_printk(KERN_ERR, ha, "Set DDB failed\n"));
@@ -1251,7 +1270,7 @@ void qla4xxx_login_flash_ddb(struct iscsi_cls_session *cls_session)
 	}
 
 	ddb_entry->fw_ddb_device_state = DDB_DS_LOGIN_IN_PROCESS;
-	ret = qla4xxx_conn_open(ha, ddb_entry->fw_ddb_index);
+	ret = qla4xxx_conn_open(ha, ddb_index);
 	if (ret == QLA_ERROR) {
 		ql4_printk(KERN_ERR, ha, "%s: Login failed: %s\n", __func__,
 			   sess->targetname);
diff --git a/drivers/scsi/qla4xxx/ql4_os.c b/drivers/scsi/qla4xxx/ql4_os.c
index c9d9fc7c8..5fe637843 100644
--- a/drivers/scsi/qla4xxx/ql4_os.c
+++ b/drivers/scsi/qla4xxx/ql4_os.c
@@ -3145,6 +3145,7 @@ static void qla4xxx_session_destroy(struct iscsi_cls_session *cls_sess)
 	struct dev_db_entry *fw_ddb_entry = NULL;
 	dma_addr_t fw_ddb_entry_dma;
 	uint32_t ddb_state;
+	u16 fw_ddb_index;
 	int ret;
 
 	sess = cls_sess->dd_data;
@@ -3153,6 +3154,15 @@ static void qla4xxx_session_destroy(struct iscsi_cls_session *cls_sess)
 	DEBUG2(ql4_printk(KERN_INFO, ha, "%s: host: %ld\n", __func__,
 			  ha->host_no));
 
+	set_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags);
+	flush_work(&ha->dpc_work);
+
+	spin_lock_irqsave(&ha->hardware_lock, flags);
+	fw_ddb_index = ddb_entry->fw_ddb_index;
+	spin_unlock_irqrestore(&ha->hardware_lock, flags);
+	if (fw_ddb_index >= MAX_DDB_ENTRIES)
+		goto destroy_session;
+
 	fw_ddb_entry = dma_alloc_coherent(&ha->pdev->dev, sizeof(*fw_ddb_entry),
 					  &fw_ddb_entry_dma, GFP_KERNEL);
 	if (!fw_ddb_entry) {
@@ -3163,7 +3173,7 @@ static void qla4xxx_session_destroy(struct iscsi_cls_session *cls_sess)
 
 	wtime = jiffies + (HZ * LOGOUT_TOV);
 	do {
-		ret = qla4xxx_get_fwddb_entry(ha, ddb_entry->fw_ddb_index,
+		ret = qla4xxx_get_fwddb_entry(ha, fw_ddb_index,
 					      fw_ddb_entry, fw_ddb_entry_dma,
 					      NULL, NULL, &ddb_state, NULL,
 					      NULL, NULL);
@@ -3178,13 +3188,21 @@ static void qla4xxx_session_destroy(struct iscsi_cls_session *cls_sess)
 	} while ((time_after(wtime, jiffies)));
 
 destroy_session:
-	qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
-	if (test_and_clear_bit(DDB_CONN_CLOSE_FAILURE, &ddb_entry->flags))
-		clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
 	spin_lock_irqsave(&ha->hardware_lock, flags);
-	qla4xxx_free_ddb(ha, ddb_entry);
+	fw_ddb_index = ddb_entry->fw_ddb_index;
+	if (fw_ddb_index < MAX_DDB_ENTRIES) {
+		qla4xxx_free_ddb(ha, ddb_entry);
+		ddb_entry->fw_ddb_index = INVALID_ENTRY;
+	}
 	spin_unlock_irqrestore(&ha->hardware_lock, flags);
 
+	if (fw_ddb_index < MAX_DDB_ENTRIES) {
+		qla4xxx_clear_ddb_entry(ha, fw_ddb_index);
+		if (test_and_clear_bit(DDB_CONN_CLOSE_FAILURE,
+				       &ddb_entry->flags))
+			clear_bit(fw_ddb_index, ha->ddb_idx_map);
+	}
+
 	iscsi_session_teardown(cls_sess);
 
 	if (fw_ddb_entry)
@@ -7628,6 +7646,8 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	unsigned long flags;
 	unsigned long wtime;
 	uint32_t ddb_state;
+	u16 fw_ddb_index;
+	bool relogin_disabled;
 	int options;
 	int ret = 0;
 
@@ -7659,10 +7679,23 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 		goto exit_ddb_logout;
 	}
 
-	if (test_and_set_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags))
+	relogin_disabled = test_and_set_bit(DF_DISABLE_RELOGIN,
+					    &ddb_entry->flags);
+	flush_work(&ha->dpc_work);
+
+	spin_lock_irqsave(&ha->hardware_lock, flags);
+	fw_ddb_index = ddb_entry->fw_ddb_index;
+	spin_unlock_irqrestore(&ha->hardware_lock, flags);
+	if (fw_ddb_index >= MAX_DDB_ENTRIES) {
+		atomic_set(&ddb_entry->retry_relogin_timer, INVALID_ENTRY);
+		atomic_set(&ddb_entry->relogin_timer, 0);
+		goto ddb_logout_clr_sess;
+	}
+
+	if (relogin_disabled)
 		goto ddb_logout_init;
 
-	ret = qla4xxx_get_fwddb_entry(ha, ddb_entry->fw_ddb_index,
+	ret = qla4xxx_get_fwddb_entry(ha, fw_ddb_index,
 				      fw_ddb_entry, fw_ddb_entry_dma,
 				      NULL, NULL, &ddb_state, NULL,
 				      NULL, NULL);
@@ -7693,7 +7726,7 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	memset(fw_ddb_entry, 0, sizeof(*fw_ddb_entry));
 	wtime = jiffies + (HZ * LOGOUT_TOV);
 	do {
-		ret = qla4xxx_get_fwddb_entry(ha, ddb_entry->fw_ddb_index,
+		ret = qla4xxx_get_fwddb_entry(ha, fw_ddb_index,
 					      fw_ddb_entry, fw_ddb_entry_dma,
 					      NULL, NULL, &ddb_state, NULL,
 					      NULL, NULL);
@@ -7708,7 +7741,16 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	} while ((time_after(wtime, jiffies)));
 
 ddb_logout_clr_sess:
-	qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
+	spin_lock_irqsave(&ha->hardware_lock, flags);
+	fw_ddb_index = ddb_entry->fw_ddb_index;
+	if (fw_ddb_index < MAX_DDB_ENTRIES) {
+		qla4xxx_free_ddb(ha, ddb_entry);
+		ddb_entry->fw_ddb_index = INVALID_ENTRY;
+	}
+	spin_unlock_irqrestore(&ha->hardware_lock, flags);
+
+	if (fw_ddb_index < MAX_DDB_ENTRIES)
+		qla4xxx_clear_ddb_entry(ha, fw_ddb_index);
 	/*
 	 * we have decremented the reference count of the driver
 	 * when we setup the session to have the driver unload
@@ -7718,14 +7760,10 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	try_module_get(qla4xxx_iscsi_transport.owner);
 	iscsi_destroy_endpoint(ddb_entry->conn->ep);
 
-	spin_lock_irqsave(&ha->hardware_lock, flags);
-	qla4xxx_free_ddb(ha, ddb_entry);
-	clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
-	spin_unlock_irqrestore(&ha->hardware_lock, flags);
+	if (fw_ddb_index < MAX_DDB_ENTRIES)
+		clear_bit(fw_ddb_index, ha->ddb_idx_map);
 
 	iscsi_session_teardown(ddb_entry->sess);
-
-	clear_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags);
 	ret = QLA_SUCCESS;
 
 exit_ddb_logout:

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

