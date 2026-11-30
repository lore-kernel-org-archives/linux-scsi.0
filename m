Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046200;
	b=mlePhbr2Op2NyK4FlUClsjkXqPxWqbBwy3vuqElsH6seUlNRnD8/heE9BdBy9hyWQ6MD
	 m5Hgq0SJgpu/uKeqTZ+vaRx5Wt7ta7XPZrjunsW12G96qYZQwBv/NiaciYGjVqUC5ZfeG
	 lDaoJiQNHjS6xecApfoeggCI4Ro/wJaHUIU+3dBWcaLBuy5Kq5IVt3O1VwwYPG4lVPKUC
	 cnlvelHhBhxmoh+y/loxliZLF3cMzcXwtaSjV6CmJK6V1mjPRhNB65DMtgjxNJgJciIXl
	 SB5MIehhiJthC1TVj3wzfeL3UmyCjaLYC4/B3pZMeKej3b8FmwhuOgnUtfhntV+t6BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046200;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=X7InjeMP6Z6ilDi2UZkEnpbOhN5L5NhM9YXUwldTwwA=;
	b=ur6I5lDP1DBH97ekKXyWmUXk7xZzvzzVZ7Q65US2zIwGUnK88dgs43BxuqErjUkz4LSH
	 TTezAjb3DZIj9Az1uZMBF/9TwZOWxdGgtt8HmAiaIbmZWzTYLsLh5xh9KWpGvgFOTWHyT
	 Q+V3/Fi9tOb0ot7mH/4lg3AG2tW7ETRD03er9ClerVi7DlfHQz3AbQAD0y/p1dRrk76WX
	 RsXSrT9WyNVLHGJIYkOSRwLyO7rA2ju84ElKLxF3NBXbwyja/CtgdbP4s/bUpwtSqFNpT
	 /owRydt2DeoOwf/7gHK3SbQxmwRiMwV4JMtFoPPQD2I52yREjshPYm0fUzZDGBATilA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XR+vMHQ0;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CC9606A325;
	Mon, 30 Nov 2026 13:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CC9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XR+vMHQ0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=X7
	InjeMP6Z6ilDi2UZkEnpbOhN5L5NhM9YXUwldTwwA=; b=XR+vMHQ0DvgAED+Lw9
	4hUHVXNObkhgTerzpyRWpmTLb8h+45nW5XHMnWlw4OloG0Gz+KW6Wm/c3g14It6W
	WinzZ54Aftunfc6IFO/xn4IRc+24Nmw4BxgJK2o07YfjKehVgBT8lVxVG8FYdJ4G
	fXz91J/0f4NlAFO90iaXvvJYk=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgAXI3dnfQ1rJM9+IA--.57432S2;
	Mon, 30 Nov 2026 21:43:04 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] scsi: target: iscsi: hold cmd_lock and require ISTATE_SENT_STATUS in status SNACK
Date: Mon, 30 Nov 2026 21:43:03 +0800
Message-ID: <20261130134303.1412211-1-zihengw03@163.com>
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
X-CM-TRANSID:PCgvCgAXI3dnfQ1rJM9+IA--.57432S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW8Aw1ktF4fAw45GFW5trb_yoWrXF4xp3
	WDGasxur1DWr1q9wnrZF1jvr1Ygr1Ygr9I9343XF1rXF15A39I9F4kJ343XFZFyFZFgryY
	gayqq3ZxAayYk37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jg-B_UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7giX52sNfWjNugAA3S

In iscsit_handle_status_snack(), conn->cmd_lock is released after finding
cmd and before acquiring cmd->istate_lock, and cmd->istate_lock is
released before setting cmd->i_state = ISTATE_SEND_STATUS_RECOVERY and
queueing cmd onto conn->response_queue_list. Concurrently, the TX thread
handling ISTATE_REMOVE or iscsit_aborted_task() can take conn->cmd_lock,
unlink cmd from conn->conn_cmd_list, and free it.

In addition, only checking cmd->i_state == ISTATE_SEND_DATAIN allows
duplicate Status SNACKs for the same StatSN (when cmd->i_state is already
ISTATE_SEND_STATUS_RECOVERY) to queue cmd onto conn->response_queue_list
multiple times. When the TX thread completes the first entry and resets
cmd->i_state to ISTATE_SENT_STATUS, a subsequent ExpStatSN ack calls
iscsit_free_cmd(cmd, false) while the duplicate queue entry is still
pending, causing a use-after-free.

Keep conn->cmd_lock held through cmd->istate_lock and
iscsit_add_cmd_to_response_queue(), require cmd->i_state ==
ISTATE_SENT_STATUS before transitioning to ISTATE_SEND_STATUS_RECOVERY
under cmd->istate_lock, and pass ISTATE_SEND_STATUS_RECOVERY explicitly.
If iscsit_add_cmd_to_response_queue() fails (e.g. -ENOMEM), restore
cmd->i_state to ISTATE_SENT_STATUS under cmd->istate_lock and return the
error so the command is not stranded in ISTATE_SEND_STATUS_RECOVERY.

Found by LLM-assisted static analysis and compile-tested on x86_64.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Require cmd->i_state == ISTATE_SENT_STATUS instead of only rejecting
  ISTATE_SEND_DATAIN and ISTATE_REMOVE so duplicate Status SNACKs cannot
  queue the same command onto conn->response_queue_list twice and trigger
  a UAF (thanks to Sashiko AI review).
- Check the return value of iscsit_add_cmd_to_response_queue() and restore
  cmd->i_state to ISTATE_SENT_STATUS on allocation failure before returning
  the error.
- Add Cc: stable@vger.kernel.org.

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -473,7 +473,7 @@
 {
 	struct iscsit_cmd *cmd = NULL;
 	u32 last_statsn;
-	int found_cmd;
+	int found_cmd, ret;
 
 	if (!begrun) {
 		begrun = conn->exp_statsn;
@@ -497,9 +497,9 @@
 				break;
 			}
 		}
-		spin_unlock_bh(&conn->cmd_lock);
 
 		if (!found_cmd) {
+			spin_unlock_bh(&conn->cmd_lock);
 			pr_err("Unable to find StatSN: 0x%08x for"
 				" a Status SNACK, assuming this was a"
 				" protactic SNACK for an untransmitted"
@@ -508,9 +508,10 @@
 			continue;
 		}
 
-		spin_lock_bh(&cmd->istate_lock);
-		if (cmd->i_state == ISTATE_SEND_DATAIN) {
-			spin_unlock_bh(&cmd->istate_lock);
+		spin_lock(&cmd->istate_lock);
+		if (cmd->i_state != ISTATE_SENT_STATUS) {
+			spin_unlock(&cmd->istate_lock);
+			spin_unlock_bh(&conn->cmd_lock);
 			pr_err("Ignoring Status SNACK for BegRun:"
 				" 0x%08x, RunLength: 0x%08x, assuming this was"
 				" a protactic SNACK for an untransmitted"
@@ -518,10 +519,20 @@
 			begrun++;
 			continue;
 		}
-		spin_unlock_bh(&cmd->istate_lock);
-
 		cmd->i_state = ISTATE_SEND_STATUS_RECOVERY;
-		iscsit_add_cmd_to_response_queue(cmd, conn, cmd->i_state);
+		spin_unlock(&cmd->istate_lock);
+
+		ret = iscsit_add_cmd_to_response_queue(cmd, conn,
+						       ISTATE_SEND_STATUS_RECOVERY);
+		if (ret < 0) {
+			spin_lock(&cmd->istate_lock);
+			if (cmd->i_state == ISTATE_SEND_STATUS_RECOVERY)
+				cmd->i_state = ISTATE_SENT_STATUS;
+			spin_unlock(&cmd->istate_lock);
+			spin_unlock_bh(&conn->cmd_lock);
+			return ret;
+		}
+		spin_unlock_bh(&conn->cmd_lock);
 		begrun++;
 	}
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

