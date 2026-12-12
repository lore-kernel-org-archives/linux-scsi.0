Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065311;
	b=bv79/VgHSA1rAYzPklGV5xlDggs7Fs6Z1PjUZTQOg0pvMyiRQLrJM7Cfa3OZKCMiIYYO
	 Xi/FYHH71Dz5AOoxzw2ERBsYT42uEXsvGY7Y2OH3nHeoMnDFp5JnKOqGTnUw3H5sJb8W+
	 tXeSlzhGftUtqEgjtJMI07Cnb3/7CiRGEZFjk8CKWWnPedqiCEYg05QPUS124X3CA2MbJ
	 qTK+YSRFRIjBa7zcw5yBh659N5HHtl/m+sB5JKBoYon94W11QpdMRXVgOd581GfIb+apf
	 pvJUELDGT2ChMkY3q8o+Xebfr1HPZ4SesLfPhNrsK3gsVEmWk4EpNjaQeHkGNjb1j7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065311;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Fg6KHxbxE2Bt6yAYUJh3qGALBtjAWYnbCLrmFzQGW6I=;
	b=lFnRwA0g9DOHT9/pWNtho4ILRrJQv7hoDrsMFxpKcQ7Tq12Tj86Q3AA9uEqUUGUQjCYB
	 7PUsl3ZPVMfdJaH70FCkWTEs4/caDhqv0NNa86tV6eTciA1ferPavlXMDKHo6SapSrJjT
	 RihvV6b8t8YtGUgIhVZipYuqgucB6VbS0owip3VFYp20I9EOsKdsrg4vye4UyXvjUipgN
	 sY6TCt2qZ7Qe924aiWzn8MB80SwCUnF7dXp//+iyjDtY1o9ijfre+U6MKGo1sv/kqOJZA
	 V3ENp0r8ctmTNotnqx/pQlMFHaOIQ9fFBB1ZIPJVQJFtbqsT0QSajdZ0Kf92tRpYL4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OcxbIzOw;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9101D606A689;
	Sat, 12 Dec 2026 08:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9101D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OcxbIzOw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Fg
	6KHxbxE2Bt6yAYUJh3qGALBtjAWYnbCLrmFzQGW6I=; b=OcxbIzOww0m+3BpeE0
	QyEwLf8LFJCaZ1MengL0Y/fkYoPPN5pL0NyqitLSEF7ldRR2wgkVHUiR1YYDXR2/
	HRdlX8ioqCw1ruc4jishssc7547WyXOlnLO9gujO+sdjVfNDaliNdIH36cmNRbDh
	b5FQg9VNZETIXPOH0BD1l9CJI=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3nyg6Ch1rinKxOA--.64034S2;
	Sat, 12 Dec 2026 16:47:56 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Nilesh Javali <njavali@marvell.com>,
	Manish Rangankar <mrangankar@marvell.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] scsi: qla4xxx: guard and synchronize fw_ddb_index during session teardown
Date: Sat, 12 Dec 2026 16:47:54 +0800
Message-ID: <20261212084754.58853-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3nyg6Ch1rinKxOA--.64034S2
X-Coremail-Antispam: 1Uf129KBjvAXoW3uw17WF4fWr48ZF1DWr4fAFb_yoW8Wr1rXo
	W7G3W3Xay8G3WUJw4kKF1kJFWrta98J393CF4kZrZxWF47ZFWayas2yw13uasIqF10vFsr
	Ary7t390qryIyr1Un29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU6v38DUUUU
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7h2zBGsdCj1OoQAA3q

qla4xxx_setup_flash_ddb_entry() initializes ddb_entry->fw_ddb_index to
INVALID_ENTRY (0xFFFF).  If qla4xxx_sysfs_ddb_logout_sid() or
qla4xxx_session_destroy() runs on a session that never obtained a valid
firmware DDB index, passing fw_ddb_index == 0xFFFF to
qla4xxx_get_fwddb_entry(), qla4xxx_session_logout_ddb(),
qla4xxx_clear_ddb_entry(), qla4xxx_free_ddb(), and
clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map) sends invalid
mailbox commands and writes out of bounds past both
ha->fw_ddb_index_map[MAX_DDB_ENTRIES] and ha->ddb_idx_map.

Additionally, qla4xxx_login_flash_ddb() (invoked both from ha->dpc_work
and directly from qla4xxx_probe_adapter()) allocates and publishes
ddb_entry->fw_ddb_index without checking DF_DISABLE_RELOGIN or
serializing with session teardown, while qla4xxx_process_ddb_changed()
looks up ha->fw_ddb_index_map[], clears ha->ddb_idx_map[] on NULL, and
invokes ddb_entry->ddb_change() (which also clears ha->ddb_idx_map[]
while the mapping is still live) without holding ha->hardware_lock or
taking a session reference.  Finally, qla4xxx_sysfs_ddb_logout_sid()
calls clear_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags) after
iscsi_session_teardown(ddb_entry->sess), writing to freed memory.

Fix these issues by:
- Adding a per-DDB login_mutex initialized on session setup and held
  across qla4xxx_login_flash_ddb().  Checking DF_DISABLE_RELOGIN under
  login_mutex ensures no new index is allocated or published once
  teardown starts, and waiting on login_mutex in teardown synchronizes
  with both DPC-queued and direct probe-time login calls without
  flushing adapter-wide ha->dpc_work under rx_queue_mutex.
- Publishing ddb_entry->fw_ddb_index, ha->fw_ddb_index_map[], and
  ha->tot_ddbs under ha->hardware_lock inside qla4xxx_login_flash_ddb().
- Skipping firmware mailbox commands during teardown when
  fw_ddb_index >= MAX_DDB_ENTRIES, and performing qla4xxx_free_ddb(),
  clear_bit(fw_ddb_index, ha->ddb_idx_map), and fw_ddb_index reset
  atomically under login_mutex and ha->hardware_lock after
  qla4xxx_clear_ddb_entry() (removing premature clear_bit() from
  qla4xxx_ddb_change() so index ownership is always released at
  teardown).
- Taking ha->hardware_lock in qla4xxx_process_ddb_changed() across the
  map lookup, NULL-map clear_bit(), and get_device(&cls_sess->dev), then
  serializing ddb_entry->ddb_change() under login_mutex (rechecking
  fw_ddb_index and DF_DISABLE_RELOGIN) so in-flight AEN callbacks cannot
  race with teardown or index reuse.
- Removing the post-teardown clear_bit(DF_DISABLE_RELOGIN, ...) UAF
  write in qla4xxx_sysfs_ddb_logout_sid().

Found by LLM-assisted static analysis. Compile-tested on x86_64 with
W=1; no QLogic ISP4xxx/ISP8xxx hardware available for runtime testing.

Fixes: 13483730a13b ("[SCSI] qla4xxx: fix flash/ddb support")
Fixes: 99c6a33b47c8 ("[SCSI] qla4xxx: Allow removal of failed session using logout.")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v3:
- Replace flush_work(&ha->dpc_work) and the lockless login rollback path
  with a per-DDB login_mutex held across qla4xxx_login_flash_ddb(),
  qla4xxx_process_ddb_changed() callbacks, and teardown index release.
  This avoids flushing an uninitialized ha->dpc_work during probe,
  avoids stalling global rx_queue_mutex on adapter-wide DPC work, covers
  direct probe-time login calls, and eliminates the v2 rollback AEN race.
- Serialize qla4xxx_process_ddb_changed() with ha->hardware_lock,
  get_device(&cls_sess->dev), and login_mutex; keep qla4xxx_free_ddb(),
  unconditional clear_bit(), and fw_ddb_index = INVALID_ENTRY together
  under login_mutex + ha->hardware_lock after qla4xxx_clear_ddb_entry();
  and drop the premature clear_bit() in qla4xxx_ddb_change().
- v2: https://lore.kernel.org/r/20261209100351.204443-1-zihengw03@163.com
- v1: https://lore.kernel.org/r/20261206075110.91357-1-zihengw03@163.com
 drivers/scsi/qla4xxx/ql4_def.h  |  1 +
 drivers/scsi/qla4xxx/ql4_init.c | 48 ++++++++++++++++------
 drivers/scsi/qla4xxx/ql4_os.c   | 70 +++++++++++++++++++++++++++------
 3 files changed, 93 insertions(+), 26 deletions(-)

diff --git a/drivers/scsi/qla4xxx/ql4_def.h b/drivers/scsi/qla4xxx/ql4_def.h
index 5e683ba49..830c97127 100644
--- a/drivers/scsi/qla4xxx/ql4_def.h
+++ b/drivers/scsi/qla4xxx/ql4_def.h
@@ -296,6 +296,7 @@ struct ddb_entry {
 	struct iscsi_cls_session *sess;
 	struct iscsi_cls_conn *conn;
 
+	struct mutex login_mutex;	/* serialize DDB login, AEN & teardown */
 	uint16_t fw_ddb_index;	/* DDB firmware index */
 	uint32_t fw_ddb_device_state; /* F/W Device State  -- see ql4_fw.h */
 	uint16_t ddb_type;
diff --git a/drivers/scsi/qla4xxx/ql4_init.c b/drivers/scsi/qla4xxx/ql4_init.c
index 301bc09c8..14ea4ed9a 100644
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
@@ -1169,25 +1168,36 @@ int qla4xxx_process_ddb_changed(struct scsi_qla_host *ha,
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
-		ql4_printk(KERN_ERR, ha, "%s: No ddb_entry at FW index [%d]\n",
-			   __func__, fw_ddb_index);
-
 		if (state == DDB_DS_NO_CONNECTION_ACTIVE)
 			clear_bit(fw_ddb_index, ha->ddb_idx_map);
+		spin_unlock_irqrestore(&ha->hardware_lock, flags);
 
+		ql4_printk(KERN_ERR, ha, "%s: No ddb_entry at FW index [%d]\n",
+			   __func__, fw_ddb_index);
 		goto exit_ddb_event;
 	}
+	cls_sess = ddb_entry->sess;
+	get_device(&cls_sess->dev);
+	spin_unlock_irqrestore(&ha->hardware_lock, flags);
 
-	ddb_entry->ddb_change(ha, fw_ddb_index, ddb_entry, state);
+	mutex_lock(&ddb_entry->login_mutex);
+	if (ddb_entry->fw_ddb_index == fw_ddb_index &&
+	    !test_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags))
+		ddb_entry->ddb_change(ha, fw_ddb_index, ddb_entry, state);
+	mutex_unlock(&ddb_entry->login_mutex);
+	put_device(&cls_sess->dev);
 
 exit_ddb_event:
 	return QLA_ERROR;
@@ -1208,6 +1218,8 @@ void qla4xxx_login_flash_ddb(struct iscsi_cls_session *cls_session)
 	struct dev_db_entry *fw_ddb_entry = NULL;
 	dma_addr_t fw_ddb_dma;
 	uint32_t mbx_sts = 0;
+	unsigned long flags;
+	u16 ddb_index;
 	int ret;
 
 	sess = cls_session->dd_data;
@@ -1220,9 +1232,14 @@ void qla4xxx_login_flash_ddb(struct iscsi_cls_session *cls_session)
 	if (ddb_entry->ddb_type != FLASH_DDB) {
 		DEBUG2(ql4_printk(KERN_INFO, ha,
 				  "Skipping login to non FLASH DB"));
-		goto exit_login;
+		return;
 	}
 
+	mutex_lock(&ddb_entry->login_mutex);
+
+	if (test_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags))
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
index c9d9fc7c8..539afdc44 100644
--- a/drivers/scsi/qla4xxx/ql4_os.c
+++ b/drivers/scsi/qla4xxx/ql4_os.c
@@ -3122,6 +3122,7 @@ qla4xxx_session_create(struct iscsi_endpoint *ep,
 
 	sess = cls_sess->dd_data;
 	ddb_entry = sess->dd_data;
+	mutex_init(&ddb_entry->login_mutex);
 	ddb_entry->fw_ddb_index = ddb_index;
 	ddb_entry->fw_ddb_device_state = DDB_DS_NO_CONNECTION_ACTIVE;
 	ddb_entry->ha = ha;
@@ -3145,6 +3146,7 @@ static void qla4xxx_session_destroy(struct iscsi_cls_session *cls_sess)
 	struct dev_db_entry *fw_ddb_entry = NULL;
 	dma_addr_t fw_ddb_entry_dma;
 	uint32_t ddb_state;
+	u16 fw_ddb_index;
 	int ret;
 
 	sess = cls_sess->dd_data;
@@ -3153,6 +3155,18 @@ static void qla4xxx_session_destroy(struct iscsi_cls_session *cls_sess)
 	DEBUG2(ql4_printk(KERN_INFO, ha, "%s: host: %ld\n", __func__,
 			  ha->host_no));
 
+	if (ddb_entry->ddb_type == FLASH_DDB) {
+		set_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags);
+		mutex_lock(&ddb_entry->login_mutex);
+		mutex_unlock(&ddb_entry->login_mutex);
+	}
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
@@ -3163,7 +3177,7 @@ static void qla4xxx_session_destroy(struct iscsi_cls_session *cls_sess)
 
 	wtime = jiffies + (HZ * LOGOUT_TOV);
 	do {
-		ret = qla4xxx_get_fwddb_entry(ha, ddb_entry->fw_ddb_index,
+		ret = qla4xxx_get_fwddb_entry(ha, fw_ddb_index,
 					      fw_ddb_entry, fw_ddb_entry_dma,
 					      NULL, NULL, &ddb_state, NULL,
 					      NULL, NULL);
@@ -3178,12 +3192,20 @@ static void qla4xxx_session_destroy(struct iscsi_cls_session *cls_sess)
 	} while ((time_after(wtime, jiffies)));
 
 destroy_session:
-	qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
-	if (test_and_clear_bit(DDB_CONN_CLOSE_FAILURE, &ddb_entry->flags))
-		clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
+	if (fw_ddb_index < MAX_DDB_ENTRIES)
+		qla4xxx_clear_ddb_entry(ha, fw_ddb_index);
+
+	mutex_lock(&ddb_entry->login_mutex);
 	spin_lock_irqsave(&ha->hardware_lock, flags);
-	qla4xxx_free_ddb(ha, ddb_entry);
+	fw_ddb_index = ddb_entry->fw_ddb_index;
+	if (fw_ddb_index < MAX_DDB_ENTRIES) {
+		qla4xxx_free_ddb(ha, ddb_entry);
+		clear_bit(fw_ddb_index, ha->ddb_idx_map);
+		clear_bit(DDB_CONN_CLOSE_FAILURE, &ddb_entry->flags);
+		ddb_entry->fw_ddb_index = INVALID_ENTRY;
+	}
 	spin_unlock_irqrestore(&ha->hardware_lock, flags);
+	mutex_unlock(&ddb_entry->login_mutex);
 
 	iscsi_session_teardown(cls_sess);
 
@@ -6934,6 +6956,7 @@ static int qla4xxx_sess_conn_setup(struct scsi_qla_host *ha,
 	module_put(qla4xxx_iscsi_transport.owner);
 	sess = cls_sess->dd_data;
 	ddb_entry = sess->dd_data;
+	mutex_init(&ddb_entry->login_mutex);
 	ddb_entry->sess = cls_sess;
 
 	cls_sess->recovery_tmo = ql4xsess_recovery_tmo;
@@ -7628,6 +7651,8 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	unsigned long flags;
 	unsigned long wtime;
 	uint32_t ddb_state;
+	u16 fw_ddb_index;
+	bool relogin_disabled;
 	int options;
 	int ret = 0;
 
@@ -7659,10 +7684,24 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 		goto exit_ddb_logout;
 	}
 
-	if (test_and_set_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags))
+	relogin_disabled = test_and_set_bit(DF_DISABLE_RELOGIN,
+					    &ddb_entry->flags);
+	mutex_lock(&ddb_entry->login_mutex);
+	mutex_unlock(&ddb_entry->login_mutex);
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
@@ -7693,7 +7732,7 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	memset(fw_ddb_entry, 0, sizeof(*fw_ddb_entry));
 	wtime = jiffies + (HZ * LOGOUT_TOV);
 	do {
-		ret = qla4xxx_get_fwddb_entry(ha, ddb_entry->fw_ddb_index,
+		ret = qla4xxx_get_fwddb_entry(ha, fw_ddb_index,
 					      fw_ddb_entry, fw_ddb_entry_dma,
 					      NULL, NULL, &ddb_state, NULL,
 					      NULL, NULL);
@@ -7708,7 +7747,8 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	} while ((time_after(wtime, jiffies)));
 
 ddb_logout_clr_sess:
-	qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
+	if (fw_ddb_index < MAX_DDB_ENTRIES)
+		qla4xxx_clear_ddb_entry(ha, fw_ddb_index);
 	/*
 	 * we have decremented the reference count of the driver
 	 * when we setup the session to have the driver unload
@@ -7718,14 +7758,18 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	try_module_get(qla4xxx_iscsi_transport.owner);
 	iscsi_destroy_endpoint(ddb_entry->conn->ep);
 
+	mutex_lock(&ddb_entry->login_mutex);
 	spin_lock_irqsave(&ha->hardware_lock, flags);
-	qla4xxx_free_ddb(ha, ddb_entry);
-	clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
+	fw_ddb_index = ddb_entry->fw_ddb_index;
+	if (fw_ddb_index < MAX_DDB_ENTRIES) {
+		qla4xxx_free_ddb(ha, ddb_entry);
+		clear_bit(fw_ddb_index, ha->ddb_idx_map);
+		ddb_entry->fw_ddb_index = INVALID_ENTRY;
+	}
 	spin_unlock_irqrestore(&ha->hardware_lock, flags);
+	mutex_unlock(&ddb_entry->login_mutex);
 
 	iscsi_session_teardown(ddb_entry->sess);
-
-	clear_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags);
 	ret = QLA_SUCCESS;
 
 exit_ddb_logout:

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

