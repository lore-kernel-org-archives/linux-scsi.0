Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777567;
	b=TvKz7b2Ez2IzP1a3xZD9d3cZH/5CnsolFV+g9X31cRIxb2GC3gcxQSmw2RD34M0nOIKi
	 +HpCgdTE0cAj+Osnk6h3MFQ0oKHhqQaSYbr7IqQ8MXoZfQrbYFwHDAUARHmV3JQS4lJE8
	 rduFExgGfvs7xo2vs6C1x8hYo6cAM4Zpm20Ii/kPZtEbgaOv8VLsiJKjB1CCr1KQm9Dy5
	 WvMqNo5/43x8yxIsNriaAgpLRuIm/ZrjPzuFaFWaaUqBdqP1hOWXlEb75AoESHWcQ7khO
	 yd9GuETh6sr7Mo4kmgQnLmaCqDNfu+Qia7p/H90omoiX42UaT3d9N0C6M4iK15diEfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=x0uwxra0CqE6DxH1SDswqC93NtQq5pDdCm4YFZeNTDc=;
	b=M+aDFnGzy3bCa6LgHR7fUYhGyGDMcqo4a1uIIM9QutMtY0bl9nkIW+mBGhAeJx5vejgs
	 TkIyFj3qN8VM0ocBYxfrJ1YhpUFIaKaFr4ngFKaRy9Os8GxnqgLCfj6I9ikw3qmZVj1fE
	 oJp1/phc7v6h/SQx0PBDNMQJPnHduqkfeVqTItSxhOz0tuNEGDNsQYG3Z9wn2Wsev9NvA
	 fmqdme34VGEnlKJIymCA8hw8fVEx3+cmgG/mwVxWEHJXz27+Er6ZvDkkP2zA6NyAEgtM8
	 LNPgDxxIL2aFVvNPlmc9IvmFfhiLlNMARepw573l/NrMlO71SBCI1QyC50DHDjjmv5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=WitEZT0i;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28036606A320
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 00:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28036606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=WitEZT0i
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e47347279so86853f8f.1
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 16:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796777565; x=1797382365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x0uwxra0CqE6DxH1SDswqC93NtQq5pDdCm4YFZeNTDc=;
        b=WitEZT0inEXRG8P5NIcV5zd0m3rDkpWZX7NMYcpVbsLQ+n5Ix5rvIWoMOz++lOn2ZJ
         n3BlcYkA750GnpK+qSIxpT5i1zx/9zEaTgs5cIutQWoI7UreMsdopx3bz5Ik4b9gjbpf
         ychQa4C7ahN7bUnRDHganVAUojVnUiYWoEr0r6Xmkjo43+X32ZKqJcgqqHlBj3OsF/Wx
         zc5KzjLQ17YUUz9QQrZKERCIf6h8IA1tffYq8Fec8PgqVa/zbFqoHE6hKG/0nzcnDU9K
         +OHCIqJ6bfaw5ucNUjUxWTb1WRX5ChTxxIKJbTyizwiUyIGDqYLxIsov2DK/697/11xR
         32xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777565; x=1797382365;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x0uwxra0CqE6DxH1SDswqC93NtQq5pDdCm4YFZeNTDc=;
        b=mgGsZGEyf1627zNFG5JOAatPADLVzh1tV19ZEq1HnOi6cnKWo3fA5x6xzCuY0y79w1
         3QrAXNhUasnLo97Sh2T2dWO2DziIR15I/8rbn9viYfLSi4bepNFVJsyj4qoQzS5IXM7u
         eXUqLICPeHmd8/zwFa9my04oj5E0nlIZej9mNB+p/FXVXuLXNkuUxKdUwSebBrWHRRjN
         LQqwoashVOeiFbpP2oCoPobi7nE1B5mom3zkFAUKh2xamjW0JQ/7VGVThlhiIyzl52LG
         vE0Yl0u96dIlAKeIjb6Hj3T5DCWMfQqyZPYd6zb2zvVCr7OtJFnPzzFK7HnkZ1Qm5Qsy
         nLzg==
X-Gm-Message-State: AB4q+uGCxvx3Zc8THCKSI8HTl/ZcGKN4NcnQnByQMUJayVO35+KBSu4D
	Ve4byazhov9TZNkjz2zSZuwYHHRbeyb7xqZPhNjNm0C3LbNMTPU61DZgwp5JmR0reggKdfS9XRj
	DGD7VRqCvlO0P
X-Gm-Gg: AZFdTZfg7IZMJI7+XP08Mi9FkzA/WfHCy0bOl0FyOxAvllVdop1oUERwiJduwOWTfD2
	BTZKTYUOPkpYg1GoySt55TsAwki1MUnuc7jhqvwDA8FkAIOmXXAlcZHpa93gfwdmvKOdUhWYWVM
	Bl6pjj5pLvHUHbD8WeeqqhGdBxfv/wUEsnEd9e6PSr1Vu7kT7R/F/4evY6jbzZtPciYO5toZ3JC
	z/dU8u2qkqeqE16pHBVZCjMpc21GpKBd8MHHgz/2K8398E/HzquLi5U/HnlQ+r6mq2C6TFzlhGu
	gVJOJlkT1J4YDIL5qY9x97ZgpcRqNVjpn4XpKqWVq2raHoQhmZIX+bwhvYpfbXzerHU6dZzWNeG
	Kf9MkdQkCcbh1JeGi4eL5b4hBsb8zfRAtEhwpeGMgPrmLBrM/Agmkcj8XAPxBrqodkfN7wefq+f
	kbrp1RqG0Rs6ildbvAGGsaJnrc2O+ZVq70gabxI0Bk/p+qMXW0yZ6l7FqQe0gDoKMBWMsEKFOju
	GbpAm2g3O59i5vWl8IW7FLzbxoXTM1ryuov+55kkZe+ZmQDdEnO4XIC8FDHTfeHg8HTvMgi9Uq0
	e8eGjtB1jhl0veLjPRj8ftABPV87ihyYdqggtWVI7vZfBf0vxysn4g+8x5gZxa/cxkfWAfUZmN3
	D3j2xvzikamv2Eg+mn4U46CCFOoZlO3OxumyRVNJbHK2SYISe9uToqvEuRqurksqUobU12OYz+9
	W8Z8mR+D4Y8HGOUvytUMMPpouvLQ==
X-Received: by 2002:a05:6000:228a:b0:48e:7470:9e98 with SMTP id ffacd0b85a97d-4e048f41ff2mr2072283f8f.39.1796777565613;
        Tue, 08 Dec 2026 16:52:45 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm2856613f8f.2.2026.12.08.16.52.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 16:52:45 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>,
	James Sawyer <james@jamessawyer.co.uk>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] scsi: target: iscsi: only continue a Text command that is waiting for it
Date: Wed,  9 Dec 2026 00:52:34 +0000
Message-ID: <20261209005237.41766-2-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209005237.41766-1-tomas@solveintelligence.com>
References: <20261209005237.41766-1-tomas@solveintelligence.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Text Request whose Target Transfer Tag is not 0xffffffff asks for the
next part of a SendTargets response that did not fit into one Text
Response.  iscsi_target, isert and cxgbit look the command up by
Initiator Task Tag alone and pass whatever they find to
iscsit_setup_text_cmd().  Nothing checks that it is a Text command,
that its last Text Response announced that tag, that this response has
been sent, or that the command has not been continued already.

Checking the opcode and the tag is not enough: a second request for
the same part passes both.  Each request queues the command again, and
depending on its CmdSN and immediate bit the TX thread then releases
the command twice, or keeps using it after an ExpStatSN acknowledgment
has released it.  The first case with KASAN:

  BUG: KASAN: double-free in iscsit_release_cmd+0x70/0x138
  Free of addr ffff00000587b800 by task iscsi_ttx/134
   kfree+0xac/0x320
   iscsit_release_cmd+0x70/0x138
   iscsit_free_cmd+0xc8/0xe0
   iscsit_immediate_queue+0xc4/0x3e0
   iscsi_target_tx_thread+0x144/0x2dc
  Allocated by task 134:
   iscsit_build_sendtargets_response.constprop.0+0xe0/0x520
   iscsit_build_text_rsp+0x94/0x2c0
   iscsit_response_queue+0x330/0x8e0
   iscsi_target_tx_thread+0x1c8/0x2dc
  Freed by task 134:
   kfree+0xd8/0x320
   iscsit_release_cmd+0x70/0x138
   iscsit_free_cmd+0xc8/0xe0
   iscsit_immediate_queue+0xc4/0x3e0
   iscsi_target_tx_thread+0x144/0x2dc

Without KASAN the second free goes unnoticed for buffers of up to 8 KiB
and the allocator hands the buffer out twice, also with
CONFIG_SLAB_FREELIST_HARDENED.

Text Requests are accepted in discovery sessions, which need no
authentication by default.

Add iscsit_find_text_cmd_from_itt() and use it in all three transports.
It returns a command only if it is a Text command in ISTATE_SENT_STATUS
whose pending Target Transfer Tag matches an empty request, and it
moves the command to ISTATE_SEND_TEXTRSP under istate_lock, so that the
command can neither be continued again nor acknowledged before the next
Text Response has been sent.  A request that does not qualify is
treated like one with an unknown Initiator Task Tag.  Reset the tag
when the last part is built, so that a completed exchange cannot be
continued; that part now carries the reserved tag, as RFC 7143 asks.

This also rejects a Text Request that names a command of another type
or that carries data.  James Sawyer reported the latter [1], and the
Sashiko reviews of his patch and of two patches by Andrew Stellman
describe more ways in which such a request disturbs a live command
[2][3][4].

Reproduced on 7.3.8 and on mainline a881f0a88e12, arm64 under QEMU,
with KASAN and with a non-debug configuration.  With this change the
reproducers no longer trigger, and SendTargets exchanges in one and in
several parts still complete.  isert and cxgbit are compile-tested
only.  The analysis and this change were done with the help of an AI
assistant (Claude).

Link: https://lore.kernel.org/r/20261203-iscsi-text-double-listadd-v3-1-75dd3ef9ce30@jamessawyer.co.uk [1]
Link: https://lore.kernel.org/r/sashiko-outbox-247965@kernel.org [2]
Link: https://lore.kernel.org/r/sashiko-outbox-246280@kernel.org [3]
Link: https://lore.kernel.org/r/sashiko-outbox-250522@kernel.org [4]
Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Reported-by: James Sawyer <james@jamessawyer.co.uk>
Closes: https://lore.kernel.org/r/20261203-iscsi-text-double-listadd-v1-1-dff966a10cf0@jamessawyer.co.uk
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/infiniband/ulp/isert/ib_isert.c     |  2 +-
 drivers/target/iscsi/cxgbit/cxgbit_target.c |  2 +-
 drivers/target/iscsi/iscsi_target.c         |  4 ++-
 drivers/target/iscsi/iscsi_target_util.c    | 39 +++++++++++++++++++++
 include/target/iscsi/iscsi_target_core.h    |  2 ++
 5 files changed, 46 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/ulp/isert/ib_isert.c b/drivers/infiniband/ulp/isert/ib_isert.c
index efa8d7b78..7cff1fafe 100644
--- a/drivers/infiniband/ulp/isert/ib_isert.c
+++ b/drivers/infiniband/ulp/isert/ib_isert.c
@@ -1287,7 +1287,7 @@ isert_rx_opcode(struct isert_conn *isert_conn, struct iser_rx_desc *rx_desc,
 		break;
 	case ISCSI_OP_TEXT:
 		if (be32_to_cpu(hdr->ttt) != 0xFFFFFFFF)
-			cmd = iscsit_find_cmd_from_itt(conn, hdr->itt);
+			cmd = iscsit_find_text_cmd_from_itt(conn, hdr);
 		else
 			cmd = isert_allocate_cmd(conn, rx_desc);
 
diff --git a/drivers/target/iscsi/cxgbit/cxgbit_target.c b/drivers/target/iscsi/cxgbit/cxgbit_target.c
index 3698f2eb0..e56a090fa 100644
--- a/drivers/target/iscsi/cxgbit/cxgbit_target.c
+++ b/drivers/target/iscsi/cxgbit/cxgbit_target.c
@@ -1244,7 +1244,7 @@ static int cxgbit_target_rx_opcode(struct cxgbit_sock *csk)
 		break;
 	case ISCSI_OP_TEXT:
 		if (hdr->ttt != cpu_to_be32(0xFFFFFFFF)) {
-			cmd = iscsit_find_cmd_from_itt(conn, hdr->itt);
+			cmd = iscsit_find_text_cmd_from_itt(conn, hdr);
 			if (!cmd)
 				goto reject;
 		} else {
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 2b4956f46..6cb2941db 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -3481,6 +3481,8 @@ iscsit_build_text_rsp(struct iscsit_cmd *cmd, struct iscsit_conn *conn,
 
 	if (completed) {
 		hdr->flags = ISCSI_FLAG_CMD_FINAL;
+		/* The exchange is over, no Text Request may continue it. */
+		cmd->targ_xfer_tag = 0xFFFFFFFF;
 	} else {
 		hdr->flags = ISCSI_FLAG_TEXT_CONTINUE;
 		cmd->read_data_done += text_length;
@@ -3952,7 +3954,7 @@ static int iscsi_target_rx_opcode(struct iscsit_conn *conn, unsigned char *buf)
 		break;
 	case ISCSI_OP_TEXT:
 		if (hdr->ttt != cpu_to_be32(0xFFFFFFFF)) {
-			cmd = iscsit_find_cmd_from_itt(conn, hdr->itt);
+			cmd = iscsit_find_text_cmd_from_itt(conn, hdr);
 			if (!cmd)
 				goto reject;
 		} else {
diff --git a/drivers/target/iscsi/iscsi_target_util.c b/drivers/target/iscsi/iscsi_target_util.c
index c1888c42a..fd110089e 100644
--- a/drivers/target/iscsi/iscsi_target_util.c
+++ b/drivers/target/iscsi/iscsi_target_util.c
@@ -354,6 +354,45 @@ struct iscsit_cmd *iscsit_find_cmd_from_itt(
 }
 EXPORT_SYMBOL(iscsit_find_cmd_from_itt);
 
+/*
+ * A Text Request with a valid Target Transfer Tag asks for the next part of a
+ * SendTargets response that did not fit into one Text Response.  It names the
+ * command by Initiator Task Tag only, so check that this is a Text command
+ * whose last Text Response announced that tag and has been sent, and that the
+ * request carries no data.  The command is marked busy before the locks are
+ * dropped: until the next Text Response has been sent it can neither be
+ * continued a second time nor be released by an ExpStatSN acknowledgment.
+ */
+struct iscsit_cmd *iscsit_find_text_cmd_from_itt(struct iscsit_conn *conn,
+						 struct iscsi_hdr *hdr)
+{
+	struct iscsit_cmd *cmd;
+
+	spin_lock_bh(&conn->cmd_lock);
+	list_for_each_entry(cmd, &conn->conn_cmd_list, i_conn_node) {
+		if (cmd->init_task_tag != hdr->itt)
+			continue;
+
+		spin_lock(&cmd->istate_lock);
+		if (cmd->iscsi_opcode == ISCSI_OP_TEXT &&
+		    cmd->i_state == ISTATE_SENT_STATUS &&
+		    cmd->targ_xfer_tag == be32_to_cpu(hdr->ttt) &&
+		    !ntoh24(hdr->dlength)) {
+			cmd->i_state = ISTATE_SEND_TEXTRSP;
+			spin_unlock(&cmd->istate_lock);
+			spin_unlock_bh(&conn->cmd_lock);
+			return cmd;
+		}
+		spin_unlock(&cmd->istate_lock);
+	}
+	spin_unlock_bh(&conn->cmd_lock);
+
+	pr_err("Text Request ITT: 0x%08x TTT: 0x%08x does not continue a Text Response on CID: %u\n",
+	       hdr->itt, be32_to_cpu(hdr->ttt), conn->cid);
+	return NULL;
+}
+EXPORT_SYMBOL(iscsit_find_text_cmd_from_itt);
+
 struct iscsit_cmd *iscsit_find_cmd_from_itt_or_dump(
 	struct iscsit_conn *conn,
 	itt_t init_task_tag,
diff --git a/include/target/iscsi/iscsi_target_core.h b/include/target/iscsi/iscsi_target_core.h
index 5cc688b3f..2bf5faf97 100644
--- a/include/target/iscsi/iscsi_target_core.h
+++ b/include/target/iscsi/iscsi_target_core.h
@@ -911,6 +911,8 @@ static inline u32 session_get_next_ttt(struct iscsit_session *session)
 }
 
 extern struct iscsit_cmd *iscsit_find_cmd_from_itt(struct iscsit_conn *, itt_t);
+struct iscsit_cmd *iscsit_find_text_cmd_from_itt(struct iscsit_conn *conn,
+						 struct iscsi_hdr *hdr);
 
 extern void iscsit_thread_check_cpumask(struct iscsit_conn *conn,
 					struct task_struct *p,
-- 
2.47.3

