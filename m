Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299173;
	b=NMucckxrQZdZdgo76Bl0/a8OsrMuoEvSqhKfGykYmMx1Zsy4RIaRF6R/vJ+plWznIXfF
	 6/at7ZysdKRPEcDP2cjdeIzYkR/tvg/R4HXr2Vn88gUduD1m91+S382ZCfnPYGKdJSOzC
	 3TGcgtkfrOB81chKn1PlGZcxcY39xTMXtYEjWJXyvo1TAtXukhgDtbUxk73i64agoqlP3
	 cU0hw1j+Wt9TP0HP+twYXvkxauQofMPDVJi+wji9dLCHphcm+nx6DDJasj/mF1lJgmHXP
	 qmx6SWrBHXfENiMG76OzW2W3a3Asy7461S68XJH3XwojdbNiZ6VKsbX+KTmUv4SOI6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299173;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v81XPVDuhw8OykX+aJSr8eUEaMry/fdgHXrP4+aMLOs=;
	b=aK9AjMJVyIKVXhC9xSkJZpyCZ7laseAHcnMOuKXQPwOhq0xq/WrKRBmg2dZ6xPu+xd9t
	 sQeJ1uh/Qv1IxoKIgHf2mQYrcuHYLVJ0RsH/MX1ya0uCpZ40Vws+b05xySFURPhn3gv2E
	 egO7j0e1K7u3BLvHB0kfVv20S0e88fi/rXD0FVWl7MGRPTo6LW2AyIxJtOTx7rhm3z0lE
	 +AOF4zAM0ckk0kyt+8tKtyQMsT1dm146L8Qa048M7Cs7WtWrrzOXx/tEsQWjhDeVOocot
	 y12RzKphd1s2/ibG39/M9+655xOY3aSN2KIz6P57RWzHGT99f85j7RVy96Ill31Fe0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MddxUw0B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E41606A322;
	Thu,  3 Dec 2026 11:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MddxUw0B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796299173;
	b=Cnm22XkWat1XVqfYrWh2PIhSzM8ScuW4aN+zntGUUg3vRV0KgNTI7lgb+lA9uSbzJLwK
	 Tdg7rVnbu8I6NZYWB3CFn9auiFeIO0I2PYDtjn0rmROEH9PkHv0NfaD7nZ99cFwepyzE7
	 ugTVa718XaKB8JhOWXg2eywU+TqNt3dY9da5OY7A5a14Oye1PCaRKMfKoNcbQcPCdTMuE
	 dbcwpne6oLn8H8I5UrFogJvNUosMNmUe83UopuoX7+NNtxaRrJ2Py36oQjXQgdb1htZZ9
	 3KqQwxv0HX9OWZHbuRM0UIIdJllzKpnlxB/O1OYEZkhIO+aC9THeWlPHxvAcQBTH2OA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796299173;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v81XPVDuhw8OykX+aJSr8eUEaMry/fdgHXrP4+aMLOs=;
	b=kFqQGIS6UTYbRDdZtfL/miXAHSMPPPVZWmrUE4G28L+oPlmfShZaGmnsYMVw+f+pvNfo
	 VAIQVmGduy6jRLS80miTRptQnllaFa6+I5BaPCd9DGIU8nb/tF0dx9BURrfg4KM7rdOS2
	 pU4NYoa9iQPF32X25/P8OE287N0jvc9JoNtezaOfcY1EdS9DM9shrT+jdmWMaFAifkvcX
	 /O1n2FENWNNULi8jLWCLzemjerF6ipknNO/iEHC5Dq4cBTNiem+XU0AfLgaN2BSp49R8O
	 SpB92JWTppmIVVwtHPcPwYKnxE7eMnA+g6nstCNUG4peEFhT5kUJ/x+8UMmJylL0tIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F0B3D1F0089B;
	Thu,  3 Dec 2026 11:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299173;
	bh=v81XPVDuhw8OykX+aJSr8eUEaMry/fdgHXrP4+aMLOs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MddxUw0BV6sGMV9y3ou2jSisMNhXIda18w/CyrSaY6o3w6TwrEGhFHZGp+/OeMny5
	 GNsiYoM4b9Q+07dyBf1xN4YMPdA0u81LKkyoGE034AtTCPx/KNSLjmf2J5ZqeJUO6Q
	 vE8CccLqUiGU9VsZz103D0OcLVGHQ3C2qNM0FpnINoHiuu1JcfZC+1QiKvNV4co2+Q
	 2jo0LVtYZPBwsdQ48H2WGmh4eCr0L7I7LHOqrei+wtvJvLku1rp1FPhxkIHCRXMuTb
	 DWDSfXgUnV3D1ipohh0sUZHj0jfqsPOi3tVBMk64fT/jqpydr+tMjmW7+/wUWIO/KV
	 RMeTyafoJPj1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 823CC4F935;
	Thu,  3 Dec 2026 11:59:32 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 03 Dec 2026 11:59:24 +0000
Subject: [PATCH] scsi: target: iscsi: do not re-add a listed command on
 Text continuation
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
Message-Id: <20261203-iscsi-text-double-listadd-v1-1-dff966a10cf0@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqEMAyF4VeRrA3UCl7mVcSFNlEziEpTRRDff
 eq4/Dic/wJlL6zwSS7wfIjKukRkaQJu6paRUSgarLFFZk2Ook4FA58Bad37mXEWDR0RxtVQbaq
 yrgqI/83zIOe/3bSvde+/7MIThPv+AQUttRx9AAAA
X-Change-ID: 20261203-iscsi-text-double-listadd-2030d9087986
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, security@kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796299172; l=3320;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=2wN0amuf+/CaIhqKuSBECMgTwMVxwXpZQ2gbFga8oA8=;
 b=cNWXx3pbvdD9VwH7Dksvax5n6Mjbhy03DfK8fP9jfAErfqtvVv9rH1H3cTqBwDzTjgRDC7kub
 NtEIhTvYUOQADW6bjMneZr4MBGolD9Zx1rfdNNxUVnqx4zTDUBkEL+s
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

A Text Request with TTT != 0xFFFFFFFF reuses the command found by ITT
through iscsit_find_cmd_from_itt(), which walks conn->conn_cmd_list, so
that command is already linked there. If the PDU carries a
"SendTargets=" payload, iscsit_process_text_cmd() calls
list_add_tail(&cmd->i_conn_node, &conn->conn_cmd_list) on it again.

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

Only link the command if it is not already on the list. i_conn_node is
initialised in iscsit_allocate_cmd() and every removal uses
list_del_init(), so list_empty() is a valid test. This covers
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
  ITT lookup can return a non-Text command (e.g. SCSI), which
  iscsit_setup_text_cmd() then re-initialises. Rejecting the PDU unless
  cmd->iscsi_opcode == ISCSI_OP_TEXT in the TTT != 0xFFFFFFFF branch
  (iscsi_target, isert, cxgbit) would close that too.
---
 drivers/target/iscsi/iscsi_target.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 124ff269b8e7..1cbec5f1447f 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2226,8 +2226,13 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 		goto reject;
 	}
 
+	/*
+	 * A Text Request with TTT != 0xFFFFFFFF reuses the command found by
+	 * ITT, which is already on conn_cmd_list. Only link new commands.
+	 */
 	spin_lock_bh(&conn->cmd_lock);
-	list_add_tail(&cmd->i_conn_node, &conn->conn_cmd_list);
+	if (list_empty(&cmd->i_conn_node))
+		list_add_tail(&cmd->i_conn_node, &conn->conn_cmd_list);
 	spin_unlock_bh(&conn->cmd_lock);
 
 empty_sendtargets:

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261203-iscsi-text-double-listadd-2030d9087986

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


