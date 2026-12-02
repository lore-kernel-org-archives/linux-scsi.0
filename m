Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230658;
	b=J/snIcAFdrvwW9O9tDcCVUlFICsAJdvUUhow2ubDt+88r1uRhe6WHZsQtJtIsS7LQQvB
	 pXQ23YEFYcgYVoMj09rtMOD1Zma4yfwXBvVXBuWXIVQdUbtdeywYWhbsE8N9Gw6tS8vbM
	 5iI/Bm9jDqEu1jw8uMh+6yuDWwJg5mILpHpFreUme54h+UzgnYJewFW8lEtd4tEOTimQO
	 WAwckh2trmSwo7Vo2b9U+krraH9iDayrpAor518azvnBndRYhQyUeUkkIi/3R2y1G4ng7
	 XmCTek/s6824sDyPJLReLGIXgcLT1UQ2tghEt2zIWHTS1MdFm1OPqYFzuI6t3WR2Blw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JbnyYsgJbvJue9TYpfXlYChzPvF2WkNJt8InOWWZxcA=;
	b=bN7KOaQGW+SyMb/XalvhQTS0dYontlk15jYIYvFUdzgLnu29nZGZqwgOlnN4L7bf3sDN
	 TyUfO24A6THPRu72Ykby08aDBWrJAEVJntMYOKKQucxGlBbowBsYrZhVn2YpTEtew9XGo
	 Z02NLCIKP0rjPYD67cuvUeQIwMWKm5dZEmahXHMPc5SrHyGQFuqYch7//SPSSn7pHNFcV
	 yz7vTLwQm9J4N8Y0gthLdCgJNZfmKvaxgkKukJ/CPrL8GK96HoJpjFGv0ZtWy94EcWk1L
	 KspzKGy9Hj6zRr/NXrwpc2OGPWaRn3NuBeXoAQ4DiT4tCI3MdxLq+jtHhHVNvltLBRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qwcp1jrz;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0716606A690
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 16:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0716606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qwcp1jrz
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-536c8f958d7so100940841cf.1
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 08:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230657; x=1796835457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JbnyYsgJbvJue9TYpfXlYChzPvF2WkNJt8InOWWZxcA=;
        b=qwcp1jrz4I4lYp/JyeT/IhzcnJwqtCfls4eGAoT/eGrnyWrbxc82L5oizTxIjnlqFD
         hRoIQzXM0QiI7+D3qsq+Or3g3QG15v8iO7LvSyC7z4aJd35xUIFtat6iUp2VJUbdB9y/
         fya+4ELD+d/csL4TsAxSk3HX4BFYRzCTQYXxXbpuBmwlg2Kqic9lPbKwEnWxXy+//Hsa
         nDdczTW+p4O5gk+PlMWizYzmkGbCECxvKZRlQkTaI+Qagw7KXbZI7kWyas7uBXCEtVTm
         LDctcv9/Eql8e9o5dd+qb9qWSBq9IrN4hJj6b+2lEEbBsmj51WBOFtu4Ya6VimZzbbmX
         XNxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230657; x=1796835457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JbnyYsgJbvJue9TYpfXlYChzPvF2WkNJt8InOWWZxcA=;
        b=EUonwvy2LKLHQ2Roch5nPTkjIobMlKKvQodkeEhrmKKOmMgiZK2HGj2Be8ZWlh03hJ
         onrFTP93GrPTUSYLfFLigOyUOCf8h2a0QNSf3z3mgFVEIqY33MpxY1fJqEUvErKQHZGq
         xOXZcMNhKynkHUIcDTEyXqeMLueXzs/Fp8A8tHOZ/OphS/oxSo4P9zklewKAlWSHo60S
         2fyc6CsGh4gsEl1D1oz2mV7sQRrl9WOl6tyJDHkmPYsiDwedOtEG1JLflWfDxmgyxIo6
         cUSw5HK3D8nsTMyAlPVqz6yYI5Q43JWN7LC0OW59E1V01E3hiAzoaIgfTy2hyxte0n82
         EWdg==
X-Forwarded-Encrypted: i=1; AL+hErG1hgYGsFQ11Owu0zu/SUgnohC/TqCsUHOrUXOI8hpOpSCAHKKRBCaUJMscQKYyAj0MxX3b2Ikb+y+M@vger.kernel.org
X-Gm-Message-State: APuU4Z8P+zLMMcHE3/HI6rq/owawedn6r5A80tMICFgjITYiQ+XrzvgU
	G0nmtqEFrpYmCSUptHUzRn3px/Ex6Sjhthm/wTSTMWpomaldI1mafRMyTZWHgZ/VF7CJFAi1TcW
	PFva+nLY=
X-Gm-Gg: AZFdTZftiYNUeVw1OoppAIOkLV58wK62VL+k7FJi+icMTgRNYlUyDeHWMMexCG7ujwA
	AwajotLqoixr7kF5Dlqum0XGHt4OiJWn9kmSQvfBLRGqmNbBy6erfGKfbY+ti7dP2mZLH5GoxCd
	kZ4Q9q5Ccq5Wg+oI7i8pTAsA0OLjGdTk9a+IvcaoMZbowpKz/vEoIIncMOEYylxa4uOq72U2oBI
	egpT3CD8Qq7ZeZgWJ2UW8xNBqKEb4Z9B+E913YB0qQMQwYReeTrjgP/h3kBp55vlYZjAIBtQ5Z6
	/8cDGGv4T4Fro4T0lwl7eYRHfSnwq3cYD7UMvOh16KvBrzoYueHv4ADIIAPREMKcxjHj0UPoo9H
	u6p7JX77Lj0t0rBIoMocDUpKmCQCZA6+Tj1gjNd4qW86Kjm35FYBtzjcmAbQwpED06N3Ob74DT8
	0FkStDdmf8DqA5r9n5Lf/u1Jye7koAtMx0MOqM9yG6W2mDms3nK/cqKfcsIZgh9mAuVKLV6GEgh
	A0o0UCgfHOfqqCpimDB3bAAtKFJGUAdUHM3a7zIc38aB6GhYOxOTeQWNn8abls0SK+8TpPD/sH/
	AbL1WbyoKbJ7dQ3bQWtWO4LHXyI836Fx5KNVu4Rj9f7tHnPm2G5EYNHtWoEoh21G8CNECXN8ytR
	p
X-Received: by 2002:a05:620a:45a3:b0:93e:e2ec:3bf with SMTP id af79cd13be357-949bac7e22fmr7269374085a.78.1796230656888;
        Wed, 02 Dec 2026 08:57:36 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm3127063085a.36.2026.12.02.08.57.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:57:36 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 scsi-fixes 3/3] scsi: target: iscsi: Bound Status SNACKs to unacknowledged StatSNs
Date: Wed,  2 Dec 2026 11:57:34 -0500
Message-ID: <20261202165734.51018-4-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202165734.51018-1-bugs@stellman-greene.com>
References: <20261202165734.51018-1-bugs@stellman-greene.com>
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

iscsit_handle_status_snack() resends every StatSN in the requested range
without checking that it was sent and is unacknowledged. Its plain < and >
comparisons break across the 2^32 wrap, conn->exp_statsn is unset at login,
iscsit_ack_from_expstatsn() accepts an ExpStatSN that moves back or past
StatSN, and cmd_lock is dropped before i_state is checked, so a response
still being sent can be queued again.

Reject requests outside the unacknowledged StatSN window, set ExpStatSN at
login, ignore an ExpStatSN that moves back or past StatSN, and queue only
ISTATE_SENT_STATUS commands under cmd_lock. This changes existing behavior:
those requests now get a Protocol Error Reject, and responses in other
states aren't resent.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: rewritten after the Sashiko review of v1.
v1: https://lore.kernel.org/r/20261130062812.56660-4-bugs@stellman-greene.com

Tested on 7.4-rc5 with this series (arm64 QEMU/HVF, KASAN, ERL=1, no
CHAP, 3 second reply timeout in the test peer): SNACKs for a Login
Response StatSN, and for an acknowledged StatSN after ExpStatSN was
moved back, got a Reject (reason 0x04) and BegRun 0 with RunLength 0
right after login got no reply; v1 gave no reply to the first two and
sent a Reject for the third.
Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude Opus
5.5, Sonnet 5.5 and Haiku 5.5; the fix was drafted with OpenAI GPT-6
(Codex).
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c      |  5 ++-
 drivers/target/iscsi/iscsi_target_erl1.c | 54 +++++++++++++-----------
 drivers/target/iscsi/iscsi_target_erl1.h |  5 ++-
 drivers/target/iscsi/iscsi_target_nego.c |  2 +
 4 files changed, 39 insertions(+), 27 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 91c95ee314d1f..39ae63a4f8a78 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -962,6 +962,9 @@ static void iscsit_ack_from_expstatsn(struct iscsit_conn *conn, u32 exp_statsn)
 	LIST_HEAD(ack_list);
 	struct iscsit_cmd *cmd, *cmd_p;
 
+	if (iscsi_sna_lt(exp_statsn, conn->exp_statsn) ||
+	    iscsi_sna_gt(exp_statsn, READ_ONCE(conn->stat_sn)))
+		return;
 	conn->exp_statsn = exp_statsn;
 
 	if (conn->sess->sess_ops->RDMAExtensions)
@@ -2558,7 +2561,7 @@ int iscsit_handle_snack(
 			be32_to_cpu(hdr->begrun),
 			be32_to_cpu(hdr->runlength));
 	case ISCSI_FLAG_SNACK_TYPE_STATUS:
-		return iscsit_handle_status_snack(conn, hdr->itt,
+		return iscsit_handle_status_snack(conn, buf, hdr->itt,
 			be32_to_cpu(hdr->ttt),
 			be32_to_cpu(hdr->begrun), be32_to_cpu(hdr->runlength));
 	case ISCSI_FLAG_SNACK_TYPE_DATA_ACK:
diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 3562e9ad5e4c8..bf7d7dcf2e334 100644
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
+	if (offset >= sent || (runlength && runlength > sent - offset))
+		return iscsit_add_reject_keep_conn(conn,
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
index 12472eefe5598..81e7f7ad6f93f 100644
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
index ccd468e26fb92..be79f0f9bfa02 100644
--- a/drivers/target/iscsi/iscsi_target_nego.c
+++ b/drivers/target/iscsi/iscsi_target_nego.c
@@ -356,6 +356,8 @@ static int iscsi_target_do_tx_login_io(struct iscsit_conn *conn, struct iscsi_lo
 	if (conn->conn_transport->iscsit_put_login_tx(conn, login,
 					login->rsp_length + padding) < 0)
 		goto err;
+	if (login->login_complete)
+		conn->exp_statsn = conn->stat_sn;
 
 	login->rsp_length		= 0;
 
-- 
2.53.0

