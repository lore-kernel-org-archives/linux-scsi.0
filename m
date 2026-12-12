Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073584;
	b=YO2X/BeIqZaNI81znqPvuznNqzjYQqJV6KKSTel8yktJCRxnjF27NTxDoOxUCV31caPP
	 cs+M37/Fa38DFIW+wXNQCMo+IIPPBgZ8KOY3QIz3lG9FWihMZcaZ1fmwziR+JtHDhAIMB
	 B2g8XDIVPRT/+gM3u/5SGvZwK5UmYKlR03g0ih81tS9MWh4HsjPlqwxIiG200jFG1o/CR
	 S6waAhbry/4GFns+L2Ki9E9lf3PjZrOYItLxRMpN3SLxRDmuVlbrIIK4vYLc72KxWL8My
	 I9LmftYYz2PqTAZjAx6ZQ+EQyounGQwLyaf3XfQj3NZ0Z1g2cByl4O8xOnluMBc22xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073584;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=P0Y7XYHluZOCpz9LGdqLkRiTGTNPw/fsD13CsiR6j8M=;
	b=fZ57M+G3jlP4CiGUivmnrho3glQxNDqRWSOwynGA7hsXe0ue3EoFzQndftV11CSI4rD7
	 DNxyfsJ1rE35rxMjPAjcVQV94eRwmJ541vox02dlhyu9n08jG4NNaDe8LQHFCMNDlkTns
	 nKWJ17JZfhhcaJ+HDhjgHFrq5QKbVljzctAZNcQmNPjDhLxx86bgxONganJYmlCdeivVx
	 9Q1ptEi6aF4x9Uc0D/KU09ArSOBFn32CSX+GaA9Mbt0UeWLDAvLcjS8P4QiHSbl+zjeBr
	 YizOsahFsPE+iCmTwOuzQsGeMEWOthBQKun70Y8TeUnD54/+5rvJIeLbRXMkw3s1FHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JYYtxqcm;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CF1606A32E;
	Sat, 12 Dec 2026 11:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54CF1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JYYtxqcm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=P0
	Y7XYHluZOCpz9LGdqLkRiTGTNPw/fsD13CsiR6j8M=; b=JYYtxqcmGKYu0DD754
	9cUCTrK9DgSStmGlc43ey350BQLK0AHWKXNcwX3hE7FaGVl7R/92ZD3P7r+4TVCA
	82vnPXdc9kGiRjJJEDyhJj3ebAlKGoQQWL4DkTsQ46fCqONRixPpNFVh3a4cN+Og
	mfPmvFEQpW4QPP2TfvBwzcc3I=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBn6pWNKh1rgNGvLQ--.5315S2;
	Sat, 12 Dec 2026 19:05:50 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Nilesh Javali <njavali@marvell.com>,
	Manish Rangankar <mrangankar@marvell.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4] scsi: qla4xxx: guard and synchronize fw_ddb_index during session teardown
Date: Sat, 12 Dec 2026 19:05:48 +0800
Message-ID: <20261212110548.83291-1-zihengw03@163.com>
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
X-CM-TRANSID:PygvCgBn6pWNKh1rgNGvLQ--.5315S2
X-Coremail-Antispam: 1Uf129KBjvAXoWfur43uw43uFy7GFW7CFyDKFg_yoW5JFy5Ao
	W7J3ZxJ3y8G3WUXw4kKF1kXFWrta98X395Gr4kZrZxWFsrZFW3AFZ2kw15GasxtF10qFsr
	ArW2y390qryIvr15n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU64rWDUUUU
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7g-PIGsdKo9PFQAA3H

qla4xxx_setup_flash_ddb_entry() initializes ddb_entry->fw_ddb_index to
INVALID_ENTRY (0xFFFF).  If qla4xxx_sysfs_ddb_logout_sid() or
qla4xxx_session_destroy() runs on a session that never obtained a valid
firmware DDB index, passing fw_ddb_index == 0xFFFF to
qla4xxx_session_logout_ddb(), qla4xxx_clear_ddb_entry(),
qla4xxx_free_ddb(), and clear_bit(ddb_entry->fw_ddb_index,
ha->ddb_idx_map) sends invalid mailbox commands and writes out of bounds
past both ha->fw_ddb_index_map[MAX_DDB_ENTRIES] and ha->ddb_idx_map.

Additionally, qla4xxx_login_flash_ddb() (invoked both from ha->dpc_work
and directly from qla4xxx_probe_adapter()) allocates and publishes
ddb_entry->fw_ddb_index without checking DF_DISABLE_RELOGIN or
serializing with session teardown; qla4xxx_session_create() publishes
ha->fw_ddb_index_map[] and ha->tot_ddbs without ha->hardware_lock (and
leaks the reserved index if iscsi_session_setup() fails, just as
qla4xxx_get_ddb_index() leaks the bit on non-COMMAND_ERROR mailbox
failures); qla4xxx_destroy_fw_ddb_session() and
qla4xxx_sysfs_ddb_logout() look up ha->fw_ddb_index_map[] without
ha->hardware_lock or a session reference (and adapter removal misses
unlogged FLASH_DDB sessions and does not serialize with concurrent
teardown or AENs); qla4xxx_process_ddb_changed() accesses
ha->fw_ddb_index_map[] and invokes ddb_entry->ddb_change() without
locking or refcounting while both AEN paths clear ha->ddb_idx_map[]
asynchronously; and qla4xxx_sysfs_ddb_logout_sid() calls
clear_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags) after
iscsi_session_teardown(), writing to freed memory.

Fix these issues by:
- Adding a per-DDB login_mutex and torn_down flag initialized on session
  setup and held across qla4xxx_login_flash_ddb(),
  qla4xxx_process_ddb_changed() callbacks, qla4xxx_sysfs_ddb_logout()
  matching/teardown, and all three session teardown paths
  (qla4xxx_session_destroy(), qla4xxx_sysfs_ddb_logout_sid(), and
  qla4xxx_destroy_fw_ddb_session()).  Pinning cls_sess with
  get_device(&cls_sess->dev) across login_mutex enforces single-owner
  teardown, prevents double teardown or premature adapter removal while
  another teardown is in progress, and synchronizes both DPC-queued and
  direct probe-time logins without flushing adapter-wide ha->dpc_work
  under rx_queue_mutex.
- Iterating all host sessions via iscsi_host_for_each_session() in
  qla4xxx_destroy_fw_ddb_session() so unlogged (INVALID_ENTRY) FLASH_DDB
  sessions are also torn down cleanly on adapter removal, and guarding
  ddb_entry->conn / ddb_entry->conn->ep before iscsi_destroy_endpoint().
- Publishing ddb_entry->fw_ddb_index, ddb_entry->sess->target_id,
  ha->fw_ddb_index_map[], and ha->tot_ddbs under ha->hardware_lock in
  qla4xxx_login_flash_ddb() and qla4xxx_session_create(), and protecting
  map lookups with ha->hardware_lock + get_device() in
  qla4xxx_process_ddb_changed() and qla4xxx_sysfs_ddb_logout().
- Skipping firmware mailbox commands when fw_ddb_index >= MAX_DDB_ENTRIES,
  removing asynchronous AEN clear_bit() calls from qla4xxx_ddb_change()
  and qla4xxx_process_ddb_changed(), and releasing ha->ddb_idx_map bits
  solely on owner error/teardown paths (including qla4xxx_get_ddb_index()
  non-COMMAND_ERROR failure and qla4xxx_session_create() setup failure).
- Removing the post-teardown clear_bit(DF_DISABLE_RELOGIN, ...) UAF
  write in qla4xxx_sysfs_ddb_logout_sid().

Found by LLM-assisted static analysis. Compile-tested on x86_64 with
W=1; no QLogic ISP4xxx/ISP8xxx hardware available for runtime testing.

Fixes: 13483730a13b ("[SCSI] qla4xxx: fix flash/ddb support")
Fixes: 99c6a33b47c8 ("[SCSI] qla4xxx: Allow removal of failed session using logout.")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v4:
- Drop the NULL-lookup clear_bit(fw_ddb_index, ha->ddb_idx_map) in
  qla4xxx_process_ddb_changed() so a stale DDB_DS_NO_CONNECTION_ACTIVE
  AEN cannot clear a newly reserved bit; release the bit on
  qla4xxx_get_ddb_index() non-COMMAND_ERROR failures and
  qla4xxx_session_create() setup failures so every owner releases its
  own bit.
- Protect ha->fw_ddb_index_map[], ha->tot_ddbs, and target_id
  publication with ha->hardware_lock; guard qla4xxx_sysfs_ddb_logout()
  with ha->hardware_lock + get_device(&cls_sess->dev) + login_mutex
  and read ddb_entry->fw_ddb_index under login_mutex.
- Hold ddb_entry->login_mutex (with get_device(&cls_sess->dev) and a
  per-DDB torn_down flag) across all three teardown paths to enforce
  single-owner teardown without premature adapter free, iterate all
  sessions via iscsi_host_for_each_session() in
  qla4xxx_destroy_fw_ddb_session(), and guard ddb_entry->conn / ep
  before iscsi_destroy_endpoint().
- v3: https://lore.kernel.org/r/20261212084754.58853-1-zihengw03@163.com
- v2: https://lore.kernel.org/r/20261209100351.204443-1-zihengw03@163.com
- v1: https://lore.kernel.org/r/20261206075110.91357-1-zihengw03@163.com
 drivers/scsi/qla4xxx/ql4_def.h  |   2 +
 drivers/scsi/qla4xxx/ql4_init.c |  50 +++++---
 drivers/scsi/qla4xxx/ql4_os.c   | 212 ++++++++++++++++++++++++--------
 3 files changed, 201 insertions(+), 63 deletions(-)

diff --git a/drivers/scsi/qla4xxx/ql4_def.h b/drivers/scsi/qla4xxx/ql4_def.h
index 5e683ba49..fd32743df 100644
--- a/drivers/scsi/qla4xxx/ql4_def.h
+++ b/drivers/scsi/qla4xxx/ql4_def.h
@@ -296,6 +296,8 @@ struct ddb_entry {
 	struct iscsi_cls_session *sess;
 	struct iscsi_cls_conn *conn;
 
+	struct mutex login_mutex;	/* serialize DDB login, AEN & teardown */
+	bool torn_down;
 	uint16_t fw_ddb_index;	/* DDB firmware index */
 	uint32_t fw_ddb_device_state; /* F/W Device State  -- see ql4_fw.h */
 	uint16_t ddb_type;
diff --git a/drivers/scsi/qla4xxx/ql4_init.c b/drivers/scsi/qla4xxx/ql4_init.c
index 301bc09c8..7f896c738 100644
--- a/drivers/scsi/qla4xxx/ql4_init.c
+++ b/drivers/scsi/qla4xxx/ql4_init.c
@@ -1043,7 +1043,6 @@ int qla4xxx_ddb_change(struct scsi_qla_host *ha, uint32_t fw_ddb_index,
 			status = QLA_SUCCESS;
 			break;
 		case DDB_DS_NO_CONNECTION_ACTIVE:
-			clear_bit(fw_ddb_index, ha->ddb_idx_map);
 			status = QLA_SUCCESS;
 			break;
 		}
@@ -1169,25 +1168,35 @@ int qla4xxx_process_ddb_changed(struct scsi_qla_host *ha,
 				uint32_t state, uint32_t conn_err)
 {
 	struct ddb_entry *ddb_entry;
+	struct iscsi_cls_session *cls_sess;
+	unsigned long flags;
 
 	/* check for out of range index */
 	if (fw_ddb_index >= MAX_DDB_ENTRIES)
 		goto exit_ddb_event;
 
-	/* Get the corresponging ddb entry */
+	/* Get the corresponding ddb entry */
+	spin_lock_irqsave(&ha->hardware_lock, flags);
 	ddb_entry = qla4xxx_lookup_ddb_by_fw_index(ha, fw_ddb_index);
 	/* Device does not currently exist in our database. */
 	if (ddb_entry == NULL) {
+		spin_unlock_irqrestore(&ha->hardware_lock, flags);
+
 		ql4_printk(KERN_ERR, ha, "%s: No ddb_entry at FW index [%d]\n",
 			   __func__, fw_ddb_index);
-
-		if (state == DDB_DS_NO_CONNECTION_ACTIVE)
-			clear_bit(fw_ddb_index, ha->ddb_idx_map);
-
 		goto exit_ddb_event;
 	}
+	cls_sess = ddb_entry->sess;
+	get_device(&cls_sess->dev);
+	spin_unlock_irqrestore(&ha->hardware_lock, flags);
 
-	ddb_entry->ddb_change(ha, fw_ddb_index, ddb_entry, state);
+	mutex_lock(&ddb_entry->login_mutex);
+	if (!ddb_entry->torn_down &&
+	    ddb_entry->fw_ddb_index == fw_ddb_index &&
+	    !test_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags))
+		ddb_entry->ddb_change(ha, fw_ddb_index, ddb_entry, state);
+	mutex_unlock(&ddb_entry->login_mutex);
+	put_device(&cls_sess->dev);
 
 exit_ddb_event:
 	return QLA_ERROR;
@@ -1208,6 +1217,8 @@ void qla4xxx_login_flash_ddb(struct iscsi_cls_session *cls_session)
 	struct dev_db_entry *fw_ddb_entry = NULL;
 	dma_addr_t fw_ddb_dma;
 	uint32_t mbx_sts = 0;
+	unsigned long flags;
+	u16 ddb_index;
 	int ret;
 
 	sess = cls_session->dd_data;
@@ -1220,9 +1231,15 @@ void qla4xxx_login_flash_ddb(struct iscsi_cls_session *cls_session)
 	if (ddb_entry->ddb_type != FLASH_DDB) {
 		DEBUG2(ql4_printk(KERN_INFO, ha,
 				  "Skipping login to non FLASH DB"));
-		goto exit_login;
+		return;
 	}
 
+	mutex_lock(&ddb_entry->login_mutex);
+
+	if (ddb_entry->torn_down ||
+	    test_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags))
+		goto exit_login;
+
 	fw_ddb_entry = dma_pool_alloc(ha->fw_ddb_dma_pool, GFP_KERNEL,
 				      &fw_ddb_dma);
 	if (fw_ddb_entry == NULL) {
@@ -1230,20 +1247,24 @@ void qla4xxx_login_flash_ddb(struct iscsi_cls_session *cls_session)
 		goto exit_login;
 	}
 
-	if (ddb_entry->fw_ddb_index == INVALID_ENTRY) {
-		ret = qla4xxx_get_ddb_index(ha, &ddb_entry->fw_ddb_index);
+	ddb_index = ddb_entry->fw_ddb_index;
+	if (ddb_index == INVALID_ENTRY) {
+		ret = qla4xxx_get_ddb_index(ha, &ddb_index);
 		if (ret == QLA_ERROR)
 			goto exit_login;
 
-		ha->fw_ddb_index_map[ddb_entry->fw_ddb_index] = ddb_entry;
+		spin_lock_irqsave(&ha->hardware_lock, flags);
+		ddb_entry->fw_ddb_index = ddb_index;
+		ddb_entry->sess->target_id = ddb_index;
+		ha->fw_ddb_index_map[ddb_index] = ddb_entry;
 		ha->tot_ddbs++;
+		spin_unlock_irqrestore(&ha->hardware_lock, flags);
 	}
 
 	memcpy(fw_ddb_entry, &ddb_entry->fw_ddb_entry,
 	       sizeof(struct dev_db_entry));
-	ddb_entry->sess->target_id = ddb_entry->fw_ddb_index;
 
-	ret = qla4xxx_set_ddb_entry(ha, ddb_entry->fw_ddb_index,
+	ret = qla4xxx_set_ddb_entry(ha, ddb_index,
 				    fw_ddb_dma, &mbx_sts);
 	if (ret == QLA_ERROR) {
 		DEBUG2(ql4_printk(KERN_ERR, ha, "Set DDB failed\n"));
@@ -1251,7 +1272,7 @@ void qla4xxx_login_flash_ddb(struct iscsi_cls_session *cls_session)
 	}
 
 	ddb_entry->fw_ddb_device_state = DDB_DS_LOGIN_IN_PROCESS;
-	ret = qla4xxx_conn_open(ha, ddb_entry->fw_ddb_index);
+	ret = qla4xxx_conn_open(ha, ddb_index);
 	if (ret == QLA_ERROR) {
 		ql4_printk(KERN_ERR, ha, "%s: Login failed: %s\n", __func__,
 			   sess->targetname);
@@ -1261,5 +1282,6 @@ void qla4xxx_login_flash_ddb(struct iscsi_cls_session *cls_session)
 exit_login:
 	if (fw_ddb_entry)
 		dma_pool_free(ha->fw_ddb_dma_pool, fw_ddb_entry, fw_ddb_dma);
+	mutex_unlock(&ddb_entry->login_mutex);
 }
 
diff --git a/drivers/scsi/qla4xxx/ql4_os.c b/drivers/scsi/qla4xxx/ql4_os.c
index c9d9fc7c8..c2e3675b9 100644
--- a/drivers/scsi/qla4xxx/ql4_os.c
+++ b/drivers/scsi/qla4xxx/ql4_os.c
@@ -183,6 +183,12 @@ static int qla4xxx_sysfs_ddb_login(struct iscsi_bus_flash_session *fnode_sess,
 				   struct iscsi_bus_flash_conn *fnode_conn);
 static int qla4xxx_sysfs_ddb_logout(struct iscsi_bus_flash_session *fnode_sess,
 				    struct iscsi_bus_flash_conn *fnode_conn);
+/**
+ * qla4xxx_sysfs_ddb_logout_sid - Logout session for the specified target
+ * @cls_sess: pointer to session to be logged out
+ *
+ * This performs session log out from the specified target
+ **/
 static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess);
 
 static struct qla4_8xxx_legacy_intr_set legacy_intr[] =
@@ -2971,8 +2977,10 @@ int qla4xxx_get_ddb_index(struct scsi_qla_host *ha, uint16_t *ddb_index)
 				   tmp_ddb_index);
 			goto get_ddb_index;
 		}
+		clear_bit(tmp_ddb_index, ha->ddb_idx_map);
 		DEBUG2(ql4_printk(KERN_INFO, ha,
 				  "Free FW DDB not available\n"));
+		goto exit_get_ddb_index;
 	}
 
 	*ddb_index = tmp_ddb_index;
@@ -3095,6 +3103,7 @@ qla4xxx_session_create(struct iscsi_endpoint *ep,
 	struct scsi_qla_host *ha;
 	struct qla_endpoint *qla_ep;
 	struct ddb_entry *ddb_entry;
+	unsigned long flags;
 	uint16_t ddb_index;
 	struct iscsi_session *sess;
 	int ret;
@@ -3117,11 +3126,15 @@ qla4xxx_session_create(struct iscsi_endpoint *ep,
 				       cmds_max, sizeof(struct ddb_entry),
 				       sizeof(struct ql4_task_data),
 				       initial_cmdsn, ddb_index);
-	if (!cls_sess)
+	if (!cls_sess) {
+		qla4xxx_clear_ddb_entry(ha, ddb_index);
+		clear_bit(ddb_index, ha->ddb_idx_map);
 		return NULL;
+	}
 
 	sess = cls_sess->dd_data;
 	ddb_entry = sess->dd_data;
+	mutex_init(&ddb_entry->login_mutex);
 	ddb_entry->fw_ddb_index = ddb_index;
 	ddb_entry->fw_ddb_device_state = DDB_DS_NO_CONNECTION_ACTIVE;
 	ddb_entry->ha = ha;
@@ -3130,8 +3143,11 @@ qla4xxx_session_create(struct iscsi_endpoint *ep,
 	ddb_entry->ddb_change = qla4xxx_ddb_change;
 	clear_bit(DDB_CONN_CLOSE_FAILURE, &ddb_entry->flags);
 	cls_sess->recovery_tmo = ql4xsess_recovery_tmo;
+
+	spin_lock_irqsave(&ha->hardware_lock, flags);
 	ha->fw_ddb_index_map[ddb_entry->fw_ddb_index] = ddb_entry;
 	ha->tot_ddbs++;
+	spin_unlock_irqrestore(&ha->hardware_lock, flags);
 
 	return cls_sess;
 }
@@ -3145,6 +3161,7 @@ static void qla4xxx_session_destroy(struct iscsi_cls_session *cls_sess)
 	struct dev_db_entry *fw_ddb_entry = NULL;
 	dma_addr_t fw_ddb_entry_dma;
 	uint32_t ddb_state;
+	uint16_t fw_ddb_index;
 	int ret;
 
 	sess = cls_sess->dd_data;
@@ -3153,6 +3170,21 @@ static void qla4xxx_session_destroy(struct iscsi_cls_session *cls_sess)
 	DEBUG2(ql4_printk(KERN_INFO, ha, "%s: host: %ld\n", __func__,
 			  ha->host_no));
 
+	get_device(&cls_sess->dev);
+	set_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags);
+
+	mutex_lock(&ddb_entry->login_mutex);
+	if (ddb_entry->torn_down) {
+		mutex_unlock(&ddb_entry->login_mutex);
+		put_device(&cls_sess->dev);
+		return;
+	}
+	ddb_entry->torn_down = true;
+
+	fw_ddb_index = ddb_entry->fw_ddb_index;
+	if (fw_ddb_index >= MAX_DDB_ENTRIES)
+		goto destroy_session;
+
 	fw_ddb_entry = dma_alloc_coherent(&ha->pdev->dev, sizeof(*fw_ddb_entry),
 					  &fw_ddb_entry_dma, GFP_KERNEL);
 	if (!fw_ddb_entry) {
@@ -3163,7 +3195,7 @@ static void qla4xxx_session_destroy(struct iscsi_cls_session *cls_sess)
 
 	wtime = jiffies + (HZ * LOGOUT_TOV);
 	do {
-		ret = qla4xxx_get_fwddb_entry(ha, ddb_entry->fw_ddb_index,
+		ret = qla4xxx_get_fwddb_entry(ha, fw_ddb_index,
 					      fw_ddb_entry, fw_ddb_entry_dma,
 					      NULL, NULL, &ddb_state, NULL,
 					      NULL, NULL);
@@ -3178,14 +3210,21 @@ static void qla4xxx_session_destroy(struct iscsi_cls_session *cls_sess)
 	} while ((time_after(wtime, jiffies)));
 
 destroy_session:
-	qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
-	if (test_and_clear_bit(DDB_CONN_CLOSE_FAILURE, &ddb_entry->flags))
-		clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
+	if (fw_ddb_index < MAX_DDB_ENTRIES)
+		qla4xxx_clear_ddb_entry(ha, fw_ddb_index);
+
 	spin_lock_irqsave(&ha->hardware_lock, flags);
-	qla4xxx_free_ddb(ha, ddb_entry);
+	if (fw_ddb_index < MAX_DDB_ENTRIES) {
+		qla4xxx_free_ddb(ha, ddb_entry);
+		clear_bit(fw_ddb_index, ha->ddb_idx_map);
+		clear_bit(DDB_CONN_CLOSE_FAILURE, &ddb_entry->flags);
+		ddb_entry->fw_ddb_index = INVALID_ENTRY;
+	}
 	spin_unlock_irqrestore(&ha->hardware_lock, flags);
 
 	iscsi_session_teardown(cls_sess);
+	mutex_unlock(&ddb_entry->login_mutex);
+	put_device(&cls_sess->dev);
 
 	if (fw_ddb_entry)
 		dma_free_coherent(&ha->pdev->dev, sizeof(*fw_ddb_entry),
@@ -6934,6 +6973,7 @@ static int qla4xxx_sess_conn_setup(struct scsi_qla_host *ha,
 	module_put(qla4xxx_iscsi_transport.owner);
 	sess = cls_sess->dd_data;
 	ddb_entry = sess->dd_data;
+	mutex_init(&ddb_entry->login_mutex);
 	ddb_entry->sess = cls_sess;
 
 	cls_sess->recovery_tmo = ql4xsess_recovery_tmo;
@@ -7612,22 +7652,17 @@ static int qla4xxx_sysfs_ddb_login(struct iscsi_bus_flash_session *fnode_sess,
 	return ret;
 }
 
-/**
- * qla4xxx_sysfs_ddb_logout_sid - Logout session for the specified target
- * @cls_sess: pointer to session to be logged out
- *
- * This performs session log out from the specified target
- **/
-static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
+static int __qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 {
 	struct iscsi_session *sess;
-	struct ddb_entry *ddb_entry = NULL;
+	struct ddb_entry *ddb_entry;
 	struct scsi_qla_host *ha;
 	struct dev_db_entry *fw_ddb_entry = NULL;
 	dma_addr_t fw_ddb_entry_dma;
-	unsigned long flags;
-	unsigned long wtime;
+	unsigned long flags, wtime;
 	uint32_t ddb_state;
+	uint16_t fw_ddb_index;
+	bool relogin_disabled;
 	int options;
 	int ret = 0;
 
@@ -7635,6 +7670,8 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	ddb_entry = sess->dd_data;
 	ha = ddb_entry->ha;
 
+	lockdep_assert_held(&ddb_entry->login_mutex);
+
 	if (ddb_entry->ddb_type != FLASH_DDB) {
 		ql4_printk(KERN_ERR, ha, "%s: Not a flash node session\n",
 			   __func__);
@@ -7650,6 +7687,11 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 		goto exit_ddb_logout;
 	}
 
+	if (ddb_entry->torn_down) {
+		ret = -EBUSY;
+		goto exit_ddb_logout;
+	}
+
 	fw_ddb_entry = dma_alloc_coherent(&ha->pdev->dev, sizeof(*fw_ddb_entry),
 					  &fw_ddb_entry_dma, GFP_KERNEL);
 	if (!fw_ddb_entry) {
@@ -7659,10 +7701,18 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 		goto exit_ddb_logout;
 	}
 
-	if (test_and_set_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags))
+	relogin_disabled = test_and_set_bit(DF_DISABLE_RELOGIN,
+					    &ddb_entry->flags);
+	ddb_entry->torn_down = true;
+
+	fw_ddb_index = ddb_entry->fw_ddb_index;
+	if (fw_ddb_index >= MAX_DDB_ENTRIES)
+		goto ddb_logout_clr_sess;
+
+	if (relogin_disabled)
 		goto ddb_logout_init;
 
-	ret = qla4xxx_get_fwddb_entry(ha, ddb_entry->fw_ddb_index,
+	ret = qla4xxx_get_fwddb_entry(ha, fw_ddb_index,
 				      fw_ddb_entry, fw_ddb_entry_dma,
 				      NULL, NULL, &ddb_state, NULL,
 				      NULL, NULL);
@@ -7693,7 +7743,7 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	memset(fw_ddb_entry, 0, sizeof(*fw_ddb_entry));
 	wtime = jiffies + (HZ * LOGOUT_TOV);
 	do {
-		ret = qla4xxx_get_fwddb_entry(ha, ddb_entry->fw_ddb_index,
+		ret = qla4xxx_get_fwddb_entry(ha, fw_ddb_index,
 					      fw_ddb_entry, fw_ddb_entry_dma,
 					      NULL, NULL, &ddb_state, NULL,
 					      NULL, NULL);
@@ -7708,7 +7758,8 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	} while ((time_after(wtime, jiffies)));
 
 ddb_logout_clr_sess:
-	qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
+	if (fw_ddb_index < MAX_DDB_ENTRIES)
+		qla4xxx_clear_ddb_entry(ha, fw_ddb_index);
 	/*
 	 * we have decremented the reference count of the driver
 	 * when we setup the session to have the driver unload
@@ -7716,16 +7767,18 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	 * session
 	 **/
 	try_module_get(qla4xxx_iscsi_transport.owner);
-	iscsi_destroy_endpoint(ddb_entry->conn->ep);
+	if (ddb_entry->conn && ddb_entry->conn->ep)
+		iscsi_destroy_endpoint(ddb_entry->conn->ep);
 
 	spin_lock_irqsave(&ha->hardware_lock, flags);
-	qla4xxx_free_ddb(ha, ddb_entry);
-	clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
+	if (fw_ddb_index < MAX_DDB_ENTRIES) {
+		qla4xxx_free_ddb(ha, ddb_entry);
+		clear_bit(fw_ddb_index, ha->ddb_idx_map);
+		ddb_entry->fw_ddb_index = INVALID_ENTRY;
+	}
 	spin_unlock_irqrestore(&ha->hardware_lock, flags);
 
-	iscsi_session_teardown(ddb_entry->sess);
-
-	clear_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags);
+	iscsi_session_teardown(cls_sess);
 	ret = QLA_SUCCESS;
 
 exit_ddb_logout:
@@ -7735,6 +7788,21 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	return ret;
 }
 
+static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
+{
+	struct iscsi_session *sess = cls_sess->dd_data;
+	struct ddb_entry *ddb_entry = sess->dd_data;
+	int ret;
+
+	get_device(&cls_sess->dev);
+	mutex_lock(&ddb_entry->login_mutex);
+	ret = __qla4xxx_sysfs_ddb_logout_sid(cls_sess);
+	mutex_unlock(&ddb_entry->login_mutex);
+	put_device(&cls_sess->dev);
+
+	return ret;
+}
+
 /**
  * qla4xxx_sysfs_ddb_logout - Logout from the specified target
  * @fnode_sess: pointer to session attrs of flash ddb entry
@@ -7812,19 +7880,35 @@ static int qla4xxx_sysfs_ddb_logout(struct iscsi_bus_flash_session *fnode_sess,
 	COPY_ISID(flash_tddb->isid, fnode_sess->isid);
 
 	for (idx = 0; idx < MAX_DDB_ENTRIES; idx++) {
+		struct iscsi_cls_session *cls_sess;
+		unsigned long flags;
+
+		spin_lock_irqsave(&ha->hardware_lock, flags);
 		ddb_entry = qla4xxx_lookup_ddb_by_fw_index(ha, idx);
-		if (ddb_entry == NULL)
+		if (!ddb_entry || ddb_entry->ddb_type != FLASH_DDB) {
+			spin_unlock_irqrestore(&ha->hardware_lock, flags);
 			continue;
+		}
+		cls_sess = ddb_entry->sess;
+		get_device(&cls_sess->dev);
+		spin_unlock_irqrestore(&ha->hardware_lock, flags);
 
-		if (ddb_entry->ddb_type != FLASH_DDB)
+		mutex_lock(&ddb_entry->login_mutex);
+		if (ddb_entry->torn_down ||
+		    ddb_entry->fw_ddb_index >= MAX_DDB_ENTRIES) {
+			mutex_unlock(&ddb_entry->login_mutex);
+			put_device(&cls_sess->dev);
 			continue;
+		}
+		index = ddb_entry->fw_ddb_index;
 
-		index = ddb_entry->sess->target_id;
 		status = qla4xxx_get_fwddb_entry(ha, index, fw_ddb_entry,
 						 fw_ddb_dma, NULL, &next_idx,
 						 &state, &conn_err, NULL,
 						 &conn_id);
 		if (status == QLA_ERROR) {
+			mutex_unlock(&ddb_entry->login_mutex);
+			put_device(&cls_sess->dev);
 			ret = -ENOMEM;
 			break;
 		}
@@ -7834,9 +7918,13 @@ static int qla4xxx_sysfs_ddb_logout(struct iscsi_bus_flash_session *fnode_sess,
 		status = qla4xxx_compare_tuple_ddb(ha, flash_tddb, tmp_tddb,
 						   true);
 		if (status == QLA_SUCCESS) {
-			ret = qla4xxx_sysfs_ddb_logout_sid(ddb_entry->sess);
+			ret = __qla4xxx_sysfs_ddb_logout_sid(cls_sess);
+			mutex_unlock(&ddb_entry->login_mutex);
+			put_device(&cls_sess->dev);
 			break;
 		}
+		mutex_unlock(&ddb_entry->login_mutex);
+		put_device(&cls_sess->dev);
 	}
 
 	if (idx == MAX_DDB_ENTRIES)
@@ -8980,30 +9068,56 @@ static void qla4xxx_destroy_ddb(struct scsi_qla_host *ha,
 	qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
 }
 
-static void qla4xxx_destroy_fw_ddb_session(struct scsi_qla_host *ha)
+static void qla4xxx_destroy_fw_ddb_sess(struct iscsi_cls_session *cls_sess)
 {
-	struct ddb_entry *ddb_entry;
-	int idx;
+	struct iscsi_session *sess = cls_sess->dd_data;
+	struct ddb_entry *ddb_entry = sess->dd_data;
+	struct scsi_qla_host *ha = ddb_entry->ha;
+	unsigned long flags;
+	uint16_t fw_ddb_index;
 
-	for (idx = 0; idx < MAX_DDB_ENTRIES; idx++) {
+	if (ddb_entry->ddb_type != FLASH_DDB)
+		return;
 
-		ddb_entry = qla4xxx_lookup_ddb_by_fw_index(ha, idx);
-		if ((ddb_entry != NULL) &&
-		    (ddb_entry->ddb_type == FLASH_DDB)) {
+	get_device(&cls_sess->dev);
+	set_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags);
 
-			qla4xxx_destroy_ddb(ha, ddb_entry);
-			/*
-			 * we have decremented the reference count of the driver
-			 * when we setup the session to have the driver unload
-			 * to be seamless without actually destroying the
-			 * session
-			 **/
-			try_module_get(qla4xxx_iscsi_transport.owner);
-			iscsi_destroy_endpoint(ddb_entry->conn->ep);
-			qla4xxx_free_ddb(ha, ddb_entry);
-			iscsi_session_teardown(ddb_entry->sess);
-		}
+	mutex_lock(&ddb_entry->login_mutex);
+	if (ddb_entry->torn_down)
+		goto exit_unlock;
+	ddb_entry->torn_down = true;
+
+	fw_ddb_index = ddb_entry->fw_ddb_index;
+	if (fw_ddb_index < MAX_DDB_ENTRIES)
+		qla4xxx_destroy_ddb(ha, ddb_entry);
+	/*
+	 * we have decremented the reference count of the driver
+	 * when we setup the session to have the driver unload
+	 * to be seamless without actually destroying the
+	 * session
+	 **/
+	try_module_get(qla4xxx_iscsi_transport.owner);
+	if (ddb_entry->conn && ddb_entry->conn->ep)
+		iscsi_destroy_endpoint(ddb_entry->conn->ep);
+
+	spin_lock_irqsave(&ha->hardware_lock, flags);
+	if (fw_ddb_index < MAX_DDB_ENTRIES) {
+		qla4xxx_free_ddb(ha, ddb_entry);
+		clear_bit(fw_ddb_index, ha->ddb_idx_map);
+		ddb_entry->fw_ddb_index = INVALID_ENTRY;
 	}
+	spin_unlock_irqrestore(&ha->hardware_lock, flags);
+
+	iscsi_session_teardown(cls_sess);
+
+exit_unlock:
+	mutex_unlock(&ddb_entry->login_mutex);
+	put_device(&cls_sess->dev);
+}
+
+static void qla4xxx_destroy_fw_ddb_session(struct scsi_qla_host *ha)
+{
+	iscsi_host_for_each_session(ha->host, qla4xxx_destroy_fw_ddb_sess);
 }
 /**
  * qla4xxx_remove_adapter - callback function to remove adapter.

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

