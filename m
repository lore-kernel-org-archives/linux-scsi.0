Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463609;
	b=llww+boqT4jfAZrvLUf37gMdw7fMlH8FEMPxD0I3yx1iVEWkiwHzsLEMOr3T+XUf4BCU
	 ZKP9Py9YNB1+vZrJ+mjcDORxs7+n7yEhYhIkjtUzHdtOkvF+SmXQFSRfMppIja/53k2Kx
	 LyZoYo67ZY9NM2OmbcvE6HY3GtBN0vVS4TKQPiSpVysaKxlnOktC6h0xrJYHjJPiLZ3QG
	 QmAx+6ZHwVrWCH7FY/BHwtR35Dyrpjl7xFlLSBdwY6a/f+NY+VQzj3LDBkLE7A3ws0EhO
	 WB7RElVsmTWFbUTSnjQTKLKwKanOdPFYsE/Rw8wymFzFQCEgQzioqBkQc/QkOWoImDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463609;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=dBERKJGTWntXktt86LPMAV7s0dr9FjQ5+/wGLYALImk=;
	b=r7dX8562xPB8mfkjko4W/crdQUPxzGjx8+fuqP0WPv7/mLd/lG+PbFafZXSMDRkRLITw
	 1BM6hTZqg4oHpPsff1GocKq9nyv8FpcjEnpgavRJP4Z/q1/zwJpVK4fbPEiRIm3t6NO74
	 DIPq82L+hVNAQmyDGNy9p+toq64q08sL4CA9ADOphFsuIM2mtrsS3ZinHGPhMc6FI975S
	 6BfiSct9dVgQvm3b5KysZgZnQbTsTFYUcGrKLiofEMju/BRgrCRxN6nAE7cn+p5S8AoaX
	 EQBFcwb1MjQsByxpt5fI41VTk/soNW86jFGFf8OT2OLSoMPQf9OdSgfAd9rWKIvhldw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=KU4WaxRV;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C36606A686;
	Mon, 28 Dec 2026 13:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C36606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=KU4WaxRV
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jycGS0vw3z8Xrr9;
	Mon, 28 Dec 2026 21:13:20 +0800 (CST)
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jycGJ5tDhz5B1KQ;
	Mon, 28 Dec 2026 21:13:12 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798463592;
	bh=eOxe0X4s4/OtExptNlns3VHX9h+jl47LqBjs25p6syI=;
	h=Date:From:To:Cc:Subject;
	b=KU4WaxRVVoK7Sjq84oszBmBC6oSyS8fdJE2o5QtTq4zzvDLgCpfcct6+U032BlzDd
	 kmStL4Kcac6wSmEwpKx155XAL8dCzcOCEAf+vTiTHirmZ26osYyeCx9UwHcOmAcuCj
	 LUl4sCxXyvuM3dtla81ksmnn8I1pv6wl/JrFNYOLuMRbGGnqaT0nNlSzBSabQI5/kW
	 ht80G0/vyLS+u78sT8Gm64hwgYtRH6zwstcsQ1KNjDhyePhT9xdhtOwXWsUQn7owqg
	 FPtC4/i/RJkfu7T0/8HWX3wbtI99j9jg+ogkxlfLyb6EWoR6Q82qAqyT9V6utpQHNJ
	 c2surEecpqKTg==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl2.zte.com.cn with SMTP id 6BSDD7TP001583;
	Mon, 28 Dec 2026 21:13:08 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 28 Dec 2026 21:13:10 +0800 (CST)
X-Zmail-TransId: 2afb6b326066922-c83f5
X-Mailer: Zmail v1.0
Message-ID: <20261228211310904VC-i7DADc3z0e8OIKI8PL@zte.com.cn>
Date: Mon, 28 Dec 2026 21:13:10 +0800 (CST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <mkp@kernel.org>, <linux-scsi@vger.kernel.org>,
        <target-devel@vger.kernel.org>
Cc: <James.Bottomley@HansenPartnership.com>, <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBzY3NpOiB0YXJnZXQ6IGNvcmU6IHN0b3JlIHRoZSBtb3ZlZCByZXNlcnZhdGlvbiBzY29wZSBvbiB0aGUgbmV3IGhvbGRlcg==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BSDD7TP001583
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Mon, 28 Dec 2026 21:13:20 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B326070.000/4jycGS0vw3z8Xrr9

From: Shao Mingyin <shao.mingyin@zte.com.cn>

core_scsi3_emulate_pro_register_and_move() keeps the scope and type of
the existing reservation in the destination registration, as SPC
requires when the SCOPE and TYPE fields of the received command are
ignored.  It reads the scope from pr_res_holder->pr_res_type instead of
pr_res_holder->pr_res_scope, and stores it in pr_reg, the registration
of the I_T nexus that issued the command, instead of dest_pr_reg, the
registration that becomes the new reservation holder.

After a move, the released registration is left with the reservation
type value in its pr_res_scope field while dest_pr_reg is not assigned
the old scope.  If that released registration is still registered and
later becomes the destination of another REGISTER AND MOVE, it becomes
the reservation holder with that bogus scope, and a subsequent RESERVE
or RELEASE with the matching type and LU scope is completed with
RESERVATION CONFLICT instead of succeeding.

Read pr_res_scope for the scope and store it in dest_pr_reg.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-next-20261221 (742bc5bf1c12, QEMU/TCG x86_64 guest) with
a test-only kernel hook that creates a loopback TPG through configfs,
fabricates the sessions, ACLs, device entries and two existing PR
registrations, and calls core_scsi3_emulate_pro_register_and_move() from
A to B and back to A before issuing a normal RELEASE from A.  The
unpatched kernel leaves the moved-back holder with scope 1 (the WRITE
EXCLUSIVE type value) and RELEASE fails with RESERVATION CONFLICT; the
patched kernel succeeds and clears the reservation:

                            unpatched              patched
  RELEASE sense reason      RESERVATION CONFLICT   success
  holder after RELEASE      present (scope 1)      absent

The command, session, ACL and registration objects were fabricated by
the hook; the real configfs TPG only supplies the dependency item, and no
real fabric or initiator commands were exercised.

 drivers/target/target_core_pr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a32876610..04c755b075ef 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -3473,7 +3473,7 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 	 * b) Ignore the contents of the (received) SCOPE and TYPE fields;
 	 */
 	type = pr_res_holder->pr_res_type;
-	scope = pr_res_holder->pr_res_type;
+	scope = pr_res_holder->pr_res_scope;
 	/*
 	 * c) Associate the reservation key specified in the SERVICE ACTION
 	 *    RESERVATION KEY field with the I_T nexus specified as the
@@ -3529,7 +3529,7 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 	dev->dev_pr_res_holder = dest_pr_reg;
 	dest_pr_reg->pr_res_holder = 1;
 	dest_pr_reg->pr_res_type = type;
-	pr_reg->pr_res_scope = scope;
+	dest_pr_reg->pr_res_scope = scope;
 	core_pr_dump_initiator_port(pr_reg, i_buf, PR_REG_ISID_ID_LEN);
 	/*
 	 * Increment PRGeneration for existing registrations..

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.34.1
