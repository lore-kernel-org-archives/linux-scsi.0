Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777571;
	b=TFqGz+rFKA5rUsUjKO31nO2LKj1t4O+3rljw2n4szrCdgQ4FNozMQRs2YofnJCRPkHAe
	 2mcMUGWHL1xJ+pjX1cGta/L9gsqQmZ062R4HtkVn9olKfqBfL73cMduYvQRfEqfMILWfL
	 /8FCFD+hakjWpFs7Jc1WvJQkPZqVkRZk9M+L1+x1oNG2RaZWMry9O+vlWt6DRbQrGw42/
	 01GVhGqdfT8cNh6bTislOICrWQKb/tuNrsI/pvdk984+4AH3C2zvvAkZWMC+4cybQHsHv
	 7ev8oKvYod8JHJZmMMj/cqB87rTWh1wQ4V6QQZaj59J4LvhjcurAnIoBDf+mzJSOssw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=EHdcLKTf4nJo8DzuYfuePHs9CyGrYZLRApEZTYHsprw=;
	b=I+NocFlawnCMnETaNH7Kq2z7EOxnWbaqYmyyaKtZgeFjqQ+EnWq881M/VdI5pav6yO/a
	 XCTYODES2S+oZ7kI0VxX4yiq0vvwM8lSbTLmivlaUm9IbU+wZs2E4JWDZbq0qTxaS12fu
	 hUnISYsvNOOuybXiY9EixvbbQQslkNtKml5WdKdiJGi77NCZ3j7/KCzPAbJr4nSRtYgXX
	 DTxLAy3bV7YNFC0LEJekQyi/pvzQMAJN5+i4BOpGpnLJ2FNHebJ9WcS0W5107Wp20cJZE
	 //OEs0JrOQFcYdECk0wzHht0prXPG83gQFla4zV3i9Ihu2JivlaJS1ZLgkuxIeQUwTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=PEJ40R0x;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E700A606A31D
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 00:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E700A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=PEJ40R0x
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so133428f8f.1
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 16:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796777569; x=1797382369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EHdcLKTf4nJo8DzuYfuePHs9CyGrYZLRApEZTYHsprw=;
        b=PEJ40R0x6gXDIrDHkzTZfObER33prThUEhUoKXMpTwhFNX61r5X+5OGVsT4CB6Uqvs
         5bb9UvCDFhqkDFsolMFJSeVuQOyeQS9LAi2SG6orGBtr9lpX9jt+8iecXV3DeR+ocgai
         xK93sLjajmCUsa/2hqo9hbmoLDLeG3liQdKMfM9GNSzaDzr1oD2F8r9i5Ql7ShLlX11c
         ObGQIIRT863VBBvukUIVL2/shnsGYg89wv/W0HcwcMScO5629JbWb1flbYDZkT8wxU9j
         III1q3Ml15KREFO/yRw78NvrKVuE12r9/Wwjh6iFYQrLEBUCOj1BRnrUvqdstdWixyfM
         /rGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777569; x=1797382369;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EHdcLKTf4nJo8DzuYfuePHs9CyGrYZLRApEZTYHsprw=;
        b=RiU8Lft2ftcGvDbjP5AECnA6un+CprgauQvkFLcGJwynCW20eDviNgXSC9aGClDusf
         gSJi+5gd91DV7PF5jtPI8gZwxk+tC3vlE9UaZeAE5NGZJzlaom8z9ek5TqAEk54ocs5o
         wPwfGyUR1rw8Nm0IPHs2oTBEx3jFQN7slFvICcdqOMW+hHvz9rDqiRJoeNyePht36wy5
         QyrAQOOu5mh6wtsIuwMUEVGJIe80en0iOknsTL/B0F5ew4p4rtMBs2S/OkZ/K93A4Xq1
         rRK7+uFBjuuZH50A3f4ZbzK8oqdSptc9J7ii/cZ2ZGNqAasKXO3XSVJVNkhiioTy9bie
         EgBg==
X-Gm-Message-State: AB4q+uE3RMdxB5rCyB0jjqpV8Aj6B6styzE3FpKnUPy0z/0igZZ7Mhta
	tWTukxJoAuGxBcyRaa2j24BfQKgF0DWs9lbyPSaSrPIV23MMRmXXivMPQnEDmrqLhTA=
X-Gm-Gg: AZFdTZfEJBwzm0axCchmDavz/4fdEI5whCunbP4Afo3SGsyQxsul8WzDL45K8BezSrk
	qO1wh1FMYUVwrQwtOH7qOVwDc3J1w7UKmT7IFRx848/vKxOta/Of04y86y9lCFi7QDuJuRto/6w
	EEj5ShtV+VtP5NkHgemclZHtkdOWhf5wsIv7vgz8HXy53ht5U7stHHLHkhE6TvyHi/g3HRblbei
	cDkhxp+2VdByLFTVsHo+WaGpZAZsQp+wXIHBce3ANWQurylGaXX9QUr5zKIfR0bO7wYRLi1s3iE
	yF4iveiGxeodj2UsR+wVvNYKNPWgJ4AiUXpj1blfT3QNnii4+Z84PKS331TNT0m4DuRGlWjo0Or
	x+UOHfYKNUYI9XlrOgnFrGx72SqhWmIzJ+VnSSFX3/SEJStQIU922xzAf28f8Rb6nq/LaH+0Qmn
	5+OZeYvLXmroQJYkGj+vjPfaPGJ5ID3mY5nEvbbFmUISe77TpvO8TQCBFpOBL52n8s5woRG0CuB
	1tJ6bYL8OSCLVODLbuE2LourghaDU3aZ+15XVB5SgE8FGq2s40t0gRuTBduLs6OdYhcmfHC7D1D
	NBdaauVpjAA0RJ5AaKeGQ+4wGlM27XGf9SIPfYDMVLO7du0YedJkbnhmFpMCVSyTXP0mLWkthlU
	L4C16T679XfFQjkT5Rjds9i31dqehx4nB1ssb35uCToaIq+wRbZfXJOJHLr2WyuXyISaOUBy8Iq
	3oML44U6YX/PAKE/b+vy+LJbKL0w==
X-Received: by 2002:a05:6000:18a6:b0:492:3982:a80c with SMTP id ffacd0b85a97d-4e0496eb61amr2205505f8f.29.1796777569458;
        Tue, 08 Dec 2026 16:52:49 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm2856613f8f.2.2026.12.08.16.52.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 16:52:49 -0800 (PST)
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
Subject: [PATCH 2/3] scsi: target: iscsi: keep the SendTargets key across Text continuations
Date: Wed,  9 Dec 2026 00:52:35 +0000
Message-ID: <20261209005237.41766-3-tomas@solveintelligence.com>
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
change the response arrives in three parts.  isert is compile-tested
only.  The analysis and this change were done with the help of an AI
assistant (Claude).

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Cc: stable@vger.kernel.org
Signed-off-by: Tomás Perestrelo <tomas@solveintelligence.com>
---
 drivers/infiniband/ulp/isert/ib_isert.c |  6 +++---
 drivers/target/iscsi/iscsi_target.c     | 18 ++++++++++--------
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/infiniband/ulp/isert/ib_isert.c b/drivers/infiniband/ulp/isert/ib_isert.c
index 7cff1fafe..501fe25a7 100644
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
index 6cb2941db..fb444b5a8 100644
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

