Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785288;
	b=DsiyvENdiu0DvZymXSIKeUPZf5rh/CWrJC9iNvOmMDYQzoIOJC8CoEFhPZHYETpD5amL
	 jFDbF6D1l0CEHcnAkwwL5+59XiCxM/w/aCMTxxarOdXfYXOI8gbIW4mj+oGTPqfcuuwsd
	 PzDVro1qtiOj/4c78eoplZ6kHUqOrgqQvvQWQMxII4GBzlUDuX/d6DfeKP1HqYSdpIs0Y
	 l8BN4Q7/skekxkZjrDSa8M/vaVpZU5CbG/vdMRKFHH2fDXJCscobNRMHtDB00ZVvsxZZ3
	 B9U0YFobIzXyVR7Ot7k9kREpj03pSNkxgODKPu8n1Bug5CTaHaYlMuCvPnUBzFgqSOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=aMIRUVjYorgU9OZGDfP2yVo5Goyv/hCf3d/B8+pmQNc=;
	b=UXn/2dR/+oZifzO/u7xjecwENBYZQodW0n0khO6eupb99lWOWRfF9QUbP1UNCDUfyRk5
	 QQFUfMHUWxBKnYC6+5NZsWMbLV1vEepGMAx4VAS632asqFh6QoNttlRaBBmlJXN1tdXle
	 hZYRDrBZvOXHDYraF6ELl7/W2zMR0VrCfDfWAWj7LOW58K/WVsoKEqzQ0GqpG5DqKF0EL
	 GBZc53RkUmjBfU080tN5NkcVx3ck+6tgIPQyb+U0wwPqumk31U82GlsKwO8nqJyQy/kQW
	 XY4DYMSY1JqMeHdZ9iM1QBS7zXbAVWEeuGLnclaGtkJc+efINncW0IM60YOP3eyzOCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=crCIre96;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C47606A338
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 03:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C47606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=crCIre96
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso3026015e9.1
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 19:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796785287; x=1797390087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aMIRUVjYorgU9OZGDfP2yVo5Goyv/hCf3d/B8+pmQNc=;
        b=crCIre96cIrVAgcYvqqdZJOIb1nl4d45o7mN7R/6dxvmGwSYlbfTaUSqoLPRhG5Dul
         GWpewj6gj33Lte1CQn35h5/w4jvYFIYs39eq04b7YEb8T/Ys7TAuK2l6mGDyuT/5bgP6
         L1c2GFa0A5m6Dgl9VxgRvtSElIW/jk4yu2aq2uGdbm7OgnatrZb/X83wNndJDCO7Hz1x
         D9llgXSgc1RPudw2CrjNA7rl6jtThHjGngmLUQBFA76YOxRqjiI2++St6JpAkb6cQybA
         +rbQuZrQ7QE4MuYyahFESBJ1ukJylxoRyelOtm7h0FhlxHBNR7Jd25OrlbpGVOzHLBx0
         kYEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785287; x=1797390087;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMIRUVjYorgU9OZGDfP2yVo5Goyv/hCf3d/B8+pmQNc=;
        b=Q6oqXZm9sSuNjvLPuUgVYRpEFHDVvr8T6oF15PNKb+5NXfT5KbF5UZDf5NMFrO7Jde
         g4C3D4Ee5UmFmB+M2GjvAfWShTPR5olFuN0peH+ukyurXU9Uu1QK275vpczyZNSxRH+8
         9FkpXwr8r0fY92dWgPXH6tkRvhfwIl1iIjN43zluPSmXM2ZSdH1d0WTGN2LIe5q7yk5S
         XL5MHJl2smVuHLPoRvELjZW80OaaZ5K9rNBfyoQGk598bEkZFdTEHhGtPr71kphpCZmV
         nj29epaNEVSLUasqTksWv+ULzIXuvNTzFhDkZH8qvr0urxPINaz5RSJ4uAxiYc+vvCZJ
         Pwow==
X-Gm-Message-State: APuU4Z/HDFs2kNVv1nvkvEHW6PA9a0jlPrycVAa/2xcZOpytViEY0k0/
	9EtZggPy03ebTw/ENdo+/FtLvzuapbITJ9G21E5AALFTx2aLlV3qiJTLugQNB/Vduyk=
X-Gm-Gg: AZFdTZdU0aQANgDkzvJGLRe0joMDsQcwuJdZqRCRsFAMlNKYkJufIbigxVBcvLQ6duX
	I++PwDjLYZLpU3f/PZzJz1Yr6rpxcH9XaomT1z2BtGQ5/h3hDT7bAQA+1l/lQSTV4cebFkVXzQ0
	SVJvXsMWIaRSFS7ns9uhDIWdHQPTPgVeWbBahFkXMsUBNm+tDI1DzEeKYO+K4XI88MsOQXy7hZm
	zINcywboVqhQGP17J/qXG8gUbN6ufjtY8q1zUvBvFZouLblUV+rE3qnspCtGKlsFIbqf8eOBc7X
	mgy/WHAVcnFd/ZcOzplLCTxgkwiJ+Ckk4ZXR9bMvJvFE9zA0YjrlNHJYp6ejsqOdinBJkR+WGLk
	gjx7U6ciIlr7zdzaiLjUVFJJLTfVwmuwCJPsu+dBE6jneW2+NZjRVUcMZIqsNWuHyE/DXwoB8K7
	H2xnuGlgl3Cj8Xma9jwMF5I4oW1orD3kbQBpTKA0sLuvMXUR9qiEpL3dutPFQEbf+vM0m+f7Jqd
	D6m9qVPOSrUtjhQRGR6gTWl9WbDrEnbzjEJMgVjic1PYx49zqeJ9Q+dIBjYaEyrGnQ1xBDMiC+X
	frj/smfJW2kb2c03hXWaeXYLKCKOnxDJnfZ1Xi3tBIoTpZS9AhnF7VU+P4NIFT+/ieIg70eUXyK
	1brQLQQ0Xk/11Lqe36SSq90aKk1R6oYRjoK8SJ63LWpL+YIWVny8QP6yNkNQ67RhOgs3u8lHuxx
	cpbOZYYQa9/SI3IQwjLbV0gTIeVQ==
X-Received: by 2002:a05:600c:3b18:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bc0ed14a7emr28560885e9.9.1796785286879;
        Tue, 08 Dec 2026 19:01:26 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm2846664f8f.26.2026.12.08.19.01.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 19:01:25 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] scsi: target: iscsi: keep the SendTargets key across Text continuations
Date: Wed,  9 Dec 2026 02:55:41 +0000
Message-ID: <20261209025542.89773-3-tomas@solveintelligence.com>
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

iscsit_setup_text_cmd() frees cmd->text_in_ptr for every Text Request,
including the empty one that asks for the next part of a SendTargets
response, because iscsit_process_text_cmd() takes a missing text_in_ptr
as the sign of a continuation.  For SendTargets=<name> the TX thread
still needs that text to select the target, and
iscsit_build_sendtargets_response() passes the NULL pointer to
strchr():

  BUG: KASAN: null-ptr-deref in strchr+0x1c/0x7c
  Read of size 1 at addr 0000000000000000 by task iscsi_ttx/135
   strchr+0x1c/0x7c
   iscsit_build_sendtargets_response.constprop.0+0x10c/0x520
   iscsit_build_text_rsp+0x94/0x2c0
   iscsit_response_queue+0x330/0x8e0
   iscsi_target_tx_thread+0x1c8/0x2dc

An initiator that follows the protocol gets there when the portals of
the target it asks for do not fit into its MaxRecvDataSegmentLength.

Keep text_in_ptr and recognize a continuation by its Target Transfer
Tag.  isert_handle_text_cmd() stored its local pointer, which is NULL
for an empty request, unconditionally; only store it when the request
carries data.

Seen on 7.3.8 and on mainline a881f0a88e12 with a target that has 24
portals and an initiator using MaxRecvDataSegmentLength=512; with this
change the response arrives in three parts.  isert was tested over
soft-RoCE.  The analysis and this change were done with the help of an AI
assistant (Claude).

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/infiniband/ulp/isert/ib_isert.c |  6 +++---
 drivers/target/iscsi/iscsi_target.c     | 18 ++++++++++--------
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/infiniband/ulp/isert/ib_isert.c b/drivers/infiniband/ulp/isert/ib_isert.c
index 222cf0cef..4a38c49f3 100644
--- a/drivers/infiniband/ulp/isert/ib_isert.c
+++ b/drivers/infiniband/ulp/isert/ib_isert.c
@@ -1214,10 +1214,10 @@ isert_handle_text_cmd(struct isert_conn *isert_conn, struct isert_cmd *isert_cmd
 		text_in = kzalloc(payload_length, GFP_KERNEL);
 		if (!text_in)
 			return -ENOMEM;
-	}
-	cmd->text_in_ptr = text_in;
 
-	memcpy(cmd->text_in_ptr, isert_get_data(rx_desc), payload_length);
+		memcpy(text_in, isert_get_data(rx_desc), payload_length);
+		cmd->text_in_ptr = text_in;
+	}
 
 	return iscsit_process_text_cmd(conn, cmd, hdr);
 }
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index fa12b209f..06b8e3702 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2165,8 +2165,6 @@ iscsit_setup_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	cmd->cmd_sn		= be32_to_cpu(hdr->cmdsn);
 	cmd->exp_stat_sn	= be32_to_cpu(hdr->exp_statsn);
 	cmd->data_direction	= DMA_NONE;
-	kfree(cmd->text_in_ptr);
-	cmd->text_in_ptr	= NULL;
 
 	return 0;
 }
@@ -2179,15 +2177,19 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	unsigned char *text_in = cmd->text_in_ptr, *text_ptr;
 	int cmdsn_ret;
 
-	if (!text_in) {
+	/*
+	 * An empty request with a valid Target Transfer Tag asks for the next
+	 * part of the response.  The command keeps its text_in_ptr, which
+	 * names the target a SendTargets=<name> request asked for.
+	 */
+	if (hdr->ttt != cpu_to_be32(0xFFFFFFFF)) {
 		cmd->targ_xfer_tag = be32_to_cpu(hdr->ttt);
-		if (cmd->targ_xfer_tag == 0xFFFFFFFF) {
-			pr_err("Unable to locate text_in buffer for sendtargets"
-			       " discovery\n");
-			goto reject;
-		}
 		goto empty_sendtargets;
 	}
+	if (!text_in) {
+		pr_err("Unable to locate text_in buffer for sendtargets discovery\n");
+		goto reject;
+	}
 	if (strncmp("SendTargets=", text_in, 12) != 0) {
 		pr_err("Received Text Data that is not"
 			" SendTargets, cannot continue.\n");
-- 
2.47.3

