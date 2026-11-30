Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020096;
	b=MyQXD+QQkJqlz2bZejsAqbYv21RB80lV4DaB+cwziiNf0gEqa0ngqZUh4+oVLvZILltw
	 5oTZsOO/Zu1ldglYoxpzD7VYGwMNDd5auDrv1ik7He2GJd57uth9lK8Tkj84ZFxuDneLb
	 S/9x/vjx7NpM1seiv+3KpOMYBC00i99kuYdvY4IOe75Y32ckGaP/fzN3dJ6L41ZuOVi8k
	 uJR/TPMWpC4NP81rvq6IlahpA2ayIQ6GuvqzYlg5ydTjgY3d5RixFU/aCkw+c9jwXqTDU
	 cvOiiA2eWzdxOLKw0TQ9dsJqlqN5hD6VvI8L+0+fWU+QCpNIHH5zULOz1Bu8CXBI31A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t6rP1nRDLfROBcexHYBAc59iAVKkIDzAPWECFXzqR9k=;
	b=DcbUtS+HFKJwbTRhninPBJvbcq8oMtmxDomA++kxQ5WdbsFNKoN0GeHvQ9SsQMOP6CXW
	 YdvO1HZqrlUVtpaK1XajbxoX29ciZWlEdk0hYhhjQG/Y/e9kVYw+sLqnb8gH+xxJ4ZNaq
	 r4mnQWkAEH1Py/QW1GlCb5dzZyVlmdGJfqd2mlRrWb2v0raHvUT4zAf0uox+Fj7DKMzMH
	 9lEwcLXslSxaZtLt9n+nON/jSYZL/c6iho+fSqPGOYxNzbOan2dw1oiT5J238fdcEw8aS
	 i5/1e3TeHOgf5h/roEMXUwPCh7l2zBbh3GQ5/WKSo3EHBwhtmbDg3K0NYR4n+jKadFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uNw6yzmL;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C83606A32F
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 06:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C83606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uNw6yzmL
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9213e130a16so59410976d6.1
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 22:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796020094; x=1796624894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t6rP1nRDLfROBcexHYBAc59iAVKkIDzAPWECFXzqR9k=;
        b=uNw6yzmLjlLEyUI/oJt86+GZDnpuoUzTtFxmvIh5kSyJw+87IoU9EmzgKp5lasw3UP
         ypddahQ/U2sXoLjnhXiZ60kOIXmllMbrRaq/G07fbChIs74A0tvqzrAZN/T01KcwZzPK
         dQoU5rMNHBMxnomnshJ/D3thVbYjvSzdbQ9xF8T5mLNjx/M3uNIilKBlgaWqiMf1LBXv
         5jbBLVVY0Uxi+edq6n3h+Ca+x0S+HZrKKQulG+ieDoZXctdikViIUCFZT/tagbkZ19K2
         eQXw9d0MOeai7lN8147uLVfnJVs5/dmx6h0mVym4oNLfdAiOYm5IMGtIl6t1jP3sGZSk
         xirw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020094; x=1796624894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t6rP1nRDLfROBcexHYBAc59iAVKkIDzAPWECFXzqR9k=;
        b=VH504V6E4u7bCL6VZGoV59YtnufwoDH+wdpqKhjW3jAOzpCkpqzb3UNUan1O0Axfzg
         mXDZBaw8TbRbywsoii/OIpaiZNW1kmg4T69zHJbf1/qIIPyxSoPKtxsVYXs+WayShqVi
         FNPeBW9LUtCaRNeMSQqkqWR+td4ufTT+KV7u9qeFn6mO5ArG3EyLEVcYbGol9HwauJa7
         KMc+kWttG9+d79V3aAQUkGgRAqSdb98Tc8JjoqCdwwlPtLxRNFKsYaUN+ZlusT3GzADG
         xOErYkIRWwQpDcLgOWqIWNHzcF5pqSTyQiCSufwpiOVNs7Y4qvEgVQSpVwopEO/9Xpf2
         GxGw==
X-Forwarded-Encrypted: i=1; AL+hErENNBlBqnOmlzc77vuJPRg3qTaYjLUUtqqo7s4CSjz4I5MRqHF7Vb+8UkhAKl8Tv5RX5sU33pUb3CYn@vger.kernel.org
X-Gm-Message-State: APuU4Z/7dF4KmO9t2ixDm++ZL26G9yng0agMBIljmn4OU2awYWGLiEkk
	UP39l1YbBMHX68Yjlr5mg21QkaT9shF/aJsL08R/yVlDL3X6VuyBdtn5gFAGjypriFI=
X-Gm-Gg: AZFdTZeW430DyFw3DzfJvpJEPBHv9LbazvGgmtfJTc1zzJbhksVh6vg01siK14Ls4y2
	F3I4btpzH0jfJ8tnygduRn4l9KEAwvXTGopobtE3+qmdWP38nAVvgDNUNt3HTkH0XHMeWrc1X6q
	cbA1cSVT3BU3eRyJx1JALJ4UxRd6da0XxbIuQvRMaWo6fw4ooG+W30G9tgAg4xTmY98vDB2LTDn
	0EIlKdfVGZdY8RhGmyODDIT6PSAX2xwVDelKoAXFaX5Gj6aHuccNZuuBAoXt3kBW/qteow3BNBh
	hXhydp61gXVx7htRYQNr/6ju+MWU4XxNdSXTHYUhsPliio2ZiAkJLIFtRr7xbPkYqtUVafpaKJv
	ZWBSC5IE9W98+3MRqm19cLsq8jwW0OnZLegTfANkJqpCsQpVpK3Ja0HPAFiTFwXCTODsc9Qpc8C
	QDY5kNt8ZiUIxmEwRklwuddXE+cGfryr26ejcb7yiu5MsyofsCvxTBoMir8B3T1I/5yEQ9eG24+
	CFMMIGsJWipt7tI16hjmoC7KiKy6Hhr/x0xcedV/XkVzV1Uo284qv7QaNZgsLlZGLn+rlesxhBG
	6G/F4jf3oIvQRKAG8/NRbvZwrdWUYptchy+PqpRSzbUHkJ5Bg7qllJQnA2ut1/H5sB35Ei0jytz
	sQQ==
X-Received: by 2002:a05:6214:4e81:b0:921:2e16:c325 with SMTP id 6a1803df08f44-92134aef10dmr520415506d6.26.1796020094548;
        Sun, 29 Nov 2026 22:28:14 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d2322sm291336806d6.19.2026.11.29.22.28.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 22:28:14 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH scsi-fixes 1/3] scsi: target: iscsi: Don't drop live command refs on SNACK Reject
Date: Mon, 30 Nov 2026 01:28:10 -0500
Message-ID: <20261130062812.56660-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130062812.56660-1-bugs@stellman-greene.com>
References: <20261130062812.56660-1-bugs@stellman-greene.com>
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

An out-of-range Data or R2T SNACK makes iscsit_handle_recovery_datain()
or iscsit_handle_r2t_snack() call iscsit_reject_cmd() on the live SCSI
command. That turns the command into a Reject and drops a reference it
still owns.

Queue the Reject on a separate command instead. iscsit_add_reject()
returns -1 after queueing, which closes the connection, so add
iscsit_add_reject_keep_conn(). It returns 0 after queueing and -1 if
allocation fails. Use it at these call sites. This changes behaviour:
the connection now stays up after these Rejects.

Tested on arm64 QEMU/HVF with generic KASAN, loopback iSCSI, no CHAP and
ERL=1. Before this patch, on mainline a30be8b2de97 plus the two patches
this series is based on, a Data SNACK with BegRun 0 and RunLength 64 hit
the WARN in iscsit_release_cmd() in 10/10 runs, one of which also
logged "refcount_t: underflow; use-after-free." An R2T SNACK
with the same range hit that WARN in 2/10 runs. With the whole series on
mainline bb13fcd7f438 plus those patches, both SNACKs got a reason 0x09
Reject and then a NOP-In for a following NOP-Out in 5/5 runs each, with
no warning, refcount or KASAN message. In-range Data and R2T SNACKs were
still answered with retransmissions.

The issue was found by OpenAI GPT-6 (Codex) while reproducing another
iscsi-target bug.
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Sonnet 5.5, and both were reviewed by me.

Fixes: 3e1c81a95f0d ("iscsi-target: Refactor RX PDU logic + export request PDU handling")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c      | 19 ++++++++++++++-----
 drivers/target/iscsi/iscsi_target.h      |  2 ++
 drivers/target/iscsi/iscsi_target_erl1.c | 16 +++++++++-------
 3 files changed, 25 insertions(+), 12 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index de59169775afd..93670172f4ebc 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -784,10 +784,8 @@ static void __exit iscsi_target_cleanup_module(void)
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
 
@@ -814,10 +812,21 @@ int iscsit_add_reject(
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
index f4addae2aae45..6c31fbe58588e 100644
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
index 44b851e4a602d..312e0502b9f0e 100644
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

