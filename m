Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797348110;
	b=dwkqRD3UElHgQ/EHDBI+CB5G9jvKr7rv5QOhcUkEAR/E/WmCLUEO64ZUJdPsKEaSXKFV
	 ON1tt6d5lCcoDBbdlz3fZV0fJ24bS9lXIu/47ChUdBq3JQ1AINCtVYGRrq2agF0DObitl
	 qitUmKsJYRaswWj/+ma5YTqjxaRiQyDnSOFN+OLcxxt/Y98PrKvINNu2BfKr5rofPuonV
	 82+mWbLxMOkAbc+Qgf9oXdU9oaNZDHAzT2a/o1MS98IAQD8OFUbr2d7ht4FpZbXsUVquv
	 v87N0ccpUVL0uRxRTw2Giyir5K89FHA3LB1uRJa/u28nrOc1vu9S57nDQkUHSINfAUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348110;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aewVzdJAs1UAXPpH8LwF3CRHxKBYBD3tCfrjv5aT6b0=;
	b=kfUEArBuSa6TLBmvS28/HruOagoBJubnhK7EsUtCC90qq+iouQAVLhM9Tw0Hvd8vfzpx
	 6kR4Uxtk4cR9FrYXZA7UiRV6NAL3iX2jeP80KT3cPKlshZ7DdGyrBoNr2xnr4KGvJEgmt
	 8a1iiJTwlUCye4iakkGK7r1/DQew2SZ5yN4NKFMf2N1M2JwkvcOipnetSXM4xZI8uDyRQ
	 JOHBqkOzV/WgCQoWlHidzJKocizzeWO8lv0SVV7lGg0YcxxFqCSaLyUOfrIwV0Ie5qqY8
	 vrsbteMCE+0UA3HNHiHAaFGKlM9R+VKJH01cFgC/f+Ig8NO6WcOU27FrudSNW6BfucA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ze3Y6Wxl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE57606A31D;
	Tue, 15 Dec 2026 15:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ze3Y6Wxl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797348110;
	b=2ZaV8nXEOA/RU+wjS+t9VEtyzGddxmTuj7osYi7X5xlCLZSrkEIlgxQXOFD+8fptrIfZ
	 QYUO05/Bz/v4QuS14//XJVGqsG+66Qyjlb6aPdwKdJyphMp9yHlztZF2gp2BoG7MFHLu8
	 ETw4cVEXrv23iGKWjIs8pi8o/dHhOeHzO5KC+nvrQVpVXUhFD4BbMLTP7pKmIuenveavY
	 iCLregQjCrr1URvo6HA9U9jJyIcvQuMf1D1BqlXKtFPPZGa2lo+Y9c9Et3QtEAgAlxspa
	 VMnWJEe2ZfJoqgGYtslxZIfwsHLb7AxbK02HxkVbCNfAY2Y3MVUKJrIDoM0w0Kfe95A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797348110;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aewVzdJAs1UAXPpH8LwF3CRHxKBYBD3tCfrjv5aT6b0=;
	b=PrM7bfeK1PRu8BQKfKzEyxsUBFHPGr5isht2awm9PrgmOza+jdp0N0mFuC4ZjFByV1Df
	 cTxaMBa0qCuB3e8+r4gWQEJh4MtRMLmWCKol1xjhy17y10r12PVT/oMeOSzfZuv88FyfT
	 a3lH8a0zolLG81PKT15SHVVk9NvTzx8XDMcV3oiNSvGWgMQsALlgXoBRkXSF0r3ljhE9E
	 o4WGEyhnc4g/HEc3K9QCpMWAh8DWjS3YomJWS7rm8rSrwj7SqrXW68LSOLkunmqjgpDH3
	 T33ibhiJCHSFkbYLkjU0Tv9XcMNb3I3zpsKNo3WHOWZFY1BnweXN6Qs4/+jTIo/LRnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C0B221F00936;
	Tue, 15 Dec 2026 15:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348110;
	bh=aewVzdJAs1UAXPpH8LwF3CRHxKBYBD3tCfrjv5aT6b0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Ze3Y6Wxl6JNRJWAx21t7sUWN+7uTeSPcDiDa+Da83EHSDoqQpa7wpAHZ9U6YuLsTn
	 4RmOX6eD5OO2tW68Xk0/SyRTLJGDZBK88XsbJseay91fZeYgnfNtY3WegsgBXCmrTg
	 srw6ZngT4kmkZmQZpo35ng9P9gHTTcLkB8IAcI9y1tZ70UJu6O01Z99pjTaE4Z0txL
	 fCrkD2Qhu1L/mVqTvtt+YM0skrNX5L1SqryQmQty6VX1Fxn+1pIn2C7LNIQs1NEQ3S
	 BSiU+oEeW78O/lSVDcBMQ/lCXIeK4wV8G5dc3+dRd0R5bzqxT3jrRebezU+YIT5rdJ
	 cUJL7YEgV/KnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24620541F9;
	Tue, 15 Dec 2026 15:21:49 +0000 (UTC)
From: Paul Evans via B4 Relay <devnull+pevans.redhat.com@kernel.org>
Date: Tue, 15 Dec 2026 15:21:37 +0000
Subject: [PATCH] scsi: scsi_debug: Check the device type for
 single-definition opcodes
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
Message-Id: <20261215-scsi-debug-devsel-v1-1-fa6c49022506@redhat.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAIBAAvxJ7TmjNgvpKdDBbbSEsXIpA+nvSZ
 WAOMxmEEpPAWGVIdLPwEYtgXYHbbAykeC0OutE9auyUOGG10nKFwltoV9Q6gx5ba9wApTsTeX7
 +5zS/7wc8CIECYwAAAA==
X-Change-ID: 20261215-scsi-debug-devsel-e3c41f13a4c9
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 =?utf-8?q?Kai_M=C3=A4kisara?= <Kai.Makisara@kolumbus.fi>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Paul Evans <pevans@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797348108; l=3769;
 i=pevans@redhat.com; s=20261215; h=from:subject:message-id;
 bh=wikaaLo2zimgEuPudvDEklGBx1sEPBtaXZlCgV9cIqw=;
 b=AsaVdj3LAjWV2ui8Hxh+K9/2/yv21bhyHV50kfQaQcnjQJtmKjdvAVI979whXYZgxwRi9+elt
 SXzgNtkFqeIDxD9RgI+HDgrsjZ8NCHN09uUHoADlSo2XeIo949/MCag
X-Developer-Key: i=pevans@redhat.com; a=ed25519;
 pk=FiEGOtG+ZP84uBk/jMiZw5VIXkFNf2kYXBz4Uh5pYTo=
X-Endpoint-Received: by B4 Relay for pevans@redhat.com/20261215 with
 auth_id=1889
X-Original-From: Paul Evans <pevans@redhat.com>
Reply-To: pevans@redhat.com
Content-Transfer-Encoding: 7bit

From: Paul Evans <pevans@redhat.com>

Commit eaa326f5a8e8 ("scsi: scsi_debug: Enable different command
definitions for different device types") added a device type mask to
each command definition, but scsi_debug_queuecommand() only checks it
while searching the attached definitions of an opcode. An opcode with a
single definition is assumed to match whatever the device type is.

The tape-only commands ERASE(6), WRITE FILEMARKS(6) and SPACE(6) have a
single DS_SSC definition, so their handlers also run on a disk
(ptype=0). There devip->tape_blocks[] is NULL, and resp_erase(),
resp_write_filemarks() and resp_space() dereference it:

  # modprobe scsi_debug dev_size_mb=8
  # sg_raw /dev/sgN 19 00 00 00 00 00

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  #PF: supervisor write access in kernel mode
  #PF: error_code(0x0002) - not-present page
  Oops: Oops: 0002 [#1] SMP NOPTI
  CPU: 4 UID: 0 PID: 2817 Comm: sg_raw Not tainted 7.4.0-0.rc7.53.fc46.x86_64 #1 PREEMPT(lazy)
  RIP: 0010:resp_erase+0x33/0xa0 [scsi_debug]
  Call Trace:
   <TASK>
   schedule_resp.isra.0+0x1d5/0x530 [scsi_debug]
   scsi_debug_queuecommand+0x3da/0xc96 [scsi_debug]
   scsi_dispatch_cmd+0x8a/0x220
   scsi_queue_rq+0x4d5/0x750
   blk_mq_dispatch_rq_list+0x241/0x530
   __blk_mq_sched_dispatch_requests+0xa4/0x180
   blk_mq_sched_dispatch_requests+0x2d/0x70
   blk_mq_run_hw_queue+0x2ab/0x330
   sg_common_write.isra.0+0xe1/0x200
   sg_new_write.isra.0+0x1f0/0x310
   sg_ioctl_common+0x194/0xd00
   sg_ioctl+0x4b/0xc0
   __x64_sys_ioctl+0xb9/0x100
   do_syscall_64+0xc2/0x4a0
   entry_SYSCALL_64_after_hwframe+0x76/0x7e
   </TASK>

WRITE FILEMARKS(6) and SPACE(6) with a count of 1 crash the same way.

Check the mask for single-definition opcodes too, and report INVALID
COMMAND OPERATION CODE, as is already done when no attached definition
matches. Command dispatch then agrees with REPORT SUPPORTED OPERATION
CODES, which already leaves these definitions out. The other
single-definition opcodes limited to some device types are now rejected
on the other types as well: LOG SENSE, READ CAPACITY(10), UNMAP, WRITE
BUFFER and COMPARE AND WRITE on tapes, and REWIND, READ BLOCK LIMITS,
LOCATE(10) and FORMAT MEDIUM on other devices.

Tested on 7.4.0-rc7 with the patched module built out of tree: on a
disk, all three commands now fail with ILLEGAL REQUEST, INVALID COMMAND
OPERATION CODE, and on a ptype=1 tape, mt erase, weof, fsf, eod and
rewind still succeed.

The crash was found while running the mtx and scsitape tools against a
scsi_debug disk. The cause was located and this fix written with the
help of an AI coding assistant (Claude).

Fixes: eaa326f5a8e8 ("scsi: scsi_debug: Enable different command definitions for different device types")
Signed-off-by: Paul Evans <pevans@redhat.com>
---
 drivers/scsi/scsi_debug.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index 8fe37cc0be4e..0039988a4a0e 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -9816,7 +9816,11 @@ static enum scsi_qc_status scsi_debug_queuecommand(struct Scsi_Host *shost,
 				mk_sense_invalid_opcode(scp);
 			goto check_cond;
 		}
-	}	/* else (when na==0) we assume the oip is a match */
+	} else if (unlikely((devsel & oip->devsel) == 0)) {
+		/* the only definition of this opcode is for other device types */
+		mk_sense_invalid_opcode(scp);
+		goto check_cond;
+	}
 	flags = oip->flags;
 	if (unlikely(F_INV_OP & flags)) {
 		mk_sense_invalid_opcode(scp);

---
base-commit: e9eeb9739955a406775a13bea042ef1c34a7815c
change-id: 20261215-scsi-debug-devsel-e3c41f13a4c9

Best regards,
-- 
Paul Evans <pevans@redhat.com>


