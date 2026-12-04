Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409803;
	b=or98U0JxIbfq/N2Q8DigxLQALukjMuT7OvufjJeg63Og1Ht1RmgWb9ntCqV/fKa5Ie8w
	 aiydkfr6LPYHwNalfHQdnHoJdnfYMpNTTz7UCzMoV4Jb3ePKBdM3mtAw2Od6G9VKG/S8m
	 ZMmPEUi1Yjl3obwMWUci5UPaJcjZs8WO3EgaDduzZt5fDSsd9EzcaxR7veZ8TUbryiy1z
	 3/K0Kt8FEKOWXX6RKEJLmUzkOXhAVscNv5DtAFLPIgQJVHTzjglrU6wRMLMNHfEWNDm0M
	 CMLtKBWsH+buyAawg8/shzeLA/w2HlmxF1FCV3OvqoYFdlhf7+nmt2uxCimjpTNeMTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UcQOv6d+Up+Hwa2saAkIME1pzQmGGAaPyN86wamSFMQ=;
	b=sFAXp4Y221emnAhnvVoLMViuRhC7Z5j5gbDOUpca7DuPE/irKA1GaJK3fLZiEzZnbIGI
	 r7Np/yu8Z1+JVYWk2u0Fcy2h226+1c2GHNYlhNo6cASRbfpTRvr81cTXwT69qP1tbpFkg
	 niSauI0NyJpai+9DO2k/39/aq0Y8qqIDnwvhe8tGsENcJx/s0eYcbHLwXRnHIwwXcElk5
	 X1kYxVkiYmzhfAz7OGJSQmJtMo6Ast/2tRgqjEvFmYyPKBe8TTHGwXz7yQXlbQ6UUOjFV
	 KqY1Cl08tJOjaj8YPb637MkLJDHrAYHvnvPobd7ek3gzZebD4VKEU4fXyrXLz4JBygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gcb+wgXj;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A6C606A33C
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 18:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A6C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gcb+wgXj
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5363316fa0cso14290501cf.3
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 10:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409802; x=1797014602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UcQOv6d+Up+Hwa2saAkIME1pzQmGGAaPyN86wamSFMQ=;
        b=Gcb+wgXjaJWbyMFnLzKb7VYS7UTldHz1DiJ7A8tGuFeNct599C0mrmtKA+FnPC2owo
         yKiddP/b04Cq2vbyFnUw/fA5q2Q3CRufS48CyyMNk/TOsqHI/lJnlUJegBWVHGaXWrpr
         RHZKg78P8xlAEpCMKcedJhyHJlDL/5ZGoczGvNglujKfvIcYdIGpAFJlx4EET6mCoiP2
         iJB+yhxRaYKxE8xpsuiUCocQkf5ZKNAIcw01uByBad3GYuefo/XY++tjoIghUbTb9nFY
         TeXCKoAYcTKf6J5o9hVY9svn2dD22WduNztM2u+jNN2Us84K/O3h1SNlz+ElHPgSdMiQ
         fruw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409802; x=1797014602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UcQOv6d+Up+Hwa2saAkIME1pzQmGGAaPyN86wamSFMQ=;
        b=YC2NGcMJInxcrbG1BBI+oRVKGgq6D9QVDTZ1AqP5Z/sD2EEYCBxj3j1cMzNARp4F9b
         dVS2ni4VW1Zwr8W4E0DgUYD6/tmXqHrSjpke2LMzq2L1QMTrb3ikRvWIYcmqwm4uQbBO
         7ij3U5q/N+A+muS7qjWHj2TFAOdN+sJ5KnyHCcyves+sQbSOXt72WM841/+P4M9cchrq
         0GL4HDo2n1fRm2+9ew+mfpuuhriPMmWn6oQJznNxjfnPr3HymPsnhzRBpFPtAsVrWqk0
         LOmBba8FwCuVPqdYjYh9YfuxxJyllmqLlXcPnC01X0RN3n+K+pD7sCj4Ptp4OetdMqUJ
         ZYzA==
X-Forwarded-Encrypted: i=1; AL+hErH3Me5Pr5usDNrc5XXYLAMNmMdZro/ZixA0QmeSVfw+xWMJ+Xej95z9WCrRrOGZmZkLHrNZbh+bwcWV@vger.kernel.org
X-Gm-Message-State: APuU4Z8ITuT9lNEIgHFK09mvwpnQ3E+XjVDVHo7TmFinndBaruk8PWgJ
	PAVSGv0xAv40CY+aCuAFc3c+l1jrBNuQFRerppb4yf/QfXoKGFOeZDM3RPCbYmxTuNI=
X-Gm-Gg: AZFdTZcFg/EcGAVfidjZ2fH9bj9ESp+MDQLPX8ueHIJULT5L2WpKuWPxbtY6iUbB8Io
	VmYJRJQPS6ZRWtDY8YGVi84VTFT3GOX/tmB2cif7WsVp0y3WBQtMGTAMKrUze9UMiLfOmG8E8vK
	tnzTAcMRJQhsY98Ls3GRXEs294FJR0eVLI7QjyW7Ivtdov6Ck9LAXBPZuPKBep0cDWXXukS0lIP
	X7HfX9s2vhfO5flW+iRmYLO7YO0FSsZ3e6o0tnpaaVchNaoHI7h1UbLMh/9I43b22eQCCl4AmTG
	TBbu3O+hjar5eo7B3CFgp4VfnsljXpA2MAZHS0hugKAfGerxI47Wyv1iF7xonLV9HHWE/zHllf6
	IK5R8BrxlLmgis4VDrfi88cdj6a+kJYYW0ZuDpDDxXiFf4KKzbp0sbWsqoZFK45RPF+aBdjKdmS
	OWGVfFhzFiqBmItmz1ikA7WO0QJkkXlHkDMZ5OUba5iRHZE18boxHt1wsFwnbM8fD2OI+PEH9iA
	3LwMX/ogY/mbReoOKHK/d8Z/Y9srZy8qzAcz1tBrN4yZ0FV7dXpZEDFz/dhVjh+rLdha0uIojtP
	r4wDEklGBmpCmFebO5ebdr0OftGSqzgRhP6vqgEU4s2KbLDduGsOqA2e68x79hPlGro/oFEG0r1
	krfFsqqCC6WfTD36e9PJ8
X-Received: by 2002:ac8:5f0f:0:b0:55d:3122:d2d2 with SMTP id d75a77b69052e-55e38598769mr61630351cf.2.1796409802200;
        Fri, 04 Dec 2026 10:43:22 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm26838331cf.4.2026.12.04.10.43.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:21 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v4 scsi-fixes 1/3] scsi: target: iscsi: Don't drop live command refs on SNACK Reject
Date: Fri,  4 Dec 2026 13:43:18 -0500
Message-ID: <20261204184320.71059-2-bugs@stellman-greene.com>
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
v4: Drop the keep-connection path after Sashiko's v3 review.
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
