Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301273;
	b=P+9sI5bTO5D6LGtIXfy5d64Tt553ii+mgFB3c0PehzMH4wN68sg3EDRr7DFOmsrm1CzE
	 hbhbd9yVxtnvECV8uXXRpettADSc4CLqn1v9ssnARrwz4KbGltKzXIvmy2kry5vEjFaNP
	 rVUNz/Z3OmGwgOyx0Xe0OAZr+Y/Uxrnsp22im65xP1a6Rt9pyDpMMpr/1+8PEVG4uu7BW
	 X95wZO7MSHPEvYW/h2/UEaBjl5fdvbnEU3CXXZW0A8MFtkbgbQDIV/k0lSdVc88k/tMhW
	 qPRFnAVWCzw1vDog1xxZgfrqTbPsdNoTodGRGj1t7B3L6CqkOLFAg9lX/zho5zhkqew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301273;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a9yqS43htaKMI8pYbe099cdVIQg5G1GYLSt9O2GGKBM=;
	b=RrrlrWrwX69n+m+3gBobih+j5oPRG72u7y7W9szRODRDEA8PaOxsfwkKFeKMYZVG59UE
	 asRaS/rmQTpQPp6ex0FmonSYn2Op9c3eo1YtMWHzVxT3PIzibl8wkhGOA3mIzGwFO28rT
	 g6sw8ttoACqCDr7wsqKzTSPq51Lk3L+NKzQBRLsioNHP/JPfLs1uGFIRR2BimI3eeJmr+
	 ueWXFS/2+gj4CuPYFJbR2q2tG6+CpuB5IPmcIG8MfM2eWIaA3xuLjLkDvOgKtBIg2bZmX
	 e4FhePzEVsxd13b8Y1J8wdzP6sIphUlUY9asjx3dn0a3L93sk02z0GP//NWP3XnTEyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfJFTckS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E494606A330;
	Thu,  3 Dec 2026 12:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfJFTckS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796301273;
	b=SG1RXEnAutpYhmJgTDwwSCUwZRzzrD+vf/cmHxnIhPfxKPTOcC8sVmDGONfG9347m4Xg
	 joI3VwEvhmmg37VwkeAQR1Wr1JDIBt2LevL5Cq6+iOGnE+Z/bDdCzJuf4VlVHkIT+NtJy
	 +pIrPj0MyQPiRjFVKqu/GmbaVwEqVRwk0fluNqYYvTnu4c8V9+V7DprKnLV49Px9pJXWf
	 H+ifVWlyN64aOJqT49D308PrXasAFRMf1+2+BXmrG+p1h5GU2p71DB4FGgre57Nn8RGW8
	 +BBwOm4wGPgEpgEGjkY9Bxf2o5vNZHVGdTabx04cD/katJwvupupv6E9uEIuWeb6Z5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796301273;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a9yqS43htaKMI8pYbe099cdVIQg5G1GYLSt9O2GGKBM=;
	b=TRF5fziNGgEebiljasWPiSHCaYIc22F2UtiTVG/gMWbSXd0kMyuxvp9nOjw3zyjufict
	 /pgEcQXSjcCP7XH2bs7Olo0GGGDZA5g7dAwZTukifUhAyuZstezaHos3H9/DQhdYCXcpd
	 rvrkwl5hBLRlseM0KQfcVBcgwLRl+ENn5NjENksbDWYgYbJidkNrSLvXPmXaMjf46fG+i
	 6mJmN5Rmu9ApLvwlsvKYRY4PvSnyMv6xyrhBEKfGowBkO9FTJuTo0+F4KsRp63VfaPu09
	 JDqaQDu7e2Xpk5UNiGeRuw7VcKtxqlWI5CrOjbOm9m1/Gwx1P3r+ryyH7iC6ImRD7UQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 73D921F000C1;
	Thu,  3 Dec 2026 12:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301273;
	bh=a9yqS43htaKMI8pYbe099cdVIQg5G1GYLSt9O2GGKBM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QfJFTckSNrRsSixBnkbHpTK48b4unnRBnppHMvO/CHPYOfGp6T6atpRctEDFWQXZp
	 ooaKAt9G0bCiU3uQve63mktsb/QX+ROUQlKfFmfVKTPDnxQoQcT+Yh0fwGYgHFGsC8
	 UL0+BWIMj0stY/UhxlTmk5QaAJwenaNKtMJMaeNw/Gp2wsDGTZdoIdeZPXk3Athf6U
	 8/ybR2/0DRdEcz9ErYDwxfSHFb1ZOx53WKc223goxeMEAeX7wu+jYQ6/OiJ3BaiBZ+
	 qsliOYG6Ploflc/fSTd/FdAiE0u+9DJGD2mkBP6j1N1cK/YdBLlKkyG9wmHoBgdT5u
	 4itpogVjIeqBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C30374F95A;
	Thu,  3 Dec 2026 12:34:31 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 03 Dec 2026 12:34:30 +0000
Subject: [PATCH v2] scsi: target: iscsi: reject Text continuations that
 carry data
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-iscsi-text-double-listadd-v2-1-36ebee74657d@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6CMBREr0K6tqStSQVX3sOwKO2vfERq+gEhh
 Ltb8AIuX2bezMoIIgKxa7ayCBMShj6BOmXMNqZ/AEeXmCmhtFTizJEsIR9gHrgLY90B75AG4xx
 PqXClKC5loVny3xE8zsf2vfoxjXULdtgH90aTzBCX43ySe++fn0lyyZ33pdZGCuvFrTUvIDKfB
 WJuQz4+WbVt2xe74+5N3AAAAA==
X-Change-ID: 20261203-iscsi-text-double-listadd-2030d9087986
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, security@kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796301271; l=4248;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=5QB2YP9j8guvDLJSTPxo34nxgNE906r1SzmwrUDOpA8=;
 b=q/9dQqKCq8BQAn7CyNLXFLm0jE/1+N1p5Tskdmh/ZaHah41n35wBT42zCxDMWWI+0CJdsUbiT
 +HYSR3kCrV1Bx9etzL3Lh4EFSVGJPbxw1ai5SyM13Y/Gknr6UoN9iPY
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

A Text Request with TTT != 0xFFFFFFFF continues an earlier multi-PDU
response and reuses the command found by ITT through
iscsit_find_cmd_from_itt(), which walks conn->conn_cmd_list, so that
command is already linked there. Only empty continuations are handled
(the empty_sendtargets path). If the PDU carries a "SendTargets="
payload, iscsit_process_text_cmd() processes it as a new request on the
reused command and calls list_add_tail(&cmd->i_conn_node,
&conn->conn_cmd_list) on it a second time.

A Text command stays on conn_cmd_list until the initiator's ExpStatSN
acknowledges it, so the initiator controls whether it is still listed.
Discovery sessions accept Text Requests and do not require
authentication by default (iscsit_load_discovery_tpg()).

With another command after it (H -> X -> Y), re-adding X passes the
CONFIG_LIST_HARDENED checks and leaves H->next == X, X->next == H,
X->prev == Y. When X is later acknowledged and freed, list_del_init(X)
also passes the checks and H->next still points to the freed command,
so the next walk of conn_cmd_list uses freed memory. If X is the tail,
hardened kernels warn and skip the add; others create a self-loop.

Processing the payload also leaves the reused command inconsistent:
iscsit_setup_text_cmd() has reset targ_xfer_tag, and the
ICF_SENDTARGETS_* flags are OR-ed into cmd_flags without clearing the
previous ones.

Reject a Text continuation that carries data before it is processed.
iscsit_reject_cmd() does not link the command again. This covers
iscsi_target, isert and cxgbit, which all reach this function.

Found by source review only; no reproducer was built. The fix was
compile-tested only: built with W=1 (drivers/target/iscsi/iscsi_target.o)
on v7.4-rc1 without warnings; no iSCSI traffic was run.

This issue was found and the fix written with AI assistance.

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Notes for reviewers (not for the commit):
- Found by source review with AI assistance and not reproduced: I did not
  build a trigger. The fix is compile-tested only. Please treat the list
  analysis in the commit message as reasoning, not observation.
- Related point I have not analysed: in a logged-in session the same
  ITT lookup can return a non-Text command (e.g. SCSI), and an empty
  continuation still runs the empty_sendtargets path on it. Rejecting the
  PDU unless cmd->iscsi_opcode == ISCSI_OP_TEXT in the TTT != 0xFFFFFFFF
  lookup (iscsi_target, isert, cxgbit) would close that too.

Changes in v2:
- Reject a Text continuation that carries data instead of only skipping
  the second list_add_tail(). The reused command was otherwise processed
  with stale targ_xfer_tag and accumulated ICF_SENDTARGETS_* flags
  (pointed out by the Sashiko review of v1).
- Link to v1: https://lore.kernel.org/r/20261203-iscsi-text-double-listadd-v1-1-dff966a10cf0@jamessawyer.co.uk
---
 drivers/target/iscsi/iscsi_target.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 124ff269b8e7..f542098e5d87 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2207,6 +2207,17 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 		}
 		goto empty_sendtargets;
 	}
+	/*
+	 * A Text Request with TTT != 0xFFFFFFFF continues an earlier
+	 * response and reuses the command found by ITT, which is still on
+	 * conn_cmd_list. Only an empty continuation is supported; a new
+	 * request must not be processed on that command.
+	 */
+	if (hdr->ttt != cpu_to_be32(0xFFFFFFFF)) {
+		pr_err("Text continuation with data is not supported, TTT: 0x%08x\n",
+		       be32_to_cpu(hdr->ttt));
+		goto reject;
+	}
 	if (strncmp("SendTargets=", text_in, 12) != 0) {
 		pr_err("Received Text Data that is not"
 			" SendTargets, cannot continue.\n");

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261203-iscsi-text-double-listadd-2030d9087986

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


