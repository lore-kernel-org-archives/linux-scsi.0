Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796269264;
	b=LUI4+9tUBogKumt5+jCeBOXIr3LRG59QV8dOCiVp/6nAZ6h/lUjFoOqSEJ/AKgmpyMiD
	 7eO9zxVLTv1GBOQtLysrcZMI5ovD5HdLc2SsziQE9cjwIOL262csvg2IcuGayX1tps+V+
	 gKPPghi1WjgMc7iQFUflJOT7+2wBjoj4eP3X9GHVVVPwRfNbcVx2XoHXEDAYL0c4vF/Up
	 L5wemRwLqx+c9P4jljBeiys/TaI8qcYqqSAKQFEm3H2b8DQs+Rq1wO9T16aUVpcXnwNbe
	 8ZvKOZDgfBPRq8gS/K858V8dAacK1EfJm5bsbdRg8shmhR4/E+obWkoPsFNYfQ/sVGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269264;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eLxvJEQiXfyVwqQXYD9vRm4pZqQLH0ngyrR4eahOkSw=;
	b=iv8drCTwm1UmAcPaKxUukGxzkU65sOksLH0iwXZAbFGaRLZ8tBC8D4wedapTZ3yjRCeX
	 3id+q6H9EvTNoZbuhy9KjaNN0P+XXkZoe7fzw+Aha2ohMZrME2MzPt+4rMWX7dCJ6F2mt
	 YzVlhnCu8HE9BPiLUfExxRlvulKMdgc8kXukHVuXCE28UxkyYLRHPqNptcTkPGKg2WUB0
	 YtHqAe5Gyy/zSOxKCeATeRSVF5lO57QqiPp2lShBrWqQHqPVlrPHkP3J9YbRiQSh0u7Gf
	 N3TUPM0kgRziE5jxSRsR0yqS5z80WilRwO/umBha9JYP97m/CahYk+spYA74k0h0Qrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUv1rSMl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C95606A330;
	Thu,  3 Dec 2026 03:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUv1rSMl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796269263;
	b=HoWhl5Cp7mssElm8SxRNVeLdAVO/hwXh+V5zqDNXWfskjGtMcT03df1rTAHjbK6bachT
	 K5n7Ij8cMlx7839ZEMQVBM+AoQVUITuZ+5Gu4oJ5DcTFBzYKlAyzvlqwlSdLf26U4Ye0C
	 udQDS90nfz4hXgFrPJaqBOaWQFlGD+VB1c36sjm1IMjcFin/SKHQTttC1tZHtQ5dMdpSs
	 c6SwMUO+uHesPLZ5bPZ9AbMVEgnxsBV+e4Kg2c+SCfyrYJhB6aiIp9ut2oIThid77X0M9
	 S6cLmpwC6Q58jBIN/dA/Ocx2M1OiuRe2FO9MnUGY5sakTz8i9+YSBmVgXwlS4ekLG4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796269263;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eLxvJEQiXfyVwqQXYD9vRm4pZqQLH0ngyrR4eahOkSw=;
	b=kn3MClMbN0xCmhk5RwIu3YuNoaZeHsy/PxgxKu3Jnaas8J6qG8t9/qzmMYk83rfbpBEs
	 tpw4PgtiYosgTmcgnypPnm4zSGX0iNoXdaxWflmOfX1Iz5/jbvy64mtHSq1WJyUYqpbbz
	 6Ma2eNPJwaTgwNYthLX9kiNc/Veg3fiuazSoPBWEI4fmpeq2IDKWbY2q3oxRJteSwxISG
	 cQN/YNoXL1FEat5hiuRnoXFJrMSQEGldhaaSRZ/He52/eec5lWodbVmLBA2J7K7kBLLvX
	 Yl2vLWii4+xxcTEJ+kro24rQh3Clmq+nui8lyUSqnMO7jRC7tlIhjYS2Q0JiqwDmHnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1D4F1F00896;
	Thu,  3 Dec 2026 03:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269263;
	bh=eLxvJEQiXfyVwqQXYD9vRm4pZqQLH0ngyrR4eahOkSw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HUv1rSMl88GQybTg/XlhItAPLpCuTRss+tZ4B6y0gblm6QjDdDHxbcjDgc8snBd69
	 zZSXlBDyJhBLhHquo0NtXG+FJpc6z0nxaKDmDCz6IxOSUfvMhPaQ5FpLvqjmzdZcPI
	 s7T3VHf1IGSTyjSYfBkNMpRCMZu3maC/LcdWEDJFzXEZLQnFsWp/m4ADO9ZEA/UFhY
	 HvJlt9sBmMzVRkVOKm+DJydoN8OAhhQFANtQLcDK5XEOOC1GBPbFtCOxuyF5/4pqA7
	 VNJQhX3mgTvsE/cyEXAnF4uUFPmuXS3//ILTXVHh//xcxAw8A/bZpdPWnDzvQhEfl/
	 Ck4AsuifZqR2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 40B2D4F7A0;
	Thu,  3 Dec 2026 03:41:02 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 21:41:02 -0600
Subject: [PATCH] scsi: lpfc: Zero the RAS firmware log buffer before
 copying it out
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
Message-Id: <20261202-kbug-l979-v1-1-a100dc314740@gmail.com>
X-B4-Tracking: v=1; b=H4sIAM3kEGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbnVSarptjaW6pa25immxgmpiYmpxopgRUX1CUmpZZATYrOhbCLy5
 NykpNLgEZoFRbCwC8wK34bQAAAA==
X-Change-ID: 20261202-kbug-l979-745c05aaeca6
To: Justin Tee <justin.tee@broadcom.com>, Paul Ely <paul.ely@broadcom.com>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Dick Kennedy <dick.kennedy@broadcom.com>, 
 James Smart <jsmart2021@gmail.com>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796269262; l=1500;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=0fYJ2ouElYmZj+Q8aAcuZE0VSpiFaHFHgSXIhOfzdBk=;
 b=Ry4RgtKTUhYezYdKU85N/Jzvz6wlWmtDwoJpl/iGPmyBh5X8Q73Ax20LIbZYZZ/tU+k2hepAQ
 iAy77vm4SWHAXHxPE5zEaNfLPo+4m+b9M0AWaEZ7ys5KlcTejLkWj7h
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

lpfc_bsg_get_ras_fwlog() allocates fwlog_buff with vmalloc() and fills
it from the firmware log entry selected by read_offset. If no entry is
found, the reply is copied from the uninitialized buffer, leaking
kernel memory to user space.

Allocate the buffer with vzalloc() instead.

Found by a static analysis tool.

Fixes: d2cc9bcd7fa3 ("scsi: lpfc: add support to retrieve firmware logs")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/scsi/lpfc/lpfc_bsg.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/scsi/lpfc/lpfc_bsg.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/lpfc/lpfc_bsg.c b/drivers/scsi/lpfc/lpfc_bsg.c
index 7354ae9ba8e5..511a968c47eb 100644
--- a/drivers/scsi/lpfc/lpfc_bsg.c
+++ b/drivers/scsi/lpfc/lpfc_bsg.c
@@ -5489,7 +5489,7 @@ lpfc_bsg_get_ras_fwlog(struct bsg_job *job)
 	rd_offset = ras_req->read_offset;
 
 	/* Allocate memory to read fw log*/
-	fwlog_buff = vmalloc(ras_req->read_size);
+	fwlog_buff = vzalloc(ras_req->read_size);
 	if (!fwlog_buff) {
 		rc = -ENOMEM;
 		goto ras_job_error;

---
base-commit: 4be084ac36f95f95e21a1e39207e87326967a73d
change-id: 20261202-kbug-l979-745c05aaeca6

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


