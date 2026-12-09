Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785286;
	b=3Us1Mms27COh4hsPx7Vv360hjG5bPi2opuHIHhv5RmxWm6AJiYPuu9kLDT05+sq2PLLG
	 S2q7D+rqHBJfEmIvs9GcEfZLwLBJZJestIT7StUZnGAAWwM3eq1t75Rtx9+wCCSZH5tGy
	 mSrfi1DBv9K2OvjT5uoG89BnWkZCBEbVf7RBhJXOnElpMChJdAOLGqtYKbOdpoXxE0ka1
	 xZHWJKkj7SXjRsa0J9ZXLpAlsF9r+e4QT4be+40mcjNJabP1EfBQDVBKz7JsTp0JiClkO
	 5HUy7pBWTXi4YRb09VLjm+/DU9DiNJxJiwQ4rmEVOd7YeZxdgwd8a88+jJ4c4LcjXOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Nk9JdKOMDbidKo76ZrzWWeGOtTzw8IESxpFX62lyquU=;
	b=XrwnYAnz7XkhgDEaFxQxqAEy4Gd55aWvHu/0FtjC0DGcj2npkVm4LhaozhvhDCsr+5Sv
	 pWyMKnYJikAFDVvOdV1rPFarrAs6g8ZLtZDYv65BYNpqrTbiBmbJ1f870IA3J8i4ICgDQ
	 DpeN3nWehQbH++l6ED7W4cdLmySVOsFFkR7Ox6OFP0Qr4AW63B8nhw6O4V2hxV/JEgi5l
	 ylHwUvfm0cYZ+3DjyEF4Q/+Haw0TAZgf1/a9NDzqSvyBf6xlpJMkY1aIVld8c08riSqsq
	 NfnIqjruF8G6bcAdOwjg4nVGyKjhDRI69U4QPaCybSurvECmlUpxR+tKUoWEjIfwZfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=jHLvGtx3;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9778606A33A
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 03:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9778606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=jHLvGtx3
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so1977005e9.1
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 19:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796785284; x=1797390084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nk9JdKOMDbidKo76ZrzWWeGOtTzw8IESxpFX62lyquU=;
        b=jHLvGtx3zzUB1Y1GHCExlbvyP4957nLst/D8pAxgIy/BOD+p/d33yuOfjmE6GLk4WI
         8RzEtIW9/RggEKgd78+53cLpes7jd8Cw0JEY5fq6f3OvhwMWu6z60edQ7YP6VcTR4m78
         X7ez8cksuzew4C16rJ+PnJJJD+DJ7q8qVawEQgTznxCH0CY9GI6HVafUCu2IuGcmt+pj
         M31AhSp91uP0hsgnStgiwl6SzIQhWvC3ar4sWpD+AW66D+uDakSTzhjdbkd1wS0hhBYH
         tjpUyr98eT7il5lOrYNSAj3dMqez8vbAgaULqSnTDPeyg0SpuHTjYIJeYDsu4QU56+Ex
         vZbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785284; x=1797390084;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nk9JdKOMDbidKo76ZrzWWeGOtTzw8IESxpFX62lyquU=;
        b=dNi/BS/iADvUJhR0m43qRqhkPjRpthBKbw7jFi87mofCzV2rbaYzbKNLyTv7YWJ/8n
         M/2QIzD0EiPgklL81p+TWKALSxrAl3F8+1mdbnPuRTtSc0b7rYDh2s3UuMFUxgQpkXXZ
         ds8FyptZrAM8NAyFtOIMg5UstEsRcIJ8fv9iZPTDqsPO15/4hmRsEGke2WzEGZkWkn5E
         JCLor1efFd0lnKU4By4BuSwT9x1IC34YkBYs8vOoSQOihWyj5DgdjCLQ7RPoxIKWgb5Q
         ZJ6Hu1cCJ/lOdC+FImPM8BFmbO0s6YLKwtbOHyWmTde+ESPF30AjIw3eid/p5BCBh12N
         Cylg==
X-Gm-Message-State: APuU4Z+ebUS4jOC5mfphDvDCl61IJuSLv72kVOzyLFjKEPvIZvaz5jSc
	W8hc7jBAFDBcEBD1TjW2vOrLHsvPv2r0/CbOpD4Yb0qHcr9+MOheHy124jganj7/uGk=
X-Gm-Gg: AZFdTZc2z4g97fSuHukM8wSKF2AqTUbvVhnvVQjEkVhHFtF/P2UH/D+E0sRrqJMgtFq
	H3Z6IBYq3jtXbS2jvBzql9Qh5Eqs4Mk5brWNThFa+UKCjENVP4j32NSffKTeuF8HWCuGtZmh3oY
	G/kLRS4y5bkiqmBTi1zfMwWPaFB6nueWL5Lagwmoy82Qw3JE+7J77/8CRcnGwl5U4+AbQA+4u1q
	4vuLqa/l73EE3wiJ5ZVeIqupUbugU4H75ZSCsBO258cop3+5HasoVqHLJVfyFAD42fOGlvTO4Zh
	DdMeT98mUaj1JxdTvse0cK+cIQwnVzM97+S4utgp3oAKVUAjJCxDnfoUpXmiNsF2yx2llZE5w4E
	7FsbI70VgDP7wJPyzhEZrhsDUKyVrI0yC6FdKjoWZw3f7gWOHR+NSW8nCXPsOtv8Af8NpI8ADup
	CIp3oFkBDQjnOsR1PYleTtZYF+/bLccXHbH5fB/FF/KluqAk2j7gmiWFNgIehPGux8oQHfHTPb6
	wUvVy0FMprl2VTC8HdJE4/lQi3z7aC235hvlmz7uLs7uJ9GTOox2CRXWCtjVMYOjeYWk1+HLoQu
	HYy3GRKtp2YBlbpF7timHoP2ETdmQT1Gpm4j62qvfDxb+CbxCTQ4u65JQqyV5eSyN7GnqDKisZe
	p6ozyQSfjbYV4UU797Kho9p5F05XqTMEwNH4OZO73hn3yibCq/bMA8IohDpJlJW0UeFJ1cvOtd/
	Sb83VUcic8r/y1XAqNBnz866R15g==
X-Received: by 2002:a05:600c:4747:b0:4bc:a0f:f72c with SMTP id 5b1f17b1804b1-4bc0ed26afcmr27352625e9.21.1796785284030;
        Tue, 08 Dec 2026 19:01:24 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm2846664f8f.26.2026.12.08.19.01.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 19:01:23 -0800 (PST)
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
Subject: [PATCH v2 1/3] scsi: target: iscsi: only continue a Text command that is waiting for it
Date: Wed,  9 Dec 2026 02:55:40 +0000
Message-ID: <20261209025542.89773-2-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209025542.89773-1-tomas@solveintelligence.com>
References: <20261209025542.89773-1-tomas@solveintelligence.com>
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
that its last Text Response announced that tag, that the previous part
is done with, or that the command has not been continued already.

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
It returns a command only if it is a Text command marked
ICF_TEXT_CONT_READY whose pending Target Transfer Tag matches a request
that is a single, empty PDU.  Claiming the command clears that flag
and sets ICF_TEXT_CONT_CLAIMED, both under istate_lock, so a part can
be continued only once, and the command stays out of
ISTATE_SENT_STATUS, where an ExpStatSN acknowledgment could release
it, until the next part has been sent.

iscsit_build_text_rsp() sets ICF_TEXT_CONT_READY for a part that is
not the last, since the initiator may answer as soon as the part
arrives, and clears ICF_TEXT_CONT_CLAIMED.  After a part has been sent,
iscsit_response_queue() and isert_do_control_comp() move the command
to ISTATE_SENT_STATUS only if no request has claimed it meanwhile.

iscsi_target and cxgbit send the parts from the TX thread, in order,
and copy the data, so a claim cannot disturb the part being sent.
isert sends asynchronously: building the next part reuses pdu_buf_dma
and tx_desc and frees cmd->buf_ptr, and a claiming request with an old
CmdSN has the TX thread free the command.  Both now wait until the
completion of the previous part has unmapped it, and that completion
is handled as a Text Response even if a claim has changed i_state.
The waits are interruptible; the TX thread gets SIGINT when the
connection is closed.

Reset the tag when the last part is built, so that a completed
exchange cannot be continued; that part now carries the reserved tag,
as RFC 7143 asks.

This also rejects a Text Request that names a command of another type,
carries data or is not final, instead of turning the live command into
a Reject.  James Sawyer reported the data case [1], and the Sashiko
reviews of his patch and of two patches by Andrew Stellman describe
more ways in which such a request disturbs a live command [2][3][4].

Reproduced on 7.3.8 and on mainline a881f0a88e12, arm64 under QEMU,
with KASAN and with a non-debug configuration.  With this change the
reproducers no longer trigger, and SendTargets exchanges in one and in
several parts still complete, also when the TX thread is held between
sending a part and updating the command's state, and over iSER with
soft-RoCE.  cxgbit is compile-tested only.  The analysis and this
change were done with the help of an AI assistant (Claude).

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
 drivers/infiniband/ulp/isert/ib_isert.c     | 59 +++++++++++++++++++--
 drivers/infiniband/ulp/isert/ib_isert.h     |  2 +
 drivers/target/iscsi/cxgbit/cxgbit_target.c |  2 +-
 drivers/target/iscsi/iscsi_target.c         | 23 +++++++-
 drivers/target/iscsi/iscsi_target_util.c    | 49 +++++++++++++++++
 include/target/iscsi/iscsi_target_core.h    |  4 ++
 6 files changed, 132 insertions(+), 7 deletions(-)

diff --git a/drivers/infiniband/ulp/isert/ib_isert.c b/drivers/infiniband/ulp/isert/ib_isert.c
index efa8d7b78..222cf0cef 100644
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
 
@@ -1688,6 +1688,27 @@ isert_rdma_read_done(struct ib_cq *cq, struct ib_wc *wc)
 		target_execute_cmd(se_cmd);
 }
 
+/*
+ * While a Text Response part that is not the last one is in flight, a Text
+ * Request may claim the command and change its i_state.  The completion of
+ * that part still owns the command: it is handled as a Text Response, and
+ * nothing may build the next part or free the command before it is done.
+ */
+static enum cmd_i_state_table
+isert_ctrl_state(struct isert_cmd *isert_cmd)
+{
+	if (READ_ONCE(isert_cmd->text_in_flight))
+		return ISTATE_SEND_TEXTRSP;
+	return isert_cmd->iscsit_cmd->i_state;
+}
+
+static int
+isert_wait_text_part(struct isert_cmd *isert_cmd)
+{
+	return wait_var_event_interruptible(&isert_cmd->text_in_flight,
+			!READ_ONCE(isert_cmd->text_in_flight));
+}
+
 static void
 isert_do_control_comp(struct work_struct *work)
 {
@@ -1701,16 +1722,32 @@ isert_do_control_comp(struct work_struct *work)
 
 	isert_dbg("Cmd %p i_state %d\n", isert_cmd, cmd->i_state);
 
-	switch (cmd->i_state) {
+	switch (isert_ctrl_state(isert_cmd)) {
 	case ISTATE_SEND_TASKMGTRSP:
 		iscsit_tmr_post_handler(cmd, cmd->conn);
 		fallthrough;
 	case ISTATE_SEND_REJECT:
-	case ISTATE_SEND_TEXTRSP:
 		cmd->i_state = ISTATE_SENT_STATUS;
 		isert_completion_put(&isert_cmd->tx_desc, isert_cmd,
 				     ib_dev, false);
 		break;
+	case ISTATE_SEND_TEXTRSP:
+		if (!isert_cmd->text_in_flight) {
+			/* The last part: the command is freed. */
+			cmd->i_state = ISTATE_SENT_STATUS;
+			isert_completion_put(&isert_cmd->tx_desc, isert_cmd,
+					     ib_dev, false);
+			break;
+		}
+		/* Unmap this part before the next one can be built. */
+		isert_completion_put(&isert_cmd->tx_desc, isert_cmd,
+				     ib_dev, false);
+		spin_lock_bh(&cmd->istate_lock);
+		if (!(cmd->cmd_flags & ICF_TEXT_CONT_CLAIMED))
+			cmd->i_state = ISTATE_SENT_STATUS;
+		spin_unlock_bh(&cmd->istate_lock);
+		store_release_wake_up(&isert_cmd->text_in_flight, false);
+		break;
 	case ISTATE_SEND_LOGOUTRSP:
 		iscsit_logout_post_handler(cmd, cmd->conn);
 		break;
@@ -1754,16 +1791,22 @@ isert_send_done(struct ib_cq *cq, struct ib_wc *wc)
 	struct isert_cmd *isert_cmd = tx_desc_to_cmd(tx_desc);
 
 	if (unlikely(wc->status != IB_WC_SUCCESS)) {
+		/* Unless a part is in flight, the command is freed below. */
+		bool text_in_flight = isert_cmd->text_in_flight;
+
 		isert_print_wc(wc, "send");
 		if (wc->status != IB_WC_WR_FLUSH_ERR)
 			iscsit_cause_connection_reinstatement(isert_conn->conn, 0);
 		isert_completion_put(tx_desc, isert_cmd, ib_dev, true);
+		if (text_in_flight)
+			store_release_wake_up(&isert_cmd->text_in_flight,
+					      false);
 		return;
 	}
 
 	isert_dbg("Cmd %p\n", isert_cmd);
 
-	switch (isert_cmd->iscsit_cmd->i_state) {
+	switch (isert_ctrl_state(isert_cmd)) {
 	case ISTATE_SEND_TASKMGTRSP:
 	case ISTATE_SEND_LOGOUTRSP:
 	case ISTATE_SEND_REJECT:
@@ -1992,6 +2035,10 @@ isert_put_text_rsp(struct iscsit_cmd *cmd, struct iscsit_conn *conn)
 	u32 txt_rsp_len;
 	int rc;
 
+	/* The next part reuses tx_desc and pdu_buf_dma and frees buf_ptr. */
+	if (isert_wait_text_part(isert_cmd))
+		return -EINTR;
+
 	isert_create_send_desc(isert_conn, isert_cmd, &isert_cmd->tx_desc);
 	rc = iscsit_build_text_rsp(cmd, conn, hdr, ISCSI_INFINIBAND);
 	if (rc < 0)
@@ -2021,6 +2068,8 @@ isert_put_text_rsp(struct iscsit_cmd *cmd, struct iscsit_conn *conn)
 
 	isert_dbg("conn %p Text Response\n", isert_conn);
 
+	isert_cmd->text_in_flight = hdr->flags & ISCSI_FLAG_TEXT_CONTINUE;
+
 	return isert_post_response(isert_conn, isert_cmd);
 }
 
@@ -2203,6 +2252,8 @@ isert_immediate_queue(struct iscsit_conn *conn, struct iscsit_cmd *cmd, int stat
 
 	switch (state) {
 	case ISTATE_REMOVE:
+		if (isert_wait_text_part(isert_cmd))
+			return -EINTR;
 		spin_lock_bh(&conn->cmd_lock);
 		list_del_init(&cmd->i_conn_node);
 		spin_unlock_bh(&conn->cmd_lock);
diff --git a/drivers/infiniband/ulp/isert/ib_isert.h b/drivers/infiniband/ulp/isert/ib_isert.h
index 519b17e54..a5decb71e 100644
--- a/drivers/infiniband/ulp/isert/ib_isert.h
+++ b/drivers/infiniband/ulp/isert/ib_isert.h
@@ -154,6 +154,8 @@ struct isert_cmd {
 	struct scatterlist	sg;
 	bool			ctx_init_done;
 	bool			ctrl_counted;
+	/* A Text Response part that is not the last one is being sent. */
+	bool			text_in_flight;
 };
 
 static inline struct isert_cmd *tx_desc_to_cmd(struct iser_tx_desc *desc)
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
index 2b4956f46..fa12b209f 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -3481,12 +3481,22 @@ iscsit_build_text_rsp(struct iscsit_cmd *cmd, struct iscsit_conn *conn,
 
 	if (completed) {
 		hdr->flags = ISCSI_FLAG_CMD_FINAL;
+		/* The exchange is over, no Text Request may continue it. */
+		cmd->targ_xfer_tag = 0xFFFFFFFF;
 	} else {
 		hdr->flags = ISCSI_FLAG_TEXT_CONTINUE;
 		cmd->read_data_done += text_length;
 		if (cmd->targ_xfer_tag == 0xFFFFFFFF)
 			cmd->targ_xfer_tag = session_get_next_ttt(conn->sess);
 	}
+
+	/* Answer any claim; a part that is not the last may be continued. */
+	spin_lock_bh(&cmd->istate_lock);
+	cmd->cmd_flags &= ~ICF_TEXT_CONT_CLAIMED;
+	if (!completed)
+		cmd->cmd_flags |= ICF_TEXT_CONT_READY;
+	spin_unlock_bh(&cmd->istate_lock);
+
 	hdr->opcode = ISCSI_OP_TEXT_RSP;
 	padding = ((-text_length) & 3);
 	hton24(hdr->dlength, text_length);
@@ -3813,13 +3823,22 @@ iscsit_response_queue(struct iscsit_conn *conn, struct iscsit_cmd *cmd, int stat
 	case ISTATE_SEND_ASYNCMSG:
 	case ISTATE_SEND_NOPIN:
 	case ISTATE_SEND_STATUS_RECOVERY:
-	case ISTATE_SEND_TEXTRSP:
 	case ISTATE_SEND_TASKMGTRSP:
 	case ISTATE_SEND_REJECT:
 		spin_lock_bh(&cmd->istate_lock);
 		cmd->i_state = ISTATE_SENT_STATUS;
 		spin_unlock_bh(&cmd->istate_lock);
 		break;
+	case ISTATE_SEND_TEXTRSP:
+		/*
+		 * A Text Request may have claimed the next part while this one
+		 * was being sent; the command then has to stay where it is.
+		 */
+		spin_lock_bh(&cmd->istate_lock);
+		if (!(cmd->cmd_flags & ICF_TEXT_CONT_CLAIMED))
+			cmd->i_state = ISTATE_SENT_STATUS;
+		spin_unlock_bh(&cmd->istate_lock);
+		break;
 	default:
 		pr_err("Unknown Opcode: 0x%02x ITT:"
 		       " 0x%08x, i_state: %d on CID: %hu\n",
@@ -3952,7 +3971,7 @@ static int iscsi_target_rx_opcode(struct iscsit_conn *conn, unsigned char *buf)
 		break;
 	case ISCSI_OP_TEXT:
 		if (hdr->ttt != cpu_to_be32(0xFFFFFFFF)) {
-			cmd = iscsit_find_cmd_from_itt(conn, hdr->itt);
+			cmd = iscsit_find_text_cmd_from_itt(conn, hdr);
 			if (!cmd)
 				goto reject;
 		} else {
diff --git a/drivers/target/iscsi/iscsi_target_util.c b/drivers/target/iscsi/iscsi_target_util.c
index c1888c42a..72d657130 100644
--- a/drivers/target/iscsi/iscsi_target_util.c
+++ b/drivers/target/iscsi/iscsi_target_util.c
@@ -354,6 +354,55 @@ struct iscsit_cmd *iscsit_find_cmd_from_itt(
 }
 EXPORT_SYMBOL(iscsit_find_cmd_from_itt);
 
+/*
+ * A Text Request with a valid Target Transfer Tag asks for the next part of a
+ * SendTargets response that did not fit into one Text Response.  It names the
+ * command by Initiator Task Tag only, so check that this is a Text command
+ * whose last Text Response announced that tag, that the transport has marked
+ * it ready to be continued, and that the request is a single, empty PDU, as
+ * iscsit_setup_text_cmd() would otherwise turn the command into a Reject.
+ *
+ * iscsit_build_text_rsp() sets ICF_TEXT_CONT_READY for a part that is not the
+ * last one; a transport must not build the next part before it is done with
+ * the previous one.  Claiming the command clears the flag, so a part is
+ * continued at most once, and keeps the command out of ISTATE_SENT_STATUS, so
+ * that an ExpStatSN acknowledgment cannot release it until the next part has
+ * been sent.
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
+		    (cmd->cmd_flags & ICF_TEXT_CONT_READY) &&
+		    cmd->targ_xfer_tag == be32_to_cpu(hdr->ttt) &&
+		    (hdr->flags & ISCSI_FLAG_CMD_FINAL) &&
+		    !(hdr->flags & ISCSI_FLAG_TEXT_CONTINUE) &&
+		    !ntoh24(hdr->dlength)) {
+			cmd->cmd_flags &= ~ICF_TEXT_CONT_READY;
+			cmd->cmd_flags |= ICF_TEXT_CONT_CLAIMED;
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
index 5cc688b3f..bcdffd645 100644
--- a/include/target/iscsi/iscsi_target_core.h
+++ b/include/target/iscsi/iscsi_target_core.h
@@ -154,6 +154,8 @@ enum cmd_flags_table {
 	ICF_OOO_CMDSN				= 0x00000080,
 	ICF_SENDTARGETS_ALL			= 0x00000100,
 	ICF_SENDTARGETS_SINGLE			= 0x00000200,
+	ICF_TEXT_CONT_READY			= 0x00000400,
+	ICF_TEXT_CONT_CLAIMED			= 0x00000800,
 };
 
 /* struct iscsit_cmd->i_state */
@@ -911,6 +913,8 @@ static inline u32 session_get_next_ttt(struct iscsit_session *session)
 }
 
 extern struct iscsit_cmd *iscsit_find_cmd_from_itt(struct iscsit_conn *, itt_t);
+struct iscsit_cmd *iscsit_find_text_cmd_from_itt(struct iscsit_conn *conn,
+						 struct iscsi_hdr *hdr);
 
 extern void iscsit_thread_check_cpumask(struct iscsit_conn *conn,
 					struct task_struct *p,
-- 
2.47.3

