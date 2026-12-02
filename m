Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230657;
	b=T1/ct7AB8mZH3ghKO+IMffvWH4JWfkGmKXWbcNhNXuJpLUYf5A+Ec3Pvc4X/8Wo5ARMp
	 BldcguKixmKgm5ekIs2ZowsS4m3dwsG4Pc5o24je0edC8W6ylJUIndvEaM0q/O7khSKh2
	 kB+4+YvshjTnmK01Ln+clvw0UVdU/+htiSmZA9/KAXbwbm6oPeml9jMz4uwRgg5gV1Akp
	 7DUr6GFRYJT3/VKztY4WzvIrUDSuXhLExjRqZHa0sB5k2iOzSoBdoGGwx9GQ/HA1a+9Gk
	 sYMkOul+eBFNyJ3LWMG08Aaw7c1IE76asBZrGfth+ZeYOp5S0ZbZC+/qLI+pecgVI3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Yd8atSFR7D/hmktjwmsFj3SF1qyML8crBLk8ovZAjk=;
	b=nLJHGQKvK9h2pvq2O8vG/MGMRlidcQFieaDcVtGnBXAvCM8PTkVJ0TpNTbSgRER3vsJL
	 0stoGgnb1DZH6POCxrMpprWPRBfOMp1taq874wCbVMfeh9XEyQu92IM5JTpSgEuQY/Jn5
	 /h7ukgdY9ntae6KD46VIIfsrkh1CU9yRiTmuhkBij3F7kGlwE2t+BXIjkjgQ+6EbrbDZW
	 B1X0c7huzXXp8qfqZHMIlV18HfmzWidQjoWjRtwP0BgGPAjX8emBvhhm30FLI1eWz+bs2
	 5MvqTosbQ4Q38GS6Ep/2qLC2l19TGHPqDaDz52QCIjxq+wBf1wCv0XGsdbDmR4WDPyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S9xgDk91;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FAF606A684
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 16:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09FAF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S9xgDk91
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94962d80d34so740745185a.2
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 08:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230656; x=1796835456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Yd8atSFR7D/hmktjwmsFj3SF1qyML8crBLk8ovZAjk=;
        b=S9xgDk91YisJLZ8Jw1s+a4wtMJa58vMwBrIutvS+6GpxlBb/arazAu4x2xpHXAemws
         1ynbnHggKiBHHuIFk7GxA+GKD6V/hdpTMQE5t3ekTTY+og+SX6HaP7m0/DOsVZSm3DvU
         i7FuoRBna0FHH0XCgtwWyA6xxUAfN5aq8SkOJSEm8EKypg7/mEe+JLj58RFcAPehYCPQ
         /bOUwraqY5F/NdbxK025dn9h2TRA4A/NbAq/BpAyXeSZYdBwrnfD3+HUS5UT1nWncMmf
         JBXnMwotDVyQNHDdXtTRxcP6uHT+eA0S99n/WIKFk1YukJxd6tYpjk8qVbhKn+QYHAMV
         KT+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230656; x=1796835456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Yd8atSFR7D/hmktjwmsFj3SF1qyML8crBLk8ovZAjk=;
        b=0ozzAOH2Abh4gBVkmR9C79FnQ84C8raXeFMt71+mF/JVLZDy7YZvGVzcaeoCuR731+
         pM5TaZWPfv3rj4A1OcnUi7cOORSH86D82pXHVGD8DHWB+Dx1KMgihqY4UfdskjbIRV6k
         iv3E5BKsdf/yNKi7J+pym1cUpfkkMrUqW4yscUSREGaJXCGSEoxw1vM7JgP52Yehh+Ya
         eQnn4ekm6kqmVPohCXV+lj6AU356Vv9Xvc1X2Lt9fhZoPdsXTJrgxu6Ohw71bShmxRvG
         /bzLGMeabadtybayyTc1ttj4iSX13w6XYobsf/vBrvI5odVrzp1ZkjmhHS1/KIxsiZFu
         RzgQ==
X-Forwarded-Encrypted: i=1; AL+hErHEmHs73pAsYDMED7chICuhMxGPhgRL5yf2qoQjkIjO1UoiBmIkIQ9+XafRlNDhndCLH0fAscJnCB6+@vger.kernel.org
X-Gm-Message-State: APuU4Z+kwudJXDjdkRpinr7WYSD2II9ey8gZ1KWpE8kXIEp2e0qagYC0
	bI4wVoNPgM830mC21hS6LqWWX4myJvZH19jB126N5NTkigpn+GL5ZsJOiixdUH9COiM=
X-Gm-Gg: AZFdTZfO9I+YbMNPGDqpdtPvBw4YcloH6h1nmEA5Os+Mlzo3laSg1FmWuyzQ+rx4sWB
	7Lhe6DwGlA1Lew2YjVQHXQHKNCqtqDRrhuHo7RaSQfmQrOWBbm9/7YVjdV8agZ1vlrH0oW2BZF4
	xQXMYSZAjD1LIfTZtIEj9rXcy4CINh9yKjFH65ePmAFlG/mg21FmW4ZBiuDNIKjRpil26CDFr91
	un+/zjWMJtjnln36eYpphKQefWk0esWpuerl9/ugPycCJ7KDOQYSZiEud/FdKwJxPxf4Up6xfaV
	6P80xLPXkNAlWpFPK2AMq8CPnae8cTd+4cCW83Vxnikqtd76NwgYZbjcFSCBg4JveX1jIu60J7M
	CpqoVmJsokXWjXGQeWers/5rgwT3qqBfj/Y7wHRrmV4K3wm9CkC6xGKxkb0znpV1lDLLQJaAH7y
	N7/dCURbHag9RkOKeF4H6zr3Zw9QOF0QdJ6NOcHojPycYd3irSi9QnUyBIlz1PKwUZlNki3UyF5
	tnMvHFEo16lz/NNOWJmSiw7+n3zWN6P8CzEli35kKrwc1Uxw5QGqprjopOpXEuyZgO191Sk8FYx
	CdezDz6ib/VcLTN+9qvCJ/82ot/+xmQI8YMksa/Go5hLYgy9vIu/wPakrq5pJ5HQ/3NJSL/vAnv
	1
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id af79cd13be357-949ba9b991fmr8012507685a.15.1796230655716;
        Wed, 02 Dec 2026 08:57:35 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm3127063085a.36.2026.12.02.08.57.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:57:35 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 scsi-fixes 1/3] scsi: target: iscsi: Don't drop live command refs on SNACK Reject
Date: Wed,  2 Dec 2026 11:57:32 -0500
Message-ID: <20261202165734.51018-2-bugs@stellman-greene.com>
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

iscsit_handle_recovery_datain() and iscsit_handle_r2t_snack() call
iscsit_reject_cmd() on the live SCSI command that an out-of-range Data
or R2T SNACK names. That drops the command's reference while the
command is still in use, and returns -1, which closes the connection.
Freeing the command then underflows its refcount:

[   23.364112] ------------[ cut here ]------------
[   23.364117] refcount_t: underflow; use-after-free.
[   23.364126] WARNING: lib/refcount.c:37 at refcount_warn_saturate+0x110/0x1a0, CPU#0: iscsi_trx/501
[   23.365350] Modules linked in:
[   23.365548] CPU: 0 UID: 0 PID: 501 Comm: iscsi_trx Tainted: G        W           7.4.0-rc4 #1 PREEMPT(full)
[   23.366156] Tainted: [W]=WARN
[   23.366346] Hardware name: linux,dummy-virt (DT)
[   23.366634] pstate: 61400005 (nZCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[   23.367060] pc : refcount_warn_saturate+0x110/0x1a0
[   23.367364] lr : refcount_warn_saturate+0x110/0x1a0
[   23.367679] sp : ffff800082c17ae0
[   23.367892] x29: ffff800082c17ae0 x28: ffff800082c17b00 x27: ffff0000ee3db000
[   23.368347] x26: ffff0000ed32a000 x25: ffff800082c17ce0 x24: ffff0000ee15ec00
[   23.368796] x23: dfff800000000000 x22: 0000000000000000 x21: ffff0000ee3db304
[   23.369262] x20: 0000000000000003 x19: ffff0000ee3db304 x18: 1ffff00010582eae
[   23.369710] x17: ffffbd0874ecf564 x16: 00000000f1f1f1f1 x15: 00000000f3f3f3f3
[   23.370212] x14: ffff700010582f3c x13: 0a2e656572662d72 x12: ffff77a10f045412
[   23.370684] x11: 1ffff7a10f045411 x10: ffff77a10f045411 x9 : dfff800000000000
[   23.371145] x8 : ffffbd087822a08b x7 : 0000000000000001 x6 : ffff77a10f045411
[   23.371603] x5 : ffffbd087822a088 x4 : ffff77a10f045412 x3 : 1fffe0001dbd0aa1
[   23.372068] x2 : 0000000000000000 x1 : 0000000000000000 x0 : ffff0000ede85500
[   23.372521] Call trace:
[   23.372685]  refcount_warn_saturate+0x110/0x1a0 (P)
[   23.373003]  transport_generic_free_cmd+0x2b0/0x2e0
[   23.373316]  iscsit_free_cmd+0x80/0x14c
[   23.373563]  iscsit_close_connection+0xd48/0x1848
[   23.373877]  iscsit_take_action_for_connection_exit+0x17c/0x314
[   23.374310]  iscsi_target_rx_thread+0x1e8/0x260
[   23.374607]  kthread+0x36c/0x420
[   23.374819]  ret_from_fork+0x10/0x20
[   23.375047] ---[ end trace 0000000000000000 ]---

Queue the Reject on a separate command with a new helper,
iscsit_add_reject_keep_conn(). This changes existing behavior: the
connection now stays open after these Rejects.

Fixes: 3e1c81a95f0d ("iscsi-target: Refactor RX PDU logic + export request PDU handling")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: no code change.
v1: https://lore.kernel.org/r/20261130062812.56660-2-bugs@stellman-greene.com

Tested on 7.4-rc5 with this series (arm64 QEMU/HVF, KASAN, ERL=1, no
CHAP): out-of-range Data and R2T SNACKs got a Reject (reason 0x09) and a
following NOP-Out was answered; in-range ones were retransmitted.
Found by OpenAI GPT-6 (Codex) while reproducing another iscsi-target
bug; the fix was drafted with OpenAI GPT-6 (Codex).
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c      | 19 ++++++++++++++-----
 drivers/target/iscsi/iscsi_target.h      |  2 ++
 drivers/target/iscsi/iscsi_target_erl1.c | 16 +++++++++-------
 3 files changed, 25 insertions(+), 12 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index a8d44ac00abb6..91c95ee314d1f 100644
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

