Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893448;
	b=TL8l8m7Ntrog3EzG74FLPjuyLEFvOELhaVjRTfjNAHKqAogzwc4Jx5b9ztUqxWUZA2zM
	 tOClFawcpy+hMUvWSlF/25j6EUHOa8goX4V0lqFordDw8k5ukJlo8+uiQKZPRedorLOCn
	 /3NwydsOXH6gGv5Vygm9BBaID8d9aBE/WmpCZDVLQcgS9IUCKb5PCouhVY+85ASJxSlXm
	 6z2oim2AxIRFVVVNIZ6lh46rLZfDmWshHSMa1+lKXgZiwLRRgmlZRLw3OT0wpgvq9HJc9
	 /83B2UAIrXW8DnqdzDMWUxgl1SNH8g6l5iw3OtfikENakmskRp4Zts0YhZalhzj7cKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xlPXKuzExTtPzqqZUYMGD9yACRFZ3A+I+/GK8kr3fUM=;
	b=LOSny97g5r38Xen/oWyw/eaizZdhmTbDEL0Ly16s+B7zY/Bx38bruB9ZUujIhLoGecxO
	 K5iVCdVXsiBuqoonplY8vkCpnQufFkdva8JhRcoz2XH3vCwXE0tHmI9O3ZL30V7x63Y0V
	 Ioh8IwY4NoanAS2ebUGJF5xeua/nSeUEu2ArKXQE/0xaZrGvMyhyVbW36GSLBHS7Jxuc7
	 iS119qyblZ8njeIolkvDKddDcXKtSwCB1fc62eX+r36m0c1Bc991Fh1ugIojxfXueB6p0
	 h2ixm+HPs47pOdVhAnWjXSXSTbNVYMMtbQecn1idhRWa6JfJvCplLR2Z6APfxFnlASg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WVIE2Gr+;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9566A606A321
	for <linux-scsi@vger.kernel.org>; Sat, 28 Nov 2026 19:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9566A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WVIE2Gr+
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f2f2edb19so765107385a.0
        for <linux-scsi@vger.kernel.org>; Sat, 28 Nov 2026 11:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795893446; x=1796498246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xlPXKuzExTtPzqqZUYMGD9yACRFZ3A+I+/GK8kr3fUM=;
        b=WVIE2Gr+WbNznHJvbY+6Z9prdXNL/nM+u+yHWQFCWSUWEFHn6HRYtO6nFCiD2xmTYD
         cRbJSG8oZa6uQm1Nc6NSRrGdv8Waz7liBZmigVk8YS/+lxicXri0MpN7wv9kaW+T6SwC
         UtVSn46UOQ+/Z7g7eOilTtGqY8W+kPPvpTpyZ38tKqmYreDbjfVKODZMK3jGs//2gA0m
         XD3PciaSBSjxXR9VQU7/4qRNi3VfPgZGlbTKEM3VlpLgaFUSAUUr+qGKz1SoX4WXpGLA
         edr0oDzwOJhXiXG6v9/p+Z2QYBsqxpKVjRlkUgrPwmxKo3U4MmS4T14JMrX9v3wPa9Wu
         ij7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893446; x=1796498246;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xlPXKuzExTtPzqqZUYMGD9yACRFZ3A+I+/GK8kr3fUM=;
        b=2eqZJwGSyWz3dpOxi53NzQKP3iqlCP1u+8/b+0VNEbrUuUG05RehqCRhUKSlGhQiK4
         vgqB5uXoLuakgizCMqUVPOtSLtcpfoKsGg+DLKnDoq4Fu/avXsG3ZbAYLm7CgBKnfbhN
         5YDBWwKZZhNzWTQMe4VkaQHnUe/VG11WxllUl4m6cYTZQFqa4HB/k8STzZAui7dcrG8P
         cAvCct5IgGMTnCjBGzUK6Uk4LTP5kWp9kEtNX0EzZRH2ALhinlTD8YwEZvv8m0qVj9zi
         WGEr7OGYs8hGx0zZj3FjqWjwVCIkRvVpDxTAGSQJrC0Fzlhujg7B1JOvHEZZ8cOYvqg2
         nAiQ==
X-Forwarded-Encrypted: i=1; AL+hErGXrCQDt/vcEzlZcuHSWjdjJh2dd7inntONmtDBe7IJd1CDgAm0L7m5kISiV2tPFBhzGIQNmaUrbvUn@vger.kernel.org
X-Gm-Message-State: APuU4Z8TGCRxFtdGM6PVIQoe80VpKE0YMOK0zlz3Ju5i2zr0D7mNiGPw
	yWJqno8C1DrjnzzpLGXq2wG7YMN91UzpJ45QpMIEJ1ajNqATrMf+REr47eOrSihzzaVP/bczlCQ
	1YkQscQg+5w==
X-Gm-Gg: AZFdTZdfUHaG5JtkkqmCZ1Z03IcRqMSbPIyqc1bVb+nq+k+Msq47vd2zZd3Aei8OOii
	lbKtXvINXcQAZXU+TYu9q8/HUU5DTe4oPap72q84fARj5TYZ8SCG7nu6zz5jQ9RoD3V0vnapn3i
	M0XzXpAT96WnqT7mBjNmUEuJVjL49AMVzNmMCpX323i0ox6zE6yI/dn1v5MOYH/ECn3YOB9hOb5
	YnG2BXIU1WawL9Q2Ozgh7AnazSUjzYXMy3HtwIHKJRKzaDkEYTwtSPGW5kh5YcfMIB6Oq+MqoWJ
	NCUAN4u/fVWUgQdJdYzpCSQKRlSG3ogk8ruSvrmDud0Xljxsg8Aeu+bKbExyJUz2HCDp76Ma7nS
	yUTbyovhrzYO5MHislQpcwPetnffm6m4HUe+sgiXrCGUe2C6nuPZcFc6BpiA8lxCK4tNKclsId9
	5n3ElOW77MkCjFbVEFgGsmycVqAebu99JvYQioBUli+U2HS+MckY9R47xim602xbbGf0Th950jY
	eXZ54pw2MN0bK/m/eIkBdyDnslesK/82WMFk9My0k8E7D1Qg9S8Vk0immbA5wpAR++jC/JJeKTQ
	ar7TJ3wLrUuMhlWrMPym8pVILHO2bQu1CAD7G7cg97ace81BU0oyA/sSk963MignAYTgybrQMFD
	xgA==
X-Received: by 2002:a05:620a:260a:b0:949:7502:6a0 with SMTP id af79cd13be357-949bac8117amr4686537085a.77.1795893446476;
        Sat, 28 Nov 2026 11:17:26 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a4e3:fb15:aef5:60c7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3f2de5sm2116732085a.29.2026.11.28.11.17.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:17:26 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH scsi-fixes] scsi: target: iscsi: Fix UAF on an immediate data digest error
Date: Sat, 28 Nov 2026 14:17:22 -0500
Message-ID: <20261128191722.30110-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

At ErrorRecoveryLevel >= 1, when the DataDigest of a command's immediate
data doesn't match, iscsit_handle_immediate_data() calls
iscsit_reject_cmd(), which queues the command on the response queue as
ISTATE_SEND_REJECT with the Reject header in cmd->buf_ptr.
iscsit_get_immediate_data() then also queues the command on the
immediate queue as ISTATE_REMOVE. The TX thread services the immediate
queue first, so iscsit_free_cmd() frees cmd->buf_ptr before the Reject
is sent:

  BUG: KASAN: slab-use-after-free in _copy_from_iter+0x770/0x10d0
  Read of size 48 at addr ffff0000e3270d80 by task iscsi_ttx/400
   iscsit_xmit_pdu+0x62c/0xbb8
   iscsit_response_queue+0xa84/0x1340
  Allocated by task 401:
   kmemdup_noprof+0x34/0x60
   iscsit_add_reject_from_cmd.isra.0+0xc4/0x2e0
  Freed by task 400:
   iscsit_release_cmd+0xbc/0x2c8
   iscsit_free_cmd+0x80/0x14c
   iscsit_immediate_queue+0x104/0x8ac

Before commit ba159914086f ("iscsi-target: Fix iscsit_add_reject* usage
for iser"), iscsit_add_reject_from_cmd() waited on cmd->reject_comp
until the Reject had been sent, so the ISTATE_REMOVE entry was queued
only after that. That commit removed the wait.

Don't queue the ISTATE_REMOVE entry. This changes when the command is
freed: instead of right after the digest failure, it's freed when the
initiator acknowledges the Reject's StatSN or when the connection is
cleaned up. cxgbit_get_immediate_data() has the same code and gets the
same change.

Tested on arm64 QEMU with KASAN, iSCSI over TCP on loopback, ERL=1 and
DataDigest=CRC32C. Without this patch KASAN reported the above; with it
there was no KASAN report. A patched build with debug prints and
kmemleak added showed the command freed after a NOP-Out acknowledged
the Reject and, in another session, after the initiator dropped the
connection, and a kmemleak scan after target teardown reported nothing.
The cxgbit change was not tested.

The issue was found by Claude Opus 5.5 and Claude Haiku 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: ba159914086f ("iscsi-target: Fix iscsit_add_reject* usage for iser")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 drivers/target/iscsi/cxgbit/cxgbit_target.c | 6 ++----
 drivers/target/iscsi/iscsi_target.c         | 6 ++----
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/drivers/target/iscsi/cxgbit/cxgbit_target.c b/drivers/target/iscsi/cxgbit/cxgbit_target.c
index 3698f2eb097e37..445bf5439964cc 100644
--- a/drivers/target/iscsi/cxgbit/cxgbit_target.c
+++ b/drivers/target/iscsi/cxgbit/cxgbit_target.c
@@ -946,8 +946,8 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 	} else if (immed_ret == IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
 		/*
 		 * Immediate Data failed DataCRC and ERL>=1,
-		 * silently drop this PDU and let the initiator
-		 * plug the CmdSN gap.
+		 * reject this PDU and let the initiator plug the CmdSN gap.
+		 * The queued Reject retains the command.
 		 *
 		 * FIXME: Send Unsolicited NOPIN with reserved
 		 * TTT here to help the initiator figure out
@@ -955,8 +955,6 @@ cxgbit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 		 * intelligent enough to determine the missing
 		 * CmdSN and issue a retry to plug the sequence.
 		 */
-		cmd->i_state = ISTATE_REMOVE;
-		iscsit_add_cmd_to_immediate_queue(cmd, conn, cmd->i_state);
 	} else /* immed_ret == IMMEDIATE_DATA_CANNOT_RECOVER */
 		return -1;
 
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 03d618cd767218..1ee6362d270062 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -1358,8 +1358,8 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 	} else if (immed_ret == IMMEDIATE_DATA_ERL1_CRC_FAILURE) {
 		/*
 		 * Immediate Data failed DataCRC and ERL>=1,
-		 * silently drop this PDU and let the initiator
-		 * plug the CmdSN gap.
+		 * reject this PDU and let the initiator plug the CmdSN gap.
+		 * The queued Reject retains the command.
 		 *
 		 * FIXME: Send Unsolicited NOPIN with reserved
 		 * TTT here to help the initiator figure out
@@ -1367,8 +1367,6 @@ iscsit_get_immediate_data(struct iscsit_cmd *cmd, struct iscsi_scsi_req *hdr,
 		 * intelligent enough to determine the missing
 		 * CmdSN and issue a retry to plug the sequence.
 		 */
-		cmd->i_state = ISTATE_REMOVE;
-		iscsit_add_cmd_to_immediate_queue(cmd, cmd->conn, cmd->i_state);
 	} else /* immed_ret == IMMEDIATE_DATA_CANNOT_RECOVER */
 		return -1;
 
-- 
2.53.0

