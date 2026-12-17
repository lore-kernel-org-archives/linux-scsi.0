Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478671;
	b=M4d5h3Do7JhQ8Cm+24harjJqaZbkKzCccirDZLbRKY6JBPJJqXPgwzryvTDk4JKK0ThO
	 VFfxklR+5Et85GS9DLcehbV4HPU6oO44uMPJoLlJD7aQQB2EoykdIbTPb6LTyuOUNPQJe
	 CXUQdG/el4KoWqCVXvTchRty0MnKInH50DC0qlgOy3WYweY5kDSKA1fPgeubb7tufa11x
	 e2SJR1AWuQEX6dxUXb/KAovYDZsT3MzLV0ndhi0XmjY6fxD7iUcWh7QGnFY/XRdDrk2Nx
	 lv45fsXlOraFAC0sVu+TvE2O2wxvPIirH4YkeaXch6owISlvADPcG3OiSxgP7BlXqhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478671;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=juqth2gKwYachC7KqSZS1/5N7cuTRfw6ym3Pk+q2zKk=;
	b=JknJkBPu0wKCxaPaVGwYN6+SbLU5xt5KdCb1ybWAhHZo1KYKKpI87ib68Vnb2O07c+mB
	 RtyvkEtdY9a9uwBGb79rBJciV0O4rhYz+53IqEHVq22bJEIGFmoAXoSvtNvc2+ju09JjN
	 bh6x6K54pqpbz3D8Lv7oFBCA7g8b4jqAbk8ZvVO3kmgi3iKIHh+lQIxq9p3X/ZovF/O+F
	 34fotZzH+97NWt9B6iXuJSgeMhlx8BaCsyAoFQO1j3mnYk9IcOn9Pz78UCV0dz8CFxotA
	 tYxTJ9g4PY4l1orhw8Xy3GkYACEeUvFaI7PP0F4ZUJEW+wbgpxtAi16EOjk8p4vUg9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QAvpyE/F";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82035606A332;
	Thu, 17 Dec 2026 03:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAvpyE/F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797478671;
	b=stdXJIWCnBxz2qoUbs/vfyScfKfM5LRlrjSiIY2fm9H81zvxv9vkovk4awMfhr6Y84R5
	 NqS28mhbfnmNdwEmDVl34jU21wzFDiMB07fnFrfr4XZOuzBXz8q1U8drYccv1hAz2i4ED
	 D2kUB9fm782JL2Ntq5vtYaOddaHodlt2d59kdoJyjITl34+ctVH7fTxN8lV0bWLCAgj1/
	 xFpS1IGYQ5lNGNqJxwEnG2LkJbbG12y+Y/E19dvmgM+DfjcR53aqOxOfLSSGiGamiARLP
	 +eSoin95X3N268Ehg1oDegnPrOE86ndHxjd3llTxFG79hY21iG1tuxEDwtCVkhH6IUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797478671;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=juqth2gKwYachC7KqSZS1/5N7cuTRfw6ym3Pk+q2zKk=;
	b=QaPmSlzyoEj4NgNGkeGDsD2FAuAsNI4bNSC9s0A/Qd0evrJ6vZy8XtXVPblc09IabaUb
	 eMazwHw4/83pzl9INf5w/a8HlZpBKflvwiDoQVXhW/hYqVAq9N23DmINkt4tZcnjqzuKM
	 +ugcvK76o3fDLq351xNNvO9MnbuJIrLGqW+EfGEMF5+RuKBlodBo4qoVCDDJelmQ29dcf
	 EvOUb52laeI0aMVXi/697JmIwBe6HuKQkoNPAal0GwxdzXxm6j7udLaKDwgP/VHY4fI6X
	 m0jJD3260Jt6L6pyDBjs1fh0cPHp7t0xXP4mvgEUinUNpmDLwWjk1ZjRl3C3CLxaw4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D19B21F01564;
	Thu, 17 Dec 2026 03:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478671;
	bh=juqth2gKwYachC7KqSZS1/5N7cuTRfw6ym3Pk+q2zKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=QAvpyE/FZ602EKunDH72CP/xpyI6vdKPKPO06D4r9tdS+Upfs11kKiDa2LvDMMiBB
	 sSnYo6eaIKWCdeFE7sS4+GX3u914WIzcZmrAPIFIlRRyQk/ouVsMutPE18DOLzsngw
	 t5GSbCwCgzT4DIaUvdQupZJ5BwUksY7A2x4p77GYa/ku2i4LoOOk7WBByF/z6THP58
	 YHIhdY9FU3fh17GgW+PZCVROl63zpR3+9S40339UjLuq5k8a6vVF5n0X+EvOhtSxAQ
	 dqv5Gh/E1l0/DNOR8QZ3SOJnMNG5oKfL9KuBrG4H9tUAzxIbZRz0sSwaVMIPvCbYb8
	 9UHnpPpwWuCzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E51F54A25;
	Thu, 17 Dec 2026 03:37:50 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>, 
 Douglas Gilbert <dgilbert@interlog.com>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 2/2] scsi: scsi_debug: Set .owner = THIS_MODULE on
 debugfs file_operations
Date: Thu, 17 Dec 2026 11:37:49 +0800
Message-ID: <20261217033747.496-3-luob87709@gmail.com>
In-Reply-To: <20261217033747.496-1-luob87709@gmail.com>
References: <20261217033747.496-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797478667; l=1747;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=iQcw8M1Yvg4oo85oy0+wWAcuMl660JPUp161rNaOY68=;
 b=zeMgjs/EUW1FoNthB63s/DoitkWLFny37jDJJiRwXbwvv2pLosdUHeufbiwevFhiBlX9sqBzB
 Uk93jxdry1OAjqk+GaULaTcJjL8LgxE7C97CeEJ7qwK6kyRXI4d2UWP
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

sdebug_error_fops, sdebug_corrupt_fops, and
sdebug_target_reset_fail_fops do not set .owner = THIS_MODULE.  Without
an owner, debugfs cannot pin the scsi_debug module while one of these
debugfs files is open, allowing the module to be unloaded while a file
operation is still in progress or still holds open file references.

Set .owner = THIS_MODULE on all three debugfs file_operations structures.

Fixes: a9996d722b11 ("scsi: scsi_debug: Add interface to manage error injection for a single device")
Fixes: f084fe52c640 ("scsi: scsi_debug: Add debugfs interface to fail target reset")
Fixes: a09d77bcbe22 ("scsi: scsi_debug: Add support to corrupt data and/or reftag")
Cc: stable@vger.kernel.org
Suggested-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/scsi/scsi_debug.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index 1a65cee..a5d4e9f 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -1160,6 +1160,7 @@ out_error:
 }
 
 static const struct file_operations sdebug_error_fops = {
+	.owner	= THIS_MODULE,
 	.open	= sdebug_error_open,
 	.read	= seq_read,
 	.write	= sdebug_error_write,
@@ -1252,6 +1253,7 @@ out_free_buf:
 }
 
 static const struct file_operations sdebug_corrupt_fops = {
+	.owner		= THIS_MODULE,
 	.write		= sdebug_corrupt_write,
 };
 
@@ -1285,6 +1287,7 @@ static ssize_t sdebug_target_reset_fail_write(struct file *file,
 }
 
 static const struct file_operations sdebug_target_reset_fail_fops = {
+	.owner	= THIS_MODULE,
 	.open	= sdebug_target_reset_fail_open,
 	.read	= seq_read,
 	.write	= sdebug_target_reset_fail_write,
-- 
2.43.0



