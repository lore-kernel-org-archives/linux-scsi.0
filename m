Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967575;
	b=4MbvkWcMpckKVSFfSoGEuqDiU3Mv9DUMbbl+cQ09ARZpVvhrtFCQPb0sfqHn81rfAvUt
	 mlROyN+wlQUQAiavIfP8vhzZeOoTeQU3etSAynRT6N+mbQ0uNk1GkZ9Hdq84ZKGWUsrvM
	 YIqyBg8BN/ZJQXbqLciVXXeB24MIJVd4sUQZyKoaYLtHogdH21W9hkIpowB3ex6QmrJ2o
	 cCY9EJfmPG/oN/6UabuYLUUK//xkjxyNFV+7yRAnoNPSJaqAawBybs9+8E6TegQACjFZv
	 RnKRXALczg3PtUS0Z+cLyzVJsIuQRxetscu/090QZJ2gNk32ioKxnU+erdAbfvYAdRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Of3azz+qgEKAHeyU5tOXSiiy/wXkZ0iUqzSQVGBjl4Y=;
	b=SL0NgQY+K77dfEF7LdzQIpj5JSBtDFHy5GAifmvE8CSaE63Ig/Nvavdt5yshdnA1Zu9m
	 r36WUHLAIqG6JdJUWk099JSrHMnjcnnhdcsF0Dm2j8F8q+1tqs1OVAlSPHIHNbbp98YI/
	 BfKn6izHZRhkErHe+fRBQ63eDPlFMkRR2DcNaZ4sxN9/jdw9aRc1z6t1510osjMhMnAP+
	 wySWpQAHpyQ4kojm/VtF9TWHn8lm4ycmFRSpgGW2q4ZWkXcWL2bImYW8s70dDr2k6f1ga
	 y27pOUf+SYkspyYOFN3MVmqygfTTCr5wCtIBLjjQRERw4kbXXON0/S7JKw5GkvMLmtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CXSmsbTj;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED48606A325
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 15:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ED48606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CXSmsbTj
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949680e6d82so1006131685a.2
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 07:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795967574; x=1796572374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Of3azz+qgEKAHeyU5tOXSiiy/wXkZ0iUqzSQVGBjl4Y=;
        b=CXSmsbTjkaEKVcgLW/3+AOmFlR/35YrwvUPSMcQSGOgg5hfSHF+PiyzJWKg9sNiBdP
         7LgSfFAJmR8fAysO3jM/cWcF3T/TNNjOwfIbx/cI4XtkgMBBerzkZQkqyy8lHpjyz93X
         6geZ0+lgkNKQe4DPAHR3Kf8JmpsLKDE0hO3QbbvYOuR4lzTDyHzb1yUVvE5DLWaO3E+r
         72n3QMjnj8OpRCOVPvlFQnEe31GD9pvwUVLc5NFlHco9DI2lxm2706k6PB/kdURjVYuf
         6053vStt3g6NGHHNiikqRnUbP863K1pPHsSkWDy12lkleYpgQSxTqk0/O0INS7dGaxKB
         uBhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967574; x=1796572374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Of3azz+qgEKAHeyU5tOXSiiy/wXkZ0iUqzSQVGBjl4Y=;
        b=vmm8kO+sosE+w7/6v00HuPu7knv1b9MiUt1E9MNOj6wRG/Pl0Z4DkKsSkdMk6B1Zqz
         o4cMOUaPICn0ZFlVMiCsOlwjNGXsZNU4H331eFJAaZoaXSmJL9xzfc/F685R2kX098Zk
         Pp02wlpL02da5oLoIAbPAiXMk9PDWYHeqtLJa653YGZklAeVqPLwWQxCIPQWZ3eg65tR
         wQZJl0geur1odssZ0jfvcnDW7sUUJbBC/cPLonN+i4UQVEfc3NlRmvwhmuITG8uQoXof
         sQH7+JydhnwX6JJ73+joqjuvKza8XwOoAJyu8xpGJ5OKkl/uQxqOB4yw8QYMIP1tj+dA
         ivXQ==
X-Forwarded-Encrypted: i=1; AL+hErHoHcbo7k40G6+jauE4Omlg0mqKWjxG5QnS2vk8eeXEwvBlWPi5BzSlGOS5WnGC/VD8GW4R00YPVn64@vger.kernel.org
X-Gm-Message-State: APuU4Z8/reInI4DB9AOcijNC6QZefUNTDOf9pFa8qjD4hM9XRW0jue1v
	gd80n2OoJwglXKBOIBJ6utA1wD0J3A4JO9nrrH44Binucc2vuQSt5M+oH98CrT953xbYC9NDkaI
	IO56pApRmpA==
X-Gm-Gg: AZFdTZf7mNRMu1upU1STDXtZIdvLxX4RLUYOBOnxScj6EOcfV8nVk40OkhewBsJ/hsc
	cKcSuQCLktA+Fz3ABxzk/tEzHMpzNzLoKN0pMBX+FCpO1PvPH9trG4JFGQhB6Z1O0T4k8CGB3Ok
	rDKY42m1j60t5bB5MrYmpPfll+GpF5Wpw3Ui5+UVDi4RUYaD4GJOHvxTaqU8Q9dXOleN380cf8B
	dwYD2iBMdEKEh4vfSoVt8tZlWfyxffFo5nKPZeFZQtY5E1zRq4cKqZFT47dszs2Kps87vaidYVY
	L8WQ3ncszI/dON0gOa+HEb5uGxHjKGNNLd+nZwIzC3TzbP0PeVGTdlfye5kevSUsvtxppZXawiz
	t3jECaZ98GwwpCR1sJNdqV9INms5xt6t3KPUCT0kQ3P/acI7wxJ+/6m81yRHxNwzzcGuVFglmyj
	YGjT4nt2BObhLiCxVGIytMh1cadNhlG+Noi+dVNaJwrqycdEZunDRj353cx90d+032xb0DqB/UY
	RA1UlMCTcmUwLQzClUZvTxYYmdQO9qbGXBRX1jRQGfIdKDllZRzHG7vtBDKLgdNd8HzkRj2dP2U
	dtR+RvEZNpY5o2iWpIAsF7gvHKQ+iVlGnoj1YQ88ZkAd3ObN0q66RZqNsAJ/UuIzZoLBjG2ge6h
	R6Q==
X-Received: by 2002:a05:620a:6013:b0:93e:c12c:f137 with SMTP id af79cd13be357-949bab410ccmr5326617085a.82.1795967573953;
        Sun, 29 Nov 2026 07:52:53 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34a8d3sm2330569585a.10.2026.11.29.07.52.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 07:52:53 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 scsi-fixes 1/2] scsi: target: iscsi: Reserve tags on standalone Rejects
Date: Sun, 29 Nov 2026 10:52:51 -0500
Message-ID: <20261129155252.2217-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129001755.78909-1-bugs@stellman-greene.com>
References: <20261129001755.78909-1-bugs@stellman-greene.com>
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

iscsit_add_reject() allocates a zeroed command, so the Reject's ITT and
TTT are both 0, and the command stays on conn_cmd_list until the
initiator acknowledges its StatSN. When a Data-Out's DataSegmentLength
is greater than MaxXmitDataSegmentLength, iscsit_check_dataout_hdr()
queues such a Reject and iscsit_handle_data_out() returns 0, so the
connection stays up. A following Data-Out with ITT 0 then matches the
Reject and is dumped as a Data-Out for a non-WRITE command. A following
NOP-Out with ITT 0xffffffff and TTT 0 matches it in
iscsit_find_cmd_from_ttt(), and iscsit_process_nop_out() queues it as
ISTATE_REMOVE. The TX thread services the immediate queue first and
frees the Reject header before sending it:

  BUG: KASAN: slab-use-after-free in _copy_from_iter+0x770/0x10d0
  Read of size 48 at addr ffff0000e8094780 by task iscsi_ttx/381
   iscsit_xmit_pdu+0x62c/0xbb8
   iscsit_response_queue+0xa84/0x1340
  Allocated by task 382:
   kmemdup_noprof+0x34/0x60
   iscsit_add_reject+0x94/0x210
   iscsit_check_dataout_hdr+0x294/0x350
  Freed by task 381:
   iscsit_release_cmd+0xbc/0x2c8
   iscsit_free_cmd+0x100/0x14c
   iscsit_immediate_queue+0x104/0x8ac

Set the Reject's ITT to RESERVED_ITT and its TTT to 0xffffffff, as
iscsit_add_nopin() does for a NOP-In that wants no response. This
changes existing behaviour for every iscsit_add_reject() caller: while
the Reject is queued, a Data-Out with ITT 0 is dumped as an unknown ITT
and a NOP-Out with TTT 0 is an unknown TTT.

Tested on arm64 QEMU with KASAN, iSCSI over TCP on loopback, ERL=1,
DataDigest=CRC32C and InitialR2T=No, with a test-only 100 ms delay in
the TX thread before it services its queues. The initiator sent a
Data-Out with DataSegmentLength 16777215 and no payload, a Data-Out
with ITT 0 and a NOP-Out with ITT 0xffffffff and TTT 0. Without this
patch KASAN reported the above. With it the target logged both tags as
unknown and closed the connection, with no KASAN, refcount or WARNING
report. A valid WRITE completed in both cases.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: 561bf1589237 ("iscsi-target: Fix iscsit_sequence_cmd reject handling for iser")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: New patch. Mainline already reaches the zero tags through the
oversized Data-Out Reject, so the tag fix is its own patch, ahead of
the v2 change (2/2).
v2: https://lore.kernel.org/target-devel/20261129001755.78909-1-bugs@stellman-greene.com/

A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 2b4956f46c132..359c66d1051ab 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -797,6 +797,8 @@ int iscsit_add_reject(
 
 	cmd->iscsi_opcode = ISCSI_OP_REJECT;
 	cmd->reject_reason = reason;
+	cmd->init_task_tag = RESERVED_ITT;
+	cmd->targ_xfer_tag = 0xFFFFFFFF;
 
 	cmd->buf_ptr = kmemdup(buf, ISCSI_HDR_LEN, GFP_KERNEL);
 	if (!cmd->buf_ptr) {
