Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491279;
	b=TLNudQZqYhEEIfi28tfBxo+9EGmvTdMiPjNTQxxKvo9amI48Tq8AKFgCJHaEx52HKgrm
	 50lDMVP0Goenu7wrZ8FlMKnkLxmW2T31+U5DrewlVRtlpEWOSeD0xMP4yQcsIEPZhCMHV
	 Vsc7vCM9rEH1lpHNcVh3oaou1qzZTYviRBP42gK55/0d1/YEvbGbsdmj1YfBb1DOp56HW
	 zy88neLmwwZtNPFgaRiEO/CFYa1FnlcdnD7nmoh7TcWyHSBd/yfBBbM+2JG9vEBEdGniw
	 5fZpE6gHnyCUuaUQQZpmGzFAPT+dmk60Y0he3nivNbxIs7F2SNPH/bUvNE84baC/BaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gYCu8/kRPk8HeDsVt9OqEZhijDqFWkwZ21f/zWU2Wcc=;
	b=Y82ax102R1GdrRgsAZgHaC//63IizdjdWivqgUjquyvQb5DqVUIL0jsGfXqAIQ/ijhQB
	 7eUpn7KtSKWXD4Qk+f9uQZqyou5F6N1nWxrfQNTkF3tC5B3eXbL9AFuNB3o+le/Qe5cgH
	 KSd1Ko50tCnMlW4aEO/hqB1sXotYM/PWUZU/MgGyV6ChYErcK05BgmYXguupaBEeNwo0s
	 4ZOpwUHqHK1NBf8dbbX5CZu7Vyp6gYllmY84Uohpod8ETvPcuwgDdmra12dfLFcMuOKUR
	 Yuum3tL6FDG+ojgl4opgt/Ml4HjfK5VHR0CR0/qBnAks2gZ2jhRmUQX6e0mONQJNqsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RG6nSgXQ;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E75606A32D
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 07:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RG6nSgXQ
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1b324c772so226913a12.2
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 23:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797491278; x=1798096078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gYCu8/kRPk8HeDsVt9OqEZhijDqFWkwZ21f/zWU2Wcc=;
        b=RG6nSgXQW2jL7e5CQJ0fe+/l7AtF+O1ppwjdGlW4oj4y1eFFZuA0cElgZhmtXP0JpU
         7d/F8s+Xne5rZnfzhhxl/PvLyPTsRCCUHtijhTN5V6laQ+/aBFT82TugYdOTZCZqXn6+
         ZQmO1YiFkrsHK+AqMy6R8GnOgTsLwmeUORbt0U8UhipZSgD48R1cAdmIB3tN5AMENt6s
         OYfph01lc3QgbkCsdZkehpiybxR+qUzAFdYzkIvd8ld721/64l/FAKPwvF3cacq1vSOh
         cnWf8F9t42BhTC1P+lsGsWZL2t/0tbMuXNYeYFs0lIIDLkX7yO3DuJ+mlr3J8UBkA5HX
         YI2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491278; x=1798096078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYCu8/kRPk8HeDsVt9OqEZhijDqFWkwZ21f/zWU2Wcc=;
        b=RQtWAFpg1Nax/77En3cYgew8MgSD/AsiMb99IryHi5WrphBOxP9QPjCXnqffkk+QCX
         OiSB1drCvOhCaWlwn6j9rZm2R3Gkq3LessHHIe3UK+ozplKH8oVNpI132xrVhbZAMdef
         MXAcRtzm1tNRciB7iTFdOCalROK1me5qqVsx2Djx3cHCaZdD1p6LfzjpnhqrBCLETdpN
         W4Bv/a1yc4ixbooxnvluCBwu/sOiXUI7DPZVpHHc9adRizrFVEBsCZofo4cCxPZVZA2k
         tqL4IayvG7LwAcqzecj9hwRDKTJsdfdX0Ma3pJM19mTaEp0RREbaGfAI42irtiNCYxRg
         Uo8w==
X-Gm-Message-State: AB4q+uHevrLKRojEZ0Y0JmNWYwJjS+gDxRkchn1hRN0TJoB95as2Iqy9
	3YZZ/kfW2MT+VDuCaipr/vrOGl4SRGIVyuqfIbQ37dtCNHZ9VPMPN7Lh
X-Gm-Gg: AZFdTZeqFx37JXHq0SQ/4LNvR0OpTD8Ffq5a5zT+W8uDjY/hvQRAGp4z0TW5lzMNgxZ
	iotbUUz78LmTjN7lAIqeSNKdji1jzEIialT4mKgYFCdE/AYy7sDtBq7daxwRDIhYOpBrzVBLb1m
	0qSOWy7OKlilVjgPQvd8sRqIIxakU338FU2OyNtyLXc+tp2L9gv/a/E+t4uWnHrNVias2zgA/KW
	S/X3pwWMHt6Db3NwA21Eid1mmIwoRwkxxGv3yt7yzai4ACiWo/gOpGgHSjgEIJgqlcsm++FDCne
	XgLZc1uz+UxmDuNfahGGLPuq3ZDpp+DHqr0xMYOy3xJFH4Db6PNgGpraosUbr7S1l5CJUhIKmxy
	LEDpGsrUsR25gcG7QZfyM4IHbCcKUTlQ3STtqdvCSsLFpfKxqCMFQ+7wQS4NlDB51g1i0+vaJY+
	6wb/cuIUivowx9Z7sKiFDZkmsFUGnalaklsRfMRoLXbFPwGzG6/RmKWX96cjGyZIXY+6nf2ZKqa
	XH87IrTyxCz8SQiVqkZ9MR4DC/ZAbDev/vOo9Xe/+U4m2wgxH9875n0s1qGDhgs9CuMA1fF0ovR
	blEg56lfr5+CTW9EU+va0rvtwAzg9cT9GF/HUGY01wZAmaA3Jj/fT2f+OJyE/VtYqPnfuqsGP5W
	LbA08Dzrzd+pr6/K5getIzbhUcbm/Vow7X3EJT2cm9PGD+RvBxcqQQvqVNR5Lk3hlcO+8+9HMZD
	Nx9uDfF56YHDctQkIyn1OwZ2bAEWIUULBvuVSWvJEPX3cJVlsU033HIzMx8aFl8LcpjaxzP3NIj
	zgMA3RoE0TTj3OpiTuPJO0ZNTvaJQm3yVoWHYuq/9nlUX5QrPQ2Fu9Q
X-Received: by 2002:a05:6a20:734a:b0:426:15aa:86dd with SMTP id adf61e73a8af0-429e85a85f5mr1232875637.20.1797491278339;
        Wed, 16 Dec 2026 23:07:58 -0800 (PST)
Received: from end (ec2-13-237-147-153.ap-southeast-2.compute.amazonaws.com. [13.237.147.153])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf6be83sm4817820a12.16.2026.12.16.23.07.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 23:07:57 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: iscsi: Fix reference leak of a non-immediate TMF with an early response
Date: Thu, 17 Dec 2026 18:07:47 +1100
Message-ID: <20261217070747.99917-1-sujaltuladhar1231@gmail.com>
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

iscsit_handle_task_mgt_cmd() takes two references on a task management
command: the initial one, and one that is dropped when the initiator
acknowledges the response. If the request can be answered without the
target core, for example a LOGICAL UNIT RESET to a LUN that does not
exist, it sets the response itself. For an immediate request it then
queues the response and drops the initial reference.

A non-immediate request is executed later by iscsit_execute_cmd(), also
when it arrives out of CmdSN order. That path queues the response but
keeps the initial reference, so after the initiator acknowledges the
response the command is never released. When the connection goes away,
iscsit_close_connection() waits for it in target_wait_for_cmds() and
never returns. The session cannot be removed, and disabling the TPG
hangs as well.

If the initiator then logs in again with the same name and ISID,
session reinstatement waits for the old session while holding the
TPG's np_login_sem, and every later login to that TPG fails, from any
initiator, until the system is rebooted.

Initiators usually send task management requests as immediate commands,
but they do not have to, so any initiator that can log in can do this.

Drop the reference after queueing the response, as the immediate path
does. Commit 3fc9fb13a4b2 ("iscsi-target: Fix non-immediate TMR
reference leak") fixed the same leak for a request whose CmdSN is lower
than expected.

The problem was found with Claude, an AI coding assistant, while
reviewing the task management code. It also helped write the fix and
this changelog.

Fixes: 186a96470195 ("iscsi-target: Fix ISCSI_OP_SCSI_TMFUNC handling for iser")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
Tested on v7.4-rc7 (arm64, KASAN) with a raw iSCSI initiator, on
fileio and iblock LUNs. Without this patch, one non-immediate LOGICAL
UNIT RESET to a LUN that does not exist, or ABORT TASK for an unknown
task, or TARGET WARM RESET (refused by default), left the connection's
thread blocked in target_wait_for_cmds() once the response was
acknowledged and the connection closed. A new login with the same name
and ISID then hung, and logins from other initiators to that TPG failed
after that; logins to other targets kept working. With the patch none
of this happens. Immediate requests, non-immediate requests that reach
the target core, requests received out of CmdSN order, requests with a
CmdSN lower than expected, and connections closed while the response
was still queued all work, without refcount or KASAN reports. Normal
I/O, EXTENDED COPY and LUN resets still work. I can send the
reproducer off-list.

 drivers/target/iscsi/iscsi_target_erl1.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 44b851e4a602..c56054570c54 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -951,6 +951,7 @@ int iscsit_execute_cmd(struct iscsit_cmd *cmd, int ooo)
 			spin_unlock_bh(&cmd->istate_lock);
 			iscsit_add_cmd_to_response_queue(cmd, cmd->conn,
 					cmd->i_state);
+			target_put_sess_cmd(&cmd->se_cmd);
 			return 0;
 		}
 		spin_unlock_bh(&cmd->istate_lock);
-- 
2.54.0 (Apple Git-157)

