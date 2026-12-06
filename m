Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574764;
	b=HXszmvXjTYpFvScuKrpO0fh2Xk33sSObHzwMJUgQe63gmjij+wEWR6SbqKDtwyCey22o
	 admb5xZv1qoC3SN/v1bGKzLAyBnit4nQinDl7Dr90LHKSzijOPemiF3kqWjEd9WZ91V+C
	 sLD2Ve2G3ysprBjFsgwux493RxDlmHP2ZwVcv6ivWv42zGx54ubsDtI4hFrMfPyyarBCn
	 egA4bMVMuVdV8D7SLGTFFekDGbaoUaOL/VE85T9NVmXPR4UWruETg+EepSuytyn2+EgP5
	 8+BT/ofojj5E6EccykS+RW6heKv9svHn86u+s/aT1isrpVSkWm2WMfZz4PWNqyzgcZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CpBP9u2nP9TuD2vET26W2bW8r1y7CYUMpdmt+uASVuY=;
	b=2c4Dmy4T4nYn0ELeL4lnWJfjuGbc3hGIAaArql/iS2J+HF31Iw2imf4vy0Xh5PHDhlyl
	 48cAL9hQCAMxW4kvaGjLfCYMS9L84YLbaXQO+pXpIEz7x/rlpCD69LgYU+73LqQLmIjQn
	 53mqrmTsGwqSnhYUArn4M9w/H2zoAaKIxFrZIQZHs0W4TPgIOlT7LQZbsYDfNU0EAKyVY
	 sdp7WbjPqiTns94mCLqHAdqCL/AGJ37/auQ0M2e5UlVrb4wDvF4Sp6E99GlytPl184Vbz
	 kK1BChxbgejmH7j22FIboNsFqALA05pn6M446WZeb6+z9d6NEiGBmU9UF1x06X1TJRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QaR8beOQ;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30A1606A33F
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 16:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30A1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QaR8beOQ
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f2f2edb19so244673085a.0
        for <linux-scsi@vger.kernel.org>; Sun, 06 Dec 2026 08:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796574763; x=1797179563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CpBP9u2nP9TuD2vET26W2bW8r1y7CYUMpdmt+uASVuY=;
        b=QaR8beOQMTcewRUpBgzlH66bA1tL3P0DBzqekTE4my3e8+pAdYQ4fXhMtzNvr6smKE
         GWHrE4uhYL5Pj3fPj801f3wCM9oWsDXtKs2rfFPXmMQYVGlSgNNyNL+Z3eFJT8Vvqn0E
         ywsgf6iai+9B5cozcUYgdxWHjw8cpkTD+barBanQBgLY12Szz5CqtIcNVul4N/4QuMCe
         8ZCFsTzEXrm5unPF3C4N2D/U/bkLMMtueEV+tZItcRl53cVWNRH5/I2OwzipCZLQroCD
         f7IR5P9YsRF6Bld8BJOADwoHX4t6VbUh/TNI4zPkf0gsrCm/LgREucX73ha7DLYR4kO7
         EnBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574763; x=1797179563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CpBP9u2nP9TuD2vET26W2bW8r1y7CYUMpdmt+uASVuY=;
        b=zvzB0pjd/H2e1oitpyYCtPGr62wVs4PhpbRPoLDR6JOyL1tnPWEm6vAkQdfMHtuQa4
         s7ZD8IsWzJeL40GBVGnLvmykKlbJYmSEfcWbPVMSjofiWng26D72k9pbQ6Tu4p7mze5l
         XqzhLhbC9Bg0pEido+//fmYmge0Ff7O6Q1x4FxsnfGkeanvW+NhmPm6KWpNPV3lu8ZWc
         dqwSCTlQy5TI0vUP+loPw7DKum7D+9piQt50xExNVEO0D2t8Vewmg9Op5xjd9/g9hH8j
         xqPbz8eo+OoVNNTOCS2y8dqn4kvJNWt2guJdAJDlSysv2iMwcqA2iYpU584WZZxYA1wC
         2vug==
X-Forwarded-Encrypted: i=1; AL+hErEwyYZHvvDKQwr4IpZjqe7HprV7uLFmqSiFY6tnYaRxwKvQFYHql/H4staAPHtbMe4tjtFmUeQjT4qU@vger.kernel.org
X-Gm-Message-State: APuU4Z9xpja5b6zXwF75TbePTimiJH1bBHq9NyooAFbyYC8LhYNtRxwR
	2aewCdUUHDbVYuUPH6UXNDUSPhNTtSHLaaS8ZyHM7AZPXbw26rWRuIzT/fD6XydS7NU=
X-Gm-Gg: AZFdTZeSTOrRB7Cf/XaLCX93TnKPxKIkMU3B9ZesySHqgQeXIUdr/HvevjNkOZSUc+K
	8ewEMye1XN8lNzSTP8yckbPoBJnCTem/Jg6km1BNVxgQUFsAOFa+AHt+RpUkgY5/NlrU4LxMUcX
	NDGRxVFJfKSWzIm4fZHoaD9vnsaU90pZX0cl9FDJ/OQIprcyge2y3Ln9BJlfVn8TXFehWOGVGL2
	H6actP9Cihvq1eMrPhoUn2SyPhIN4aZjtUBoktETyj2TPW+jFbvC/ryRV0O2QEhdXw+VMhDpj9S
	ahQ0O2CG+jWBFDq5ziRgmzG8qXg6a57ZFZQ1E08cWeWguLVekrEFUeniKse8hDNjUpijp54kOQa
	r/23QwVS9WAqaJvvrL9WuEJRXI+jCLUSF5F1bE90r7/UaqV1NxcJTbCFWVs8gTFVCFPPuCz8lN0
	CauBsGlFQbV85PCH0vGW0iNqeVDQcG6HWR6O8/pQd8LD0WOlmjApvpQgQ26d36ZUkD1go8BGwdr
	Dzfx421+FD4lPNDPaPBqXC/sRPoWrDXbdhvcOXwOdFgHkQKAPiRzzblO7FUbVrdZX7j8vKx0Mdx
	4SuDOeD5MwZsmrZiSFJYEAzZ39yln8o+BKRAp+85hpzlKTKk6WF9xQKqqiyJGF58SjjyI4eLr9n
	lGKTXja9oIc2z2c4upAawIPA=
X-Received: by 2002:a05:620a:472b:b0:94a:5dbf:ce63 with SMTP id af79cd13be357-94a827e33d6mr1143590085a.19.1796574762800;
        Sun, 06 Dec 2026 08:32:42 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a0a9:e75f:a076:a29c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057db21sm70843306d6.18.2026.12.06.08.32.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 08:32:42 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v5 scsi-fixes 3/3] scsi: target: iscsi: Bound Status SNACKs to unacknowledged StatSNs
Date: Sun,  6 Dec 2026 11:32:39 -0500
Message-ID: <20261206163240.88044-4-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206163240.88044-1-bugs@stellman-greene.com>
References: <20261206163240.88044-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

iscsit_handle_status_snack() can search beyond sent, unacknowledged
StatSNs, and stale ExpStatSN can move the window back. Initialize
ExpStatSN, ignore an ExpStatSN outside the sent window, bound the range,
and queue only sent statuses under cmd_lock. An out-of-window Status
SNACK now closes the connection; before, it got no reply. A BegRun of 0
with a nonzero RunLength now means StatSN 0 instead of ExpStatSN.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v5: Return without closing on a Status SNACK with BegRun at the next
StatSN and RunLength 0, matching head.
v4: https://lore.kernel.org/r/20261204184320.71059-4-bugs@stellman-greene.com
v3: https://lore.kernel.org/r/20261204054748.45560-4-bugs@stellman-greene.com
v2: https://lore.kernel.org/r/20261202165734.51018-4-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-4-bugs@stellman-greene.com

Tested on Linux 7.4-rc5 plus the two prerequisites in arm64 QEMU/HVF
with generic KASAN and ERL=1: an out-of-window Status SNACK closed the
connection, a valid one was retransmitted, and a Status SNACK with
BegRun at the next StatSN and RunLength 0 got no PDU within three
seconds, with and without an unacknowledged status, and the next NOP
was answered.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c      |  5 ++-
 drivers/target/iscsi/iscsi_target_erl1.c | 54 +++++++++++++-----------
 drivers/target/iscsi/iscsi_target_erl1.h |  5 ++-
 drivers/target/iscsi/iscsi_target_nego.c |  2 +
 4 files changed, 39 insertions(+), 27 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index a8d44ac00abb..7a6e07b2f521 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -953,6 +953,9 @@ static void iscsit_ack_from_expstatsn(struct iscsit_conn *conn, u32 exp_statsn)
 	LIST_HEAD(ack_list);
 	struct iscsit_cmd *cmd, *cmd_p;
 
+	if (iscsi_sna_lt(exp_statsn, conn->exp_statsn) ||
+	    iscsi_sna_gt(exp_statsn, READ_ONCE(conn->stat_sn)))
+		return;
 	conn->exp_statsn = exp_statsn;
 
 	if (conn->sess->sess_ops->RDMAExtensions)
@@ -2549,7 +2552,7 @@ int iscsit_handle_snack(
 			be32_to_cpu(hdr->begrun),
 			be32_to_cpu(hdr->runlength));
 	case ISCSI_FLAG_SNACK_TYPE_STATUS:
-		return iscsit_handle_status_snack(conn, hdr->itt,
+		return iscsit_handle_status_snack(conn, buf, hdr->itt,
 			be32_to_cpu(hdr->ttt),
 			be32_to_cpu(hdr->begrun), be32_to_cpu(hdr->runlength));
 	case ISCSI_FLAG_SNACK_TYPE_DATA_ACK:
diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 5d59f409b225..d8b91db0eef3 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -468,28 +468,32 @@ int iscsit_handle_recovery_datain_or_r2t(
 /* #warning FIXME: Status SNACK needs to be dependent on OPCODE!!! */
 int iscsit_handle_status_snack(
 	struct iscsit_conn *conn,
+	unsigned char *buf,
 	itt_t init_task_tag,
 	u32 targ_xfer_tag,
 	u32 begrun,
 	u32 runlength)
 {
 	struct iscsit_cmd *cmd = NULL;
-	u32 last_statsn;
-	int found_cmd;
-
-	if (!begrun) {
-		begrun = conn->exp_statsn;
-	} else if (conn->exp_statsn > begrun) {
-		pr_err("Got Status SNACK Begrun: 0x%08x, RunLength:"
-			" 0x%08x but already got ExpStatSN: 0x%08x on CID:"
-			" %hu.\n", begrun, runlength, conn->exp_statsn,
-			conn->cid);
-		return 0;
+	u32 next_statsn = READ_ONCE(conn->stat_sn);
+	u32 exp_statsn = READ_ONCE(conn->exp_statsn);
+	u32 sent, offset, count;
+	int found_cmd, ret;
+
+	if (!begrun && !runlength) {
+		if (exp_statsn == next_statsn)
+			return 0;
+		begrun = exp_statsn;
 	}
+	sent = next_statsn - exp_statsn;
+	offset = begrun - exp_statsn;
+	if (offset > sent || (runlength && runlength > sent - offset))
+		return iscsit_add_reject(conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 
-	last_statsn = (!runlength) ? conn->stat_sn : (begrun + runlength);
+	count = runlength ? runlength : sent - offset;
 
-	while (begrun < last_statsn) {
+	while (count--) {
 		found_cmd = 0;
 
 		spin_lock_bh(&conn->cmd_lock);
@@ -499,9 +503,9 @@ int iscsit_handle_status_snack(
 				break;
 			}
 		}
-		spin_unlock_bh(&conn->cmd_lock);
 
 		if (!found_cmd) {
+			spin_unlock_bh(&conn->cmd_lock);
 			pr_err("Unable to find StatSN: 0x%08x for"
 				" a Status SNACK, assuming this was a"
 				" protactic SNACK for an untransmitted"
@@ -510,20 +514,22 @@ int iscsit_handle_status_snack(
 			continue;
 		}
 
-		spin_lock_bh(&cmd->istate_lock);
-		if (cmd->i_state == ISTATE_SEND_DATAIN) {
-			spin_unlock_bh(&cmd->istate_lock);
-			pr_err("Ignoring Status SNACK for BegRun:"
-				" 0x%08x, RunLength: 0x%08x, assuming this was"
-				" a protactic SNACK for an untransmitted"
-				" StatSN\n", begrun, runlength);
+		spin_lock(&cmd->istate_lock);
+		if (cmd->i_state != ISTATE_SENT_STATUS) {
+			spin_unlock(&cmd->istate_lock);
+			spin_unlock_bh(&conn->cmd_lock);
 			begrun++;
 			continue;
 		}
-		spin_unlock_bh(&cmd->istate_lock);
-
 		cmd->i_state = ISTATE_SEND_STATUS_RECOVERY;
-		iscsit_add_cmd_to_response_queue(cmd, conn, cmd->i_state);
+		ret = iscsit_add_cmd_to_response_queue(cmd, conn,
+						       ISTATE_SEND_STATUS_RECOVERY);
+		if (ret)
+			cmd->i_state = ISTATE_SENT_STATUS;
+		spin_unlock(&cmd->istate_lock);
+		spin_unlock_bh(&conn->cmd_lock);
+		if (ret)
+			return ret;
 		begrun++;
 	}
 
diff --git a/drivers/target/iscsi/iscsi_target_erl1.h b/drivers/target/iscsi/iscsi_target_erl1.h
index 12472eefe559..81e7f7ad6f93 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.h
+++ b/drivers/target/iscsi/iscsi_target_erl1.h
@@ -19,8 +19,9 @@ extern int iscsit_create_recovery_datain_values_datasequenceinorder_no(
 			struct iscsit_cmd *, struct iscsi_datain_req *);
 extern int iscsit_handle_recovery_datain_or_r2t(struct iscsit_conn *, unsigned char *,
 			itt_t, u32, u32, u32);
-extern int iscsit_handle_status_snack(struct iscsit_conn *, itt_t, u32,
-			u32, u32);
+int iscsit_handle_status_snack(struct iscsit_conn *conn, unsigned char *buf,
+			       itt_t init_task_tag, u32 targ_xfer_tag,
+			       u32 begrun, u32 runlength);
 extern int iscsit_handle_data_ack(struct iscsit_conn *, u32, u32, u32);
 extern int iscsit_dataout_datapduinorder_no_fbit(struct iscsit_cmd *, struct iscsi_pdu *);
 extern int iscsit_recover_dataout_sequence(struct iscsit_cmd *, u32, u32);
diff --git a/drivers/target/iscsi/iscsi_target_nego.c b/drivers/target/iscsi/iscsi_target_nego.c
index ccd468e26fb9..be79f0f9bfa0 100644
--- a/drivers/target/iscsi/iscsi_target_nego.c
+++ b/drivers/target/iscsi/iscsi_target_nego.c
@@ -356,6 +356,8 @@ static int iscsi_target_do_tx_login_io(struct iscsit_conn *conn, struct iscsi_lo
 	if (conn->conn_transport->iscsit_put_login_tx(conn, login,
 					login->rsp_length + padding) < 0)
 		goto err;
+	if (login->login_complete)
+		conn->exp_statsn = conn->stat_sn;
 
 	login->rsp_length		= 0;
 
