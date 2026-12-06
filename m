Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574763;
	b=q7ve2Stw5amfBdJTVL86AuNaFUoOFG9faN5X0ycrWvSAOZV0lDaLx1Outak6gDlBw+Fp
	 TDvX1Sh6SsSyjETF8bY1YLmHO10JFYVcmMQjBqeyEGWLEQwW9TYOLBgFAoyNK9yWYDtuy
	 v/Q052pOk7w3z0pZ2K6P14+9pDD/2IvF/5w9h1Rpv6izMMhgYcCmPIWA3/mxsFng2vMd1
	 bsZkSYu6wVz8e4rZ8Uby9+GejEW1JkrAibJcI/UTXfaPNIBrW3kY5vnpA5wcq4hhQdkjN
	 GknpeNnNyGR41OPTkacPUXw+sRSfJJCTxcrVGOPk/z7i5d56HcEV/2v1EkcRnf0dVPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T/nevU1NN4HkvxL0Gfqwu4uWLEPPJMV6drfUZfCqFww=;
	b=hcbmnqFzrCywSm7fF0ysrbkwg9CHYS/cDAZG4X2OAreqXuQUGZ6zMf4bCX3SGIJrAYgB
	 H9qsM3ruPlLr/0vDVoyaQy1Fx4RpCrJjH11H41F/WS/BIXJwTPMSCyaJURhEPe4iL+YGt
	 lohgICgCqWfNug/GsMFyfJfe6YqrdAxcDDrz5L5bJwQ23hY8TTyc/sVDiKF4R/l06ZjLa
	 maPqUpceUKDMd9+quoxJ1DdiwsTMXXa4LFDIF0Gp8NS3/Q2mVL9Z4YKPAjqYLounqhmyP
	 EgomDPOaI5Jyprm+4/R4UE72udnJqDl8bko140yjLUDXNr1a9FRHgQ13eEBQpnAoF4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mNaMQiwE;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7040606A324
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 16:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7040606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mNaMQiwE
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921e7e4b493so28685456d6.1
        for <linux-scsi@vger.kernel.org>; Sun, 06 Dec 2026 08:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796574762; x=1797179562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T/nevU1NN4HkvxL0Gfqwu4uWLEPPJMV6drfUZfCqFww=;
        b=mNaMQiwEtABxyiphVwJzcxqtkznjPhIHB9yvMKqPGNhBoLYcR5BBUy8HYb3gM5NJz3
         kd/zWYa1JCD8+Saf5EJsACghlPysHG3JX+SDspSC6ArpCkYARljv2OaSpI1zhFZ33I2P
         p4hCyVKdi/j5RUnKAUG8sPduGgUNdnY0Vd8P+0pl7AxqAarcVRoEeCD3FrtkrWgtUotW
         ul1RNycHuJEwfh+t62BB/WgD/rmKLADsLapq0wP/u0Hmol6CPgmAEMJEkNVmdZCjOmbW
         Diukd/4rh0uqYWgyvyMwC5TmPICWMTydeKQa0macCQpzjB4TcPdMcSqXauGI9BF7O01v
         SvoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574762; x=1797179562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T/nevU1NN4HkvxL0Gfqwu4uWLEPPJMV6drfUZfCqFww=;
        b=fVrnTJ3T/qvin+dKqKeMjoRbmO0yPBmgwgFikm38i2d+mRF0KetBa/93ixaLuIssDZ
         25pNTjpKXSZklWBLhyg9dQG4RHthHtt5c07saU+tt+eisObBeL1tGqOTd1eii/JbvQGc
         Rvv4rP0lXUfDVZn4JIxymg3eMBZ+1eZvXii1RIKFgswI4OxaA1mFs6XUuAKkY2xMo26a
         QmrNpGiQfkjcKOLDxdMB5ml5ZCGd6qyFU2n3BdcGehQsXbCwafFN0tWuATHvJK4ykgWj
         jKlat2mC2Sve7QwDdM7XsRwRlwEDzrpYBgiEO3g89V5WbfYzKWkNX1fEXs9rvqLiYT/d
         2wYw==
X-Forwarded-Encrypted: i=1; AL+hErEpBDBc9JqsMBKO+z6N6CA7oxWvSo1Bu9bvcr6n2xGieGyZHLmqYJY87U93qZK9s/sSay7q2HBTWg3d@vger.kernel.org
X-Gm-Message-State: AB4q+uEYoaJE23YSproIwbN5WQRbZTvYv+pa+a9Sass2aWReOjOxINPx
	Wr/2PscHGCWb/pYjOYsxzIzzgGMBLtrzM5NqHFz7q2qpQKbeRBMU6eEKrkDpNlPrtSo=
X-Gm-Gg: AZFdTZenqWJ5mZ3N9KbvEPqAbZUZ1do7x3wH5FgIO3b3F/RmmupLO7l8EXL2cdTGgpk
	H8SbS2EehSb7GMvHez0hWzPvCHMsTSFdgDCBzKvyvVK1Btx6QO816djUfi1sUdxn0ZRte/xfH27
	vEBt3is0kqKk9tvA0OS5A4XQW5MzHJGBA/r1A6QX2m9MyJbtZaKa0JcAu3PZjElTQvmEzXYY1It
	N8muaPk+VOj+2oXyBhEWdEgmh2OuhW3uCfsio1orKVN06hmvWuyNRH2pQK/BIhqt9RlHHDVp/5b
	ypKqhhaqx0BLuGCRE0gdg4E6v3UAS96g1kXOsNaKCLZ/QGos6IWnuiDOJCqpB06sBQvuGqskvvq
	7uQKAx11QIu0/Vq8YA3Jkr9Yvv/lhyiyPn3p9ojBQIDoRPSoCiz9kpzfbrZDnGycLHVoZXttsRN
	BY+LgDt0k9+Pvtq9LYKZWQJu/4S+F983qk2YJNTPLxdTSHxnlUAYuTqhHQMy2ihLngFL07A6JBV
	Lm/JrjIDD7jm5sa6xnLj3p+by86cBCqPOb0rgLvurLzWtG+VC1PQZ+rUmyDSd+RmzgyIZrunIkP
	eUHZQM6FI/8Iv51uh8DQ2DE9gB1m4IbHBAKXsKjJOTvAlAZY3VOF/m6KXjpioJRIwbCwlSgysTc
	l2w==
X-Received: by 2002:a05:6214:3288:b0:921:dc2e:f9dd with SMTP id 6a1803df08f44-921e267e9fbmr112299536d6.19.1796574761735;
        Sun, 06 Dec 2026 08:32:41 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a0a9:e75f:a076:a29c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057db21sm70843306d6.18.2026.12.06.08.32.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 08:32:41 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v5 scsi-fixes 1/3] scsi: target: iscsi: Don't drop live command refs on SNACK Reject
Date: Sun,  6 Dec 2026 11:32:37 -0500
Message-ID: <20261206163240.88044-2-bugs@stellman-greene.com>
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

Out-of-range Data or R2T SNACKs make iscsit_handle_recovery_datain()
and iscsit_handle_r2t_snack() reject a live SCSI command, dropping its
reference during connection teardown. Queue the Reject on a separate
command and close the connection as before.

The issue was found by OpenAI GPT-6 (Codex) running Quality Playbook,
an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: 3e1c81a95f0d ("iscsi-target: Refactor RX PDU logic + export request PDU handling")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v4: https://lore.kernel.org/r/20261204184320.71059-2-bugs@stellman-greene.com
v3: https://lore.kernel.org/r/20261204054748.45560-2-bugs@stellman-greene.com
v2: https://lore.kernel.org/r/20261202165734.51018-2-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-2-bugs@stellman-greene.com

Tested on Linux 7.4-rc5 plus the two prerequisites in arm64 QEMU with
KASAN, ERL=1 and default_cmdsn_depth=1: a bad Data SNACK got a Reject
and then a refcount underflow before this change; with it, the
connection closed with no Reject and no warning.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target_erl1.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 44b851e4a602..20eef05400e6 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -129,7 +129,8 @@ static int iscsit_handle_r2t_snack(
 			" protocol error.\n", cmd->init_task_tag, begrun,
 			(begrun + runlength), cmd->acked_data_sn);
 
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
+		return iscsit_add_reject(cmd->conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 	}
 
 	if (runlength) {
@@ -138,7 +139,7 @@ static int iscsit_handle_r2t_snack(
 			" with BegRun: 0x%08x, RunLength: 0x%08x, exceeds"
 			" current R2TSN: 0x%08x, protocol error.\n",
 			cmd->init_task_tag, begrun, runlength, cmd->r2t_sn);
-			return iscsit_reject_cmd(cmd,
+			return iscsit_add_reject(cmd->conn,
 					ISCSI_REASON_BOOKMARK_INVALID, buf);
 		}
 		last_r2tsn = (begrun + runlength);
@@ -398,7 +399,8 @@ static int iscsit_handle_recovery_datain(
 			" protocol error.\n", cmd->init_task_tag, begrun,
 			(begrun + runlength), cmd->acked_data_sn);
 
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR, buf);
+		return iscsit_add_reject(conn,
+				ISCSI_REASON_PROTOCOL_ERROR, buf);
 	}
 
 	/*
@@ -409,14 +411,14 @@ static int iscsit_handle_recovery_datain(
 		pr_err("Initiator requesting BegRun: 0x%08x, RunLength"
 			": 0x%08x greater than maximum DataSN: 0x%08x.\n",
 				begrun, runlength, (cmd->data_sn - 1));
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_INVALID,
-					 buf);
+		return iscsit_add_reject(conn,
+				ISCSI_REASON_BOOKMARK_INVALID, buf);
 	}
 
 	dr = iscsit_allocate_datain_req();
 	if (!dr)
-		return iscsit_reject_cmd(cmd, ISCSI_REASON_BOOKMARK_NO_RESOURCES,
-					 buf);
+		return iscsit_add_reject(conn,
+				ISCSI_REASON_BOOKMARK_NO_RESOURCES, buf);
 
 	dr->data_sn = dr->begrun = begrun;
 	dr->runlength = runlength;
