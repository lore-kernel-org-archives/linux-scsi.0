Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363272;
	b=2YghRNr6rjZWR7xIsgUo5P9wA8y/niPKpzbMKf11yixV+Y5s6ny7pfS0NaPgv6ykF3HZ
	 Vic8qUWWazwphDI9WUJGWceTCrDYWuvGoFMeLVGkqbcJdVqO0iMSjbkvHSM8dxZ/rB4Ck
	 hH+rws6tQRYgIgBeVGvxbT3663PBEeLJr9mDTSkuOAhIJnbUhcHY6nSxXy/CSCQdlmxUf
	 3u1ik9RPI4O1NpUw7DJOf2IYNXmDTXZmNNKQF4J+jOWdOrXLMlFuyVBYIlHwBHq+TRbLz
	 e07qmrucUaX/EycRMkxHYSPN/hlCL9zjKBG+iLGg7DCn9tNlsvQa6v8zh56kRC0fuIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=doqCPdLgdlTZSa9o7kccBJ5NMJ8VOc/Vhg/7rOrSIbI=;
	b=eqtMbZ6qtau7xxMSJ9il3pjAuSBvweT0G0XHQNGIP5e5tQhi01Nga9jRI9Y2pDEe/NMC
	 /rmZtK6ndBiA5KXLvd6iyCwalr5ELQZwBf4ekTRiux80bj8YahPLmRyaAQANT5+C/2VRG
	 HC2u0YTMx8MvOLH3yar3yPIIprX3WETHAdV02IO2eTyAxVcLFXnyYK/4VxfQQ+CwtM+SF
	 vZr6PD/auC0QqdVYtx4kumWXGbufjiIZK9mhWmGXnVXDvA5grWCDeLpKQ+cgAYPB7pv/i
	 1C4htrgmtvXug6QGy0K+WvNFEZ8G6ZvLVQeyPdUYXP5hdCDTbxCBb867rQS+N/FSOyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=omg6X1zO;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9C4606A332
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 05:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9C4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=omg6X1zO
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921cf98f9e4so3175316d6.3
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 21:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796363270; x=1796968070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=doqCPdLgdlTZSa9o7kccBJ5NMJ8VOc/Vhg/7rOrSIbI=;
        b=omg6X1zOZHxSMVte6PyZtYrh14xYxL8oQPgj9MxrL85Y5ZkgZWjY09zH6e8Qy49Ajn
         aZtt2FyMvTAfWAxGGkAV9fZ2fr5HIk9C4IL4TIVAvwu8JhjawWlClDuxYafCmU4iNlfF
         mS5u2mpB1K3V7fYs6Kbe2HhYgfkUjVpNDyINkN60V+ScnQbecp9kcIGlOS8GxOSWRclA
         M5WCgLyoGdyAxvryC66iajNqVZmm6vqUX47JnnPdmTCUSytPYjRAC1Qwnpj2Xe/obciF
         if4AuM7OgPPoqJsqlf26ya5/ovomhzPVixI1seK9je7hA8yF3L+4WULHiKaJVK5pR/s5
         /8ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363270; x=1796968070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=doqCPdLgdlTZSa9o7kccBJ5NMJ8VOc/Vhg/7rOrSIbI=;
        b=Ne+BkyEA8qXakwdw9CEG7114rgQg0PbZTcl6vOlK51fb1ydF20Gzb60cxQ3VfX3g6l
         u9XZn0jXXfnnFcCOuykhi7+P0gsCp+19kxd8g8qukTEeDgLHvIvtXSuhE5EwutRh0GnJ
         8atc6aN6rr+50L/janv10odGOKuuEo0Kxu25V6vd4qNhCLIt9Vgg+tu4W4DXdiWvcEBu
         hHVrPTsr7M/tRi18hICFKm6yZuuzPBjnK17uZXeF90f50pkkqcZZMEwbypeFzch2z0Uo
         cn2Yg/hgXk3g1FYMi3jQT/PpphjIcnuYskmnPksTvVtLEnWeO63op+TNBzM4HQnQrKBk
         YThg==
X-Forwarded-Encrypted: i=1; AL+hErHvev9VOfXP9WstCKqUA6is6GReEITmpiE6V5tb0zoSkAWy+0hlNG9f1WcmDBDol/liO6cfniRlYOvP@vger.kernel.org
X-Gm-Message-State: APuU4Z+WVyiKQzWrnaVU6MOe7n4fGUjyyPzCV8gNl4wG6cE2gW6/FcHR
	HntqNUh/mYcbt+fBR0gbwJG5bzB2qZjbO9BCabuLMEAglLz/AF6HY2huV5/ewHn31nnMbBocx1K
	88E3wkg4=
X-Gm-Gg: AZFdTZc4jCAE/78cgzTJiD+k9NNe1tc7PQwk11ngwUPiar+wJ/O3QpAJIe0cMP1jYWp
	+ec/i6cyMC/MN668UhMFv6T3la3QRIQdCiEj/XLJ7TdiJaKJyz+NkagKqasgH6Rg90Pk+gv2JRR
	1Bmh+RIGmgAlqjS2mFrFO6Zx3PF5taXeCy1HvAtukdaq0liggYqKfRLaazNC27ZYr0wfO7ye6kb
	TU5oJDkB1IoageSV5gd4BYmiUuFWKZycbpqHYQc/5+wlGYf+Z9+wFqxcacU29lpBqkAhf9FZpSl
	xTP/a34vtMohr0OWGOT9uZK6CbQdvMcuiD1IVwOiIaBcizy/5PcZXZwOGDOEc4oiqIrED6mTblB
	YHSLyCQwnMm81pVqburnLJAJfoDDeCBjZVMo6LHAClGlwaVBajWsbZlqNO7QXwcIBzmDXVGJgak
	aO5yf5Dy18rVcoKJ+jvQh73DZfI81PYCrARpiTU60YriWQPo41X1HypXtVprwyGtUF90FpPzgvw
	ggHo5ZTr4YiixYiwVawysCpELzh7rNyho8UtDjuea+uxCliCgbAu8Xa1taijRY2fgIDMiYuY1eN
	Dd2c2Dt3ScCq+KPkhCPUFPgDx7h/J7NpL7BwedDz3VlRQLEzZ/KGsV3dqtLIpzyRyZu3CBbGpsw
	=
X-Received: by 2002:a05:6214:2241:b0:921:2124:71e with SMTP id 6a1803df08f44-921e244eebcmr13984026d6.16.1796363270282;
        Thu, 03 Dec 2026 21:47:50 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627a5sm14788926d6.10.2026.12.03.21.47.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 21:47:50 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 scsi-fixes 1/3] scsi: target: iscsi: Don't drop live command refs on SNACK Reject
Date: Fri,  4 Dec 2026 00:47:46 -0500
Message-ID: <20261204054748.45560-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204054748.45560-1-bugs@stellman-greene.com>
References: <20261204054748.45560-1-bugs@stellman-greene.com>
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

Out-of-range Data or R2T SNACKs make iscsit_handle_recovery_datain()
and iscsit_handle_r2t_snack() reject a live SCSI command, dropping its
reference. Queue the Reject on a separate command instead. The
connection now stays up, so allocate that command without waiting for a
tag and close the connection if none is free, so repeated bad SNACKs
can't block the RX thread.

The issue was found by OpenAI GPT-6 (Codex) running Quality Playbook,
an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix and this changelog were drafted with OpenAI GPT-6 (Codex) and
Claude Opus 5.5 and reviewed by me.

Fixes: 3e1c81a95f0d ("iscsi-target: Refactor RX PDU logic + export request PDU handling")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: Allocate keep-connection Rejects without sleeping (tag exhaustion
found by the Sashiko review of v2).
v2: https://lore.kernel.org/r/20261202165734.51018-2-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-2-bugs@stellman-greene.com

Tested on Linux 7.4-rc5 (fe6ff8d5d675) plus the prerequisite series and
v2 of this series, in arm64 QEMU with KASAN, ERL=1 and
default_cmdsn_depth=1: before this change the 40th out-of-range Data
SNACK got no response within 3 seconds; with it, the target closed the
connection.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c      | 22 ++++++++++++++++------
 drivers/target/iscsi/iscsi_target.h      |  2 ++
 drivers/target/iscsi/iscsi_target_erl1.c | 16 +++++++++-------
 3 files changed, 27 insertions(+), 13 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index a8d44ac00abb..780adb06970e 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -784,14 +784,13 @@ static void __exit iscsi_target_cleanup_module(void)
 	kfree(iscsit_global);
 }
 
-int iscsit_add_reject(
-	struct iscsit_conn *conn,
-	u8 reason,
-	unsigned char *buf)
+static int iscsit_add_reject_common(struct iscsit_conn *conn, u8 reason,
+				    unsigned char *buf, bool keep_conn)
 {
 	struct iscsit_cmd *cmd;
 
-	cmd = iscsit_allocate_cmd(conn, TASK_INTERRUPTIBLE);
+	cmd = iscsit_allocate_cmd(conn, keep_conn ? TASK_RUNNING :
+					TASK_INTERRUPTIBLE);
 	if (!cmd)
 		return -1;
 
@@ -814,10 +813,21 @@ int iscsit_add_reject(
 	cmd->i_state = ISTATE_SEND_REJECT;
 	iscsit_add_cmd_to_response_queue(cmd, conn, cmd->i_state);
 
-	return -1;
+	return keep_conn ? 0 : -1;
+}
+
+int iscsit_add_reject(struct iscsit_conn *conn, u8 reason, unsigned char *buf)
+{
+	return iscsit_add_reject_common(conn, reason, buf, false);
 }
 EXPORT_SYMBOL(iscsit_add_reject);
 
+int iscsit_add_reject_keep_conn(struct iscsit_conn *conn, u8 reason,
+				unsigned char *buf)
+{
+	return iscsit_add_reject_common(conn, reason, buf, true);
+}
+
 static int iscsit_add_reject_from_cmd(
 	struct iscsit_cmd *cmd,
 	u8 reason,
diff --git a/drivers/target/iscsi/iscsi_target.h b/drivers/target/iscsi/iscsi_target.h
index f4addae2aae4..6c31fbe58588 100644
--- a/drivers/target/iscsi/iscsi_target.h
+++ b/drivers/target/iscsi/iscsi_target.h
@@ -30,6 +30,8 @@ extern int iscsit_reset_np_thread(struct iscsi_np *, struct iscsi_tpg_np *,
 				struct iscsi_portal_group *, bool);
 extern int iscsit_del_np(struct iscsi_np *);
 extern int iscsit_reject_cmd(struct iscsit_cmd *cmd, u8, unsigned char *);
+int iscsit_add_reject_keep_conn(struct iscsit_conn *conn, u8 reason,
+				unsigned char *buf);
 extern void iscsit_set_unsolicited_dataout(struct iscsit_cmd *);
 extern int iscsit_logout_closesession(struct iscsit_cmd *, struct iscsit_conn *);
 extern int iscsit_logout_closeconnection(struct iscsit_cmd *, struct iscsit_conn *);
diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 44b851e4a602..312e0502b9f0 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -129,7 +129,8 @@ static int iscsit_handle_r2t_snack(
 			" protocol error.\n", cmd->init_task_tag, begrun,
 			(begrun + runlength), cmd->acked_data_sn);
 
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
+		return iscsit_add_reject_keep_conn(cmd->conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 	}
 
 	if (runlength) {
@@ -138,7 +139,7 @@ static int iscsit_handle_r2t_snack(
 			" with BegRun: 0x%08x, RunLength: 0x%08x, exceeds"
 			" current R2TSN: 0x%08x, protocol error.\n",
 			cmd->init_task_tag, begrun, runlength, cmd->r2t_sn);
-			return iscsit_reject_cmd(cmd,
+			return iscsit_add_reject_keep_conn(cmd->conn,
 					ISCSI_REASON_BOOKMARK_INVALID, buf);
 		}
 		last_r2tsn = (begrun + runlength);
@@ -398,7 +399,8 @@ static int iscsit_handle_recovery_datain(
 			" protocol error.\n", cmd->init_task_tag, begrun,
 			(begrun + runlength), cmd->acked_data_sn);
 
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
+		return iscsit_add_reject_keep_conn(conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 	}
 
 	/*
@@ -409,14 +411,14 @@ static int iscsit_handle_recovery_datain(
 		pr_err("Initiator requesting BegRun: 0x%08x, RunLength"
 			": 0x%08x greater than maximum DataSN: 0x%08x.\n",
 				begrun, runlength, (cmd->data_sn - 1));
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_INVALID,
-					 buf);
+		return iscsit_add_reject_keep_conn(conn,
+				ISCSI_REASON_BOOKMARK_INVALID, buf);
 	}
 
 	dr = iscsit_allocate_datain_req();
 	if (!dr)
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_NO_RESOURCES,
-					 buf);
+		return iscsit_add_reject_keep_conn(conn,
+				ISCSI_REASON_BOOKMARK_NO_RESOURCES, buf);
 
 	dr->data_sn = dr->begrun = begrun;
 	dr->runlength = runlength;
-- 
2.53.0

