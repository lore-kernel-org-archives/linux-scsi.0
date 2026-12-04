Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409804;
	b=NmKMvLB/uK+MyABRtWmWydS3OVCD9ut8heZLJ5/5jX9SNxl3Y7VPyAuXbZequRkUBHhq
	 WPASIlwUC+OnNZb0LRZm2zBpkwFaR/675oL++6IbFD91ww4e2AcfXkULa1GSKSkaL2Mgz
	 DMR8WdtkIz9XCVbd1267q7LttttON842BlRmZ4CltCQAvJKkJI8PzNLDre4EP+IkoRH/I
	 I6N2I5y8qNTCGCZSUA1JRaXGus72qzj0HiLxaN0eDEkts/16NkazHgt2YutcKO14hXaDi
	 OKdhBDdXcLuNffo+Xd/TQfDVXodEj/rfxJBl+IewRt9pZexHBxgNxqwqZzTnV2PYQnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M4fq8z2G3SpdIxk3VXQNO/f9b9p3KlkNgWGl18VRwlo=;
	b=aP8woyqduR/XcIZMOOhvjjMXRNLLbdVbtW7eGTjcJpuyb9BaLXKJbh1i6JJroKMDlqFJ
	 BZdF0F9ySIdzkL5GoAMb7URnrMCS45Un5daEZmq/FnpfQGBTmh5Cod3dLIH/jsbDtKWnC
	 h4HOuTrWEoz1lA0K7PiBoRiFXTzxLeksfz8wfe93dTv7KM7eRln7wRfc4UDcylcwXczKs
	 5+PrlFGxIPatUCgLg4ryVK6GPb37+nMGXA9mlpOgwptO5ejrjaLSvUoQril75Zj9ubRhQ
	 avAdwq4bp/hOY1gq1Ro+0INRwqYR1xbLqIVFeiS/vQkY02EfzPZY1EkvrKbsjZHm2UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gqw8x1rf;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5089F606A336
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 18:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5089F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gqw8x1rf
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55d360ca878so8536191cf.2
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 10:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409803; x=1797014603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M4fq8z2G3SpdIxk3VXQNO/f9b9p3KlkNgWGl18VRwlo=;
        b=Gqw8x1rfDJIy3JR9yF6sSuDoGBIlVo/gPwQJFJkTEHCPRLzxkNc72lr7pBPc3jcVta
         iWWxovPtp4iwDuaOcu+wV24cQvgS71vEagKF6cmI66ryfMafEC/yjUYIwF4RnRPYEhx2
         dc0eP4bLczAtNOxSTxIRcz86Tlv0IoS9cDbFsz+D9AGCNlfQyAdOmWDIH7unfGIUcmVq
         AY53whPsZXqSFsJ4AvFrbKpJG10atEEz4acxEBFdFzwzx4A6zvo7Mp9OL/pjByCjtcMG
         BZLeXv5E8XVL8Fp9SrD+IgC57FPhLfE08zb9Y0wmZf1mqSkF/QR4Tuhguqyq3n64lVnl
         AfzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409803; x=1797014603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M4fq8z2G3SpdIxk3VXQNO/f9b9p3KlkNgWGl18VRwlo=;
        b=1fIrMgj0NdFcLAA4i9RXwBOpFfy0BI5XMdNwG+OM8AwuW0+usRZ/o7DCKZVJlL6nqr
         4oiniC2/Wn2AVZyICR2paJLNaQ8Hz6167dxwmg6X2a5moPwILGwnQV/32eCcA4iyZ9DA
         9AxtSWRK7NhurjVqjFMmwC3XhBQBDV6z+V6Dya2Vh8WkQtaB0JpH1Ou5e53p34bZYjZq
         KNrYYCFapu4RtnjK7AWd1uKLHjOVwVppe2OsyNZKGwmJmBti1n4tYloDoJj/AB7cHJKM
         wg2XtEEajKWGdzQNcf1KhBnNUnBuIZxSnoB7E13xxZVoF1DZuekmRHeUj+a8jemPGtF6
         pkEA==
X-Forwarded-Encrypted: i=1; AL+hErEgAkcXzKcVxHN5hSvJp70e8tuOYjrFeVhqOWaR27XNWk34l8Fsp+kGcer4EWM8yzRRRiDIep7GOsz8@vger.kernel.org
X-Gm-Message-State: APuU4Z86STZ+F8jNVe+4n70fwjWVsbPOU2sflRCssDs4QYw3eWGEkDTf
	lSxPikknqtDw20Deq4Zai/pFNBPtf6VVCL1Lo1zFXtZXV4QzYO4gLfvEgxlQFEq9P24=
X-Gm-Gg: AZFdTZdCMS7Of5HaJjm2dCYICtzoEddWcXL9wT67wox5ji4B+OZrC1t251pDdIu2Vpb
	hyTgq0iialfUj9B9mmjItfGJkzBB6+2+6iRZuJLKePJpP4nOBL/f90Ry8vOLYzWlbcDnrzu4DTJ
	ooA0gU+QIGGpgSD5PsL88dXe1GWbVE9LAC7tzDYmUndZRDwq2/9KqDZeFzjOVTywFgv8QP3iAGZ
	9F5pOtM6q+O8K1ligTEMJ2ke10mL5ifJKifn1BBM9IUiP8ajMi061mo7bmqGGK+zhJ/S+0RCpTt
	p+MJZhGvrm//R0cWcnCUSjkhUGHB0Wk1F9NJKAt42/f9C6mIT2VCgZKkffivSMLM46DMDVYSN1x
	KyC3U+TY4KAlz6N1+AbTy8kZMV1JfV31DczH/I9OdGcpO4BJ82WzTs3UAxdthbJyRoMYCXiBbZz
	d/GdbuWFqQJxUNMEj3chJxe3eRN814hSZSApIgFZaBy5w5jGGoRWzX0tNCbNR8/kJV4+8SWzyOq
	QK6djlzdYdp1sVk9bq/0SLq2vICeeXjXXX0ZEPrBvUxA8HywRVBizOQDlk3ExtM572PYY/BED/K
	QjOSHpRz4qAa9SlfwoyE1/3o+sQzwWWIRDJ5EXY9D5u4pLUpoAf69fmOUWxvLyEW2HozAmtKVUA
	=
X-Received: by 2002:a05:622a:2589:b0:55e:2d5e:b250 with SMTP id d75a77b69052e-55e3897410bmr44702601cf.17.1796409803412;
        Fri, 04 Dec 2026 10:43:23 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm26838331cf.4.2026.12.04.10.43.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:23 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v4 scsi-fixes 3/3] scsi: target: iscsi: Bound Status SNACKs to unacknowledged StatSNs
Date: Fri,  4 Dec 2026 13:43:20 -0500
Message-ID: <20261204184320.71059-4-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204184320.71059-1-bugs@stellman-greene.com>
References: <20261204184320.71059-1-bugs@stellman-greene.com>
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
StatSNs, and stale ExpStatSN can move the window back. Initialize and
validate ExpStatSN, bound the range, and queue only sent statuses under
cmd_lock. An out-of-window Status SNACK now closes the connection;
before, it got no reply. A BegRun of 0 with a nonzero RunLength now
means StatSN 0 instead of ExpStatSN.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v4: Close on an invalid range instead of keeping the connection.
v3: https://lore.kernel.org/r/20261204054748.45560-4-bugs@stellman-greene.com
v2: https://lore.kernel.org/r/20261202165734.51018-4-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-4-bugs@stellman-greene.com

Tested on Linux 7.4-rc5 plus the two prerequisites in arm64 QEMU with
KASAN and ERL=1: an out-of-window Status SNACK got no reply before this
change and closed the connection with it, while a valid Status SNACK
got its SCSI Response resent in both cases.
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
index 5d59f409b225..b4502bdafa0d 100644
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
 
