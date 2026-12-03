Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796306575;
	b=LeGfnFo7lV8T8/EiBxbxBrbuEzHbHvDdnpezYJGgQjjFoaN9+ymRvbgeHDYDLBfGPOs9
	 8RdnHV9e+NKswHSZJSZzmeLVWPttC49d34gGgLGC1H970OH0XvzGXbU90rH0OeXVPdhmF
	 AE1Tw2FXgBIhRvaepKs6wkn3XON8L9dU6daFnaFvhNtRqK+PcFi5BFtDSnbQwx21CYukQ
	 iO9sq9wUD6DWkERucz38vYPAD+RkVrGPf0rZcjJsG2cRQv+WUwtxwjtG9D5cS6mXp02WV
	 /sBc+lg7QnahlAQ9683KOuoOTV1F79HD6DOaPsYhtY+SWG6yr/1qEt2lCTyQE27DiOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306575;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iEJ4J1H5VozlPoLC8YvizOXx8XkhbWcJ93ErLET65JA=;
	b=5OWJ1l2nbF6kDKJGDMQmbWKx2QOPdvcsgKLqUyHkielppmdblogAWsTrjnmwVHAlLeyr
	 vpyDM9jedzXlsGnNP20HUgyo1MJV9yQRakAVytpb+mmju6BfUfsFbzk8WXV5nSnKrzG4J
	 4HLE1Btgxlu0VXG2d/P5zfJTTf1DPLPuAQYdMV3Ufbhf4u2KFv41R0ntAvrOL4TW+qzJV
	 45Ul08I1rn6QrxFwsUnhzEU9hLX2C/OD6yFFAM4GtJ/k7dazH6w96EbEPMoBxITydVdxN
	 JQy3Wmn0gWYg2wty8nN5piPADvYU4RBuuVGap6KSN3PJOUb7WQxoB/Nojbe6sqVUeSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/xccgSO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B947606A32D;
	Thu,  3 Dec 2026 14:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/xccgSO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796306574;
	b=pWyQw1F/6svJMRNJwizmrL1KRR4Hwf1M4E0hMSg44GOerafEsK//d/mga//E0O70+Zkx
	 +sUgteueOqRAkfY/oUgkb7YcplWmCKZ190nY0V3irZpHkFLaJEIlTMFrb6fbqEnS0uQJZ
	 B0qipa6Kqov3+sDGW23akkiYQqgoRUSzVWpJs4I7Sm1PIlgL5ms7QB0jWo9Q4tZ+cSoOv
	 eeM6lvYCP0HrLelQLCWpnKftHSm6uuXTiLf1tL8lK3Densct73tnXC/7x8HLxY4LdhYqv
	 ysVabJZrRUJAqqgxbz68S8QDqakcauKyNfVTsrsY+Yz7r0QLvcIFuI1lINcRorf2crw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306574;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iEJ4J1H5VozlPoLC8YvizOXx8XkhbWcJ93ErLET65JA=;
	b=u8ZceRIiE25ifMm4IsAEg6ejrNTdBP2gowNd7l6CP0N465cL+z7JqfBRQ/AnoEa3wCpb
	 nrxuI/FASo6IRrzePneOVB6u3Mv55FVDZSC8kydWhSPRN8ugOoH4BdpxDxLxRDdM/d0Ri
	 dC9soZbR6nmX10WDiBz/RHIHsNNE8ZgrtP5DYI1JUD4DEBlvxgKEUV2Zdo1RxY/PSjegs
	 qbkgbH9xBTF1ics4po4eUDkbHneCXHscx9MrxTKP83kBPQ9pfwT4fqY0gIbw5xWnBrTLz
	 e50222u/Av4Rcw8+4G3JF07cLXF+FcY2rFIJn1R6/HAqp6FmCQAGuaIWI0SnvRm71hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D1FD1F00893;
	Thu,  3 Dec 2026 14:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306574;
	bh=iEJ4J1H5VozlPoLC8YvizOXx8XkhbWcJ93ErLET65JA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=V/xccgSO87rGJyhxyohfulFZZz24o3ZMLWBjRn+w8l5b2hN5RL5Oa/DvWRjDQ0yb3
	 +emo/+ZC5m6DX/zTAQvqKMrPdaPr9I9lC0GY+1FYzybcrsiWZo8zu4ud0ds6KXzlNU
	 bC8uQo5F8D5tFqeUayOni0OCVNbzy4W7TFQLfruinEaHUoA7sWMA9fAPihpVqfE9dc
	 6VLRItTg8M995PJx+VAMbTgIwxQi9bKsRmlN1DKBMnAmNSy4ydY2t03f1JsN0Ee+zU
	 wVL4I/sK5oyMi9W0NGlqv0F/p0oGQYvGmtHii6ZhcgL2QRLwAKvZb6daASV6qWc7UZ
	 KoE0DOaCoJQFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B3B474F9C5;
	Thu,  3 Dec 2026 14:02:53 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 03 Dec 2026 14:02:44 +0000
Subject: [PATCH v3] scsi: target: iscsi: reject Text data on a continuation
 request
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
Message-Id: <20261203-iscsi-text-double-listadd-v3-1-75dd3ef9ce30@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6CMBREr2K6tqQtWsCV9zAuSvsrRQTTDxVCu
 LsFty5YvszMm5kgeAdILoeZeAgOXddGSI8HoivVPoA6E5kIJiQXLKUONTraw9hT0w1lA7Rx2Ct
 jaEyZKVieFbkkcf/2YN24uW/3H+NQ1qD7Vbg2qrjs/LSdB7729vwETjk11hZSKs60ZddavQBRf
 Sbwie6S4UnWvyB2G0U0phJKgOwkz5n5Z1yW5QuHEFaOLgEAAA==
X-Change-ID: 20261203-iscsi-text-double-listadd-2030d9087986
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, security@kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796306573; l=4810;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=UYXaFUJDXjx1NKqBco1RCg9oNtsNzpdWxeOvrKDtdFo=;
 b=j8wIaTjL/SyNXoS9Aw6K8w+S0VSyTzb16hNV3WS5W5qafPZWAfXKWKXwv/kZg1MLMDdc6WQkt
 UE+cqsfJe1wDRsoYRn8JfR4Jfq7oAF66Qlx64xDS+vFxVowkKgcoU5+
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

A Text Request with TTT != 0xFFFFFFFF continues an earlier multi-PDU
SendTargets response. iscsit_find_cmd_from_itt() looks the command up by
ITT on conn->conn_cmd_list, so it returns a command that is already
linked there. Such a continuation is only valid when it is empty. If it
carries a "SendTargets=" payload, iscsit_process_text_cmd() runs a new
request on the reused command and calls list_add_tail(&cmd->i_conn_node,
&conn->conn_cmd_list) on it a second time.

A Text command stays on conn_cmd_list until the initiator's ExpStatSN
acknowledges it, so the initiator controls whether it is still listed,
and discovery sessions accept Text Requests without authentication by
default (iscsit_load_discovery_tpg()).

With another command after it (H -> X -> Y), re-adding X passes the
CONFIG_LIST_HARDENED checks and leaves H->next == X, X->next == H,
X->prev == Y. When X is later acknowledged and freed, list_del_init(X)
also passes the checks and H->next still points to the freed command,
so the next walk of conn_cmd_list uses freed memory. If X is the tail,
hardened kernels warn and skip the add; others create a self-loop.

Reject a data-carrying continuation in iscsit_setup_text_cmd(), before
the looked-up command is mutated, next to the existing Text rejects and
using the same mechanism. This covers iscsi_target, isert and cxgbit,
which all call iscsit_setup_text_cmd() before iscsit_process_text_cmd().

Found by source review only; no reproducer was built. Compile-tested
only (W=1, drivers/target/iscsi/iscsi_target.o, v7.4-rc1, no warnings);
no iSCSI traffic was run.

This issue was found and the fix written with AI assistance.

Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Notes for reviewers (not for the commit):
- Found by source review with AI assistance; not reproduced, compile-tested only.
- The looked-up command for a TTT != 0xFFFFFFFF continuation may still be
  in flight on the TX thread and may even be a non-Text command (the ITT
  lookup has no type check). This patch rejects before iscsit_setup_text_cmd()
  mutates it, via the existing iscsit_reject_cmd() path already used for the
  other Text rejects. The broader question of whether that reject path is
  itself safe on an in-flight or non-Text command is pre-existing and not
  addressed here; happy to follow up if you want it handled.

Changes in v3:
- v2 rejected the continuation in iscsit_process_text_cmd(), AFTER
  iscsit_setup_text_cmd() had already mutated the looked-up command and
  freed its text_in_ptr, then repurposed that command through
  iscsit_reject_cmd(). As the Sashiko review of v2 noted, that is unsafe:
  the command may be in flight, iscsit_add_reject_from_cmd() overwrites
  cmd->buf_ptr without freeing the prior buffer, and it drops a
  target_put_sess_cmd() reference if the ITT matched a SCSI/TMR command.
- v3 rejects in iscsit_setup_text_cmd() before any mutation, so the
  looked-up command is left untouched. The list_add_tail() guard from v1
  is no longer needed and is dropped.
- v1: https://lore.kernel.org/r/20261203-iscsi-text-double-listadd-v1-1-dff966a10cf0@jamessawyer.co.uk
- v2: https://lore.kernel.org/r/20261203-iscsi-text-double-listadd-v2-1-36ebee74657d@jamessawyer.co.uk
---
 drivers/target/iscsi/iscsi_target.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 124ff269b8e7..d33b563ee83e 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2172,6 +2172,20 @@ iscsit_setup_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 					(unsigned char *)hdr);
 	}
 
+	/*
+	 * A Text Request with TTT != 0xFFFFFFFF continues an earlier
+	 * SendTargets response and reuses the command found by ITT, which is
+	 * still linked on conn_cmd_list. Such a continuation must be empty.
+	 * Reject one that carries data here, before the looked-up command is
+	 * mutated, rather than process a new request on it.
+	 */
+	if (hdr->ttt != cpu_to_be32(0xFFFFFFFF) && payload_length) {
+		pr_err("Text data on a continuation request is not supported, TTT: 0x%08x\n",
+		       be32_to_cpu(hdr->ttt));
+		return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR,
+					 (unsigned char *)hdr);
+	}
+
 	pr_debug("Got Text Request: ITT: 0x%08x, CmdSN: 0x%08x,"
 		" ExpStatSN: 0x%08x, Length: %u\n", hdr->itt, hdr->cmdsn,
 		hdr->exp_statsn, payload_length);

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261203-iscsi-text-double-listadd-2030d9087986

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


