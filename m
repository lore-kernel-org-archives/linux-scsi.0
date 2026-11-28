Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893457;
	b=vp7n1BfUcisZzZz11ZuM1xmbAw+jIj0ANh6qLaD1WjgbwhQ3Yrq/Q9uECP6ldlcJFoYd
	 /6wDWoHMcEfL+Cp3/kI1swUL2Swtiqrlfk+nSOI78u4FUrSRGcshEj2SL/VkH3CvT4lp4
	 82uakePUu1V5I1xzoB8WTsvmke2D//WEDmufZxDxXG4yo2kqMhfFMdbPg02IliANJc44O
	 EyhEH6y2jqowN8hF24jt3jSNO2NEsnias2fvIwP/p4PDCOk5P8ThJnuCT4PE/fx6bhU/q
	 72fWuS5KVV8GD3cSeaqKJvtQ+E5p3npO4RQ63PAZr/saC4zTm/+QVaopttQExzZzH0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5FPwnX4q9h9ylomkqEqYMXYVI44otbBwJwFKczqB4/g=;
	b=OMPgfQTSd6XdHJPmhqgd1T9+6lZf/ILb3rvRKagg44ywDCAEffuioj/gQHDEVV7jwFth
	 zuAlsXU2T1z6dAIXNKbp695ufvKU6MydEqCNrvXV0NItIC+AR6GrS1fIJrZ6rspRBSiwl
	 5NSvkYF2zNwZF5LWg+VlecbfU9pDx6vKuu/RaqIWfOLBAFiuc8Wo5bIVNidNtSSd+QLLa
	 s8HiZhizcO49LnbAPzPIPMbLpITqEmf9EPGrf97Zl1ea0LpXGWo1IsTS9tIZ70am8wG5r
	 ATVyIwwwkmE7qZau41zO45ZsI9fmvPq378Mq801/e6tI4lA8w+C0ufDCgWJ6RDXt4qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FJ1PD06q;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C7C606A332
	for <linux-scsi@vger.kernel.org>; Sat, 28 Nov 2026 19:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C7C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FJ1PD06q
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f1e5d7450so848527885a.2
        for <linux-scsi@vger.kernel.org>; Sat, 28 Nov 2026 11:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795893456; x=1796498256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5FPwnX4q9h9ylomkqEqYMXYVI44otbBwJwFKczqB4/g=;
        b=FJ1PD06q+4Ir0jA/Ppjo0aeKuttuD3t/XnxSxzcxfgxvqKqc+quLSoeMmsF2HdeLqm
         2Gxrs5oMgiMFTXG2bjIJzFFarytBxcpCC3Zdctr6gTYvOg3jUIn2xhOt7rA4wWmkScXp
         olXKo1eWQDs6jdTk1cVfoNaTPb9rbp2AeVhKzQB5F7DdSpNc9XVi+oXHClLqEYqmBV1w
         qmUt8TjUyXfUjIu9xbR9WCXf7VxUvnOe9viTHsIN2kL9AoujeEZ0OS8qd1AYTFEF0gY9
         lCv5B2L2h1dZ5bjjzSDh7eitNe1laxJLOz4HlLN0HmWqDapltRlU4sCw24hER1yU/a3z
         +0XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893456; x=1796498256;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5FPwnX4q9h9ylomkqEqYMXYVI44otbBwJwFKczqB4/g=;
        b=ndnQPvsFbPo6HtMwsncH+vurJLi5BrrX5ZJTTWnX1SC5urCESCNZX79EA8xkLkvKny
         2OzOpRaeyz3kmuQidyKnKo+fWjmVbyIvSJ3tXIFj7wxQU4aQA+w5LzZVgt41U6QfqkDJ
         SxtnCyNxWxhQXB1mevTKvxJfSTgNzKi/nJgKYXs8XGs4C1hv+Ffel2esFED/RlehD/Hk
         tdh7JGzYqiDrWLf8GZkpk66JnCUyodTNuQCeTCWpMUuxl4uBq1fRMuCrvDpdk9Bc0MeT
         FjrVzVqOKyKZNkcrfnNhCwNeRAr4S2JOjzOqtv1Z+6G9wBeyCNuenviPvituAi92bPsF
         606Q==
X-Forwarded-Encrypted: i=1; AL+hErGduBwgqInlwicSNELkn4RaY+BNmEakwq0P7ALg3NjhMzoLKPDxX8PLxMus27q/PEcNyDK1TyxOPZeh@vger.kernel.org
X-Gm-Message-State: APuU4Z8SE5VgWomDuLmQOKGn7GHz5fmKFGTZNSP5SBWYf6bVX0ohR18u
	yLYE2FzoZrBnHinLHTr49J6qMyUMj7b/6PKko6qFNWTmBdMmCiR+NsqGZbB4AsIyykFqTowZTzo
	N9HWnjrGfUg==
X-Gm-Gg: AZFdTZeig5Aa0X1A87W3GhdU4vOExInTSHzOrj1I0wgEjWLJyS4QpKWXDLPCwSPzq3D
	uON6d2Qnp7l/gQrNo8eobMogGsACxBOpqt+kA9rhTCStAlWZl4pwJic1Olh/MVxsGVij0e+Mrnr
	ZZr9eHnOAIwmvMRBgEuj/fL9ADdWsZGwv70GCvghxDAQqUXtZcIQ2IJ0DiIEUiyChlACQW1/+ny
	Bji4JcAZEBwG6DpNE75dpZO+pS8RFRNaboXJI03343jJEaj73/s+ciYBUSkpNsbgCkrb1fUU2r2
	tvsIn07sdheIzLjB5eb/6wBeP0cqpHsQKgwDCQ5fs0hGgmIXiGNuE2t9o4euzFYy319NcDjQ4OB
	GH/VTFmyzSc4z3rEMhjbEDKQq8sHMXNLt5Szskrar3FaBajvRd2jn7jyBNI/tPW0BChw97SOASV
	v367GUJTqZK8YHlTOk8muUhsPXe3ABKj+euditiRoIPZysRt23rrLYb5xoBEduFqg4yx7hX2cLV
	9D5F8MKSFq69VMsU6Ei11R0a0gF6ifQyg7zhQe9hhdzntXrQ5dP8Scb0kKCnRgKdwHCHufhSo/8
	DiwNYIkxK7RTT0hDelUMXKi3AkhZ039EvfvaWWuC3Ch7SStR4wzNKD/dTUqryKQkuVbxn8XD/VR
	70w==
X-Received: by 2002:a05:620a:4386:b0:949:ba11:9612 with SMTP id af79cd13be357-949bab0cc38mr4674516485a.69.1795893456159;
        Sat, 28 Nov 2026 11:17:36 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a4e3:fb15:aef5:60c7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38c903sm2129793985a.19.2026.11.28.11.17.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:17:35 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH scsi-fixes] scsi: target: iscsi: Fix the Discovery session opcode check
Date: Sat, 28 Nov 2026 14:17:35 -0500
Message-ID: <20261128191735.30260-1-bugs@stellman-greene.com>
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

RFC 7143 section 4.3 limits a Discovery session to Text and Logout
requests. The TCP and cxgbit receive loops check this with bit tests,
which pass any opcode with bit 0x04 set, so a Data-Out PDU (0x05) sent
in a Discovery session passes the check and reaches the Data-Out
handler.

Compare the masked opcode with ISCSI_OP_TEXT and ISCSI_OP_LOGOUT
instead. This changes existing behaviour: in a Discovery session,
Data-Out and the other opcodes with bit 0x04 set now take the existing
illegal-opcode reject path. Normal sessions are not affected.

Tested over TCP on mainline in an arm64 QEMU guest. Before the fix, a
Data-Out sent after a Discovery login reached the ITT lookup in the
Data-Out handler; with the fix it was rejected at the Discovery check.
A SendTargets Text request got a Text Response in both cases. The
cxgbit change was compiled but not run.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 drivers/target/iscsi/cxgbit/cxgbit_target.c | 3 +--
 drivers/target/iscsi/iscsi_target.c         | 3 +--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/target/iscsi/cxgbit/cxgbit_target.c b/drivers/target/iscsi/cxgbit/cxgbit_target.c
index 3698f2eb097e37..79fc3ff458dc34 100644
--- a/drivers/target/iscsi/cxgbit/cxgbit_target.c
+++ b/drivers/target/iscsi/cxgbit/cxgbit_target.c
@@ -1301,8 +1301,7 @@ static int cxgbit_rx_opcode(struct cxgbit_sock *csk)
 	opcode = hdr->opcode & ISCSI_OPCODE_MASK;
 
 	if (conn->sess->sess_ops->SessionType &&
-	    ((!(opcode & ISCSI_OP_TEXT)) ||
-	     (!(opcode & ISCSI_OP_LOGOUT)))) {
+	    opcode != ISCSI_OP_TEXT && opcode != ISCSI_OP_LOGOUT) {
 		pr_err("Received illegal iSCSI Opcode: 0x%02x"
 			" while in Discovery Session, rejecting.\n", opcode);
 		iscsit_add_reject(conn, ISCSI_REASON_PROTOCOL_ERROR,
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 03d618cd767218..dcb4c4a8e829f1 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -4088,8 +4088,7 @@ static void iscsit_get_rx_pdu(struct iscsit_conn *conn)
 		opcode = buffer[0] & ISCSI_OPCODE_MASK;
 
 		if (conn->sess->sess_ops->SessionType &&
-		   ((!(opcode & ISCSI_OP_TEXT)) ||
-		    (!(opcode & ISCSI_OP_LOGOUT)))) {
+		    opcode != ISCSI_OP_TEXT && opcode != ISCSI_OP_LOGOUT) {
 			pr_err("Received illegal iSCSI Opcode: 0x%02x"
 			" while in Discovery Session, rejecting.\n", opcode);
 			iscsit_add_reject(conn, ISCSI_REASON_PROTOCOL_ERROR,
-- 
2.53.0

