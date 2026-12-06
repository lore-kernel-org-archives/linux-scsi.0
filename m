Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796543500;
	b=ht+EwfgEP5UVzcTzDf54KGS8Qy9iaVKDoIDs9Vkwm1Rk+8QR+uH0gILoT+3idKCFlLpj
	 jgndLgtt08Nk3iZcDeDxT6pN/zSslcsF0t2Icb84bg3MfirpI3AQzRxPUJqpY1dNZZ04b
	 EKINKHuyB9K7q4/Q55X1h/r0rBWy2/eWkihZdz2hwjPDwUFatiy0thce3AJWES+6fvpb4
	 nr34HalR3pxHt0ZIvtBKh/jKnPlpKqk5e8syqTDxwRWZsnNZIJx4VzwD9r2zXvYksKBjI
	 a9PHyJbbm+EAiVwyPHgZDAbUid7zdKb3yr4oVVHaMNRQLqOT4pI1e2ENzdpGp3tF0kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796543500;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ZIBTtumM9ZgBFCaElRWGY9uevbEjeam4vLXcJ6Ph4sU=;
	b=jeG86A7Mz0sqzeDVLus8C1xTzmdTbmDQx+uizTaAXQRHo5ltMLxN7J/RAwSWHieDPrxF
	 xgLHcqdYUmRLZPVRjCJlSrk6o2OS8gYEi0A3s1cmVoI61OssxKScb4E2bKW28Ja7S2UWd
	 4pPrKZs/LvUkKCHzd0G9cqYxWrcAdfPBGgGjpl6eX8BxoSr4H7C9merx5l8hTvc3NeYFp
	 CjnJtVjQFA4o8zPKoD9gPsxwlbWztVr4mJWvMVWfcYarFze8gEn6OLq6dM2gTG4MHsCIz
	 TuJPFYr2rQens0OeXXRS06ipo2p0RNueDcVvOwy0ga+APVnsy15YnANM842LR1GqbRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FJqY6Q1v;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4436606A31F;
	Sun,  6 Dec 2026 07:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4436606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FJqY6Q1v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ZI
	BTtumM9ZgBFCaElRWGY9uevbEjeam4vLXcJ6Ph4sU=; b=FJqY6Q1vuxKKmBM9HH
	lMSi4fNMcFHorwihvdHjTYAroa0y+Wdg4rl1od7bMuvqqIHuoHMxpupBotjCTjJu
	EWdwlilaPNAh/GR9CHxpVJMOC45xZpZTWYh3VuONmQjHPjPO1+Fdrj85zIWop/ez
	3sUJwitqefjN9O5mnk1vesmy0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3H3rvExVrRLbEMw--.30728S2;
	Sun, 06 Dec 2026 15:51:11 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Nilesh Javali <njavali@marvell.com>,
	Manish Rangankar <mrangankar@marvell.com>,
	GR-QLogic-Storage-Upstream@marvell.com,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: qla4xxx: guard fw_ddb_index before freeing DDB on session teardown
Date: Sun,  6 Dec 2026 15:51:10 +0800
Message-ID: <20261206075110.91357-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:_____wD3H3rvExVrRLbEMw--.30728S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw4xurWDAr1kAF47tF1xAFb_yoW5uF1fpF
	4qyFyYkr40yr15tw4kZw4UuFWq934Yg3yUC39xW34DCF13WF9F9a1ktrWFqa4DZrs3AF1x
	XFnIgas8ZFsrtrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jQ5r7UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hAhcWsVE-BdwAAA3u

qla4xxx_setup_flash_ddb_entry() initializes ddb_entry->fw_ddb_index to
INVALID_ENTRY (0xFFFF).  If qla4xxx_sysfs_ddb_logout_sid() or
qla4xxx_session_destroy() runs on a session that never obtained a valid
firmware DDB index, passing fw_ddb_index == 0xFFFF to
qla4xxx_clear_ddb_entry(), qla4xxx_free_ddb(), and
clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map) writes out of bounds
past both ha->fw_ddb_index_map[MAX_DDB_ENTRIES] and ha->ddb_idx_map.

Guard qla4xxx_clear_ddb_entry(), qla4xxx_free_ddb(), and clear_bit() on
ddb_entry->fw_ddb_index < MAX_DDB_ENTRIES in both teardown paths.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 99c6a33b47c8 ("[SCSI] qla4xxx: Allow removal of failed session using logout.")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/scsi/qla4xxx/ql4_os.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/scsi/qla4xxx/ql4_os.c b/drivers/scsi/qla4xxx/ql4_os.c
index c9d9fc7c8..c8751ec6c 100644
--- a/drivers/scsi/qla4xxx/ql4_os.c
+++ b/drivers/scsi/qla4xxx/ql4_os.c
@@ -3178,12 +3178,15 @@ static void qla4xxx_session_destroy(struct iscsi_cls_session *cls_sess)
 	} while ((time_after(wtime, jiffies)));
 
 destroy_session:
-	qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
-	if (test_and_clear_bit(DDB_CONN_CLOSE_FAILURE, &ddb_entry->flags))
-		clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
-	spin_lock_irqsave(&ha->hardware_lock, flags);
-	qla4xxx_free_ddb(ha, ddb_entry);
-	spin_unlock_irqrestore(&ha->hardware_lock, flags);
+	if (ddb_entry->fw_ddb_index < MAX_DDB_ENTRIES) {
+		qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
+		if (test_and_clear_bit(DDB_CONN_CLOSE_FAILURE,
+				       &ddb_entry->flags))
+			clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
+		spin_lock_irqsave(&ha->hardware_lock, flags);
+		qla4xxx_free_ddb(ha, ddb_entry);
+		spin_unlock_irqrestore(&ha->hardware_lock, flags);
+	}
 
 	iscsi_session_teardown(cls_sess);
 
@@ -7708,7 +7711,8 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	} while ((time_after(wtime, jiffies)));
 
 ddb_logout_clr_sess:
-	qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
+	if (ddb_entry->fw_ddb_index < MAX_DDB_ENTRIES)
+		qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
 	/*
 	 * we have decremented the reference count of the driver
 	 * when we setup the session to have the driver unload
@@ -7719,8 +7723,10 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscsi_cls_session *cls_sess)
 	iscsi_destroy_endpoint(ddb_entry->conn->ep);
 
 	spin_lock_irqsave(&ha->hardware_lock, flags);
-	qla4xxx_free_ddb(ha, ddb_entry);
-	clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
+	if (ddb_entry->fw_ddb_index < MAX_DDB_ENTRIES) {
+		qla4xxx_free_ddb(ha, ddb_entry);
+		clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
+	}
 	spin_unlock_irqrestore(&ha->hardware_lock, flags);
 
 	iscsi_session_teardown(ddb_entry->sess);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

