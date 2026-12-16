Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393528;
	b=3X+IZrutZaTnQHqefchSjSnYGMAqcrZKPMSI1V28slC0RzVrVuWEHl6BrusBGPOa8nb2
	 L1oEn1fw5/Kq5kyfFikFrSyL5OHlWbTMINKEtr3AC3P8DYImaFCCKN1SjXoR5SbHc/3aQ
	 pJq+AbYsxtbZLlCwknJLTph2TSI1Z5BwoR6x8Q9EqCyOkGYlg+rCmJbJobi/Tm/z6bu9z
	 FSOufsLvQl3+YgQTPIRZV5E1+LxNa1tDAJpWgFZZY228W9XKe5GRKEUl9zFcKBptzz0Ga
	 kRbEBJVCOMUmmzxctwTI0klivcyoUNxFte55vX0SKZoCQzGaB64DDXmEJv2DXaks+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393528;
	h=DMARC-Filter:DKIM-Signature:To:From:Mime-Version:Message-Id:
	 X-Original-From:X-Lms-Return-Path:Cc:X-Mailer:Content-Type:Subject:
	 Date:Content-Transfer-Encoding;
	bh=igSXBuGHzQM3HZp0cUsDC9/YSDKgm3VR8MBs23wUJE4=;
	b=1Ej9BZCxF+v594Ny9wKsK8uBmyZlky6NXloZB8BJ98dVo1qQ5G9f6x46WGSgtISVTkwi
	 3Jy1m+hlmkDRhlz8b2amt99l37N9nZ/eDmhLCP+LcF5wfS06YSKOupGZY6S8l/f5C0G0F
	 LrcL8XPG6HN1FqWzvk75GS6QaTg50qa60cH3Zdwtroha0rQzz2I4iiHfDOKmobFFvpvuD
	 YiAwiydW61TsThGcqhPJlQ2sOSb5hW40mHkq566WIVDchhKDMI1WdfrWf4LfQqSYPaz6l
	 DjckExqwwK7EppGuY9XvVQ3Lb3LbbnPEJ5O7s3yUksHHs0m3LK9mDcExOqsC/KhkppQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="Oo/vqPeB";
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2900D606A322
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 03:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2900D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Oo/vqPeB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797393521; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=igSXBuGHzQM3HZp0cUsDC9/YSDKgm3VR8MBs23wUJE4=;
 b=Oo/vqPeBAqipsvgCW/S4PNqMnEOqDOcMOyZG7hFx2/F8m6L0r1JyjfIj2mG8yNrLPlgIdh
 qXtXqCIY2Nv44+cDtwzgGPGEOnNguwQr50VGBCJx+PSEIuMj5rbpnQEoTgjIN4LVm4/7Ut
 erTxRXmF91LFmCNIshXh3/aHc4KKIn6pwFo16O9wtfgFr33W/trDFv6bEYcwX4iOQXt0hv
 BvyWJt+qvVXTYWPbeBgBD/wk9A7Tu/qB94Zp7xUCxzEWjMurCSMHmJQ5CwthMJuvMATPUe
 stoIBUB4SiAyPvmVHTxJkW0luWrP7Hi7PTEOP3fhktxnzPwF2ya4eQg0odkojg==
To: <mkp@kernel.org>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-Id: <20261216035824.85032-1-zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
X-Lms-Return-Path: <lba+26b220c70+74fb6d+vger.kernel.org+zhaogongyi@bytedance.com>
Cc: <James.Bottomley@HansenPartnership.com>, <Kai.Makisara@kolumbus.fi>, 
	<linux-scsi@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>, "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH v2] scsi: scsi_debug: Reject FORMAT MEDIUM on non-tape devices
Date: Wed, 16 Dec 2026 11:58:24 +0800
Content-Transfer-Encoding: 7bit

FORMAT MEDIUM is defined only for tape devices. Its opcode table entry
has no attached definitions, so scsi_debug_queuecommand() dispatches
it without checking the device type. On a disk, resp_format_medium()
can then call partition_tape() with a NULL tape_blocks[0] pointer.

Restore the device type check in resp_format_medium(). Use the device
type of the command's target and return INVALID COMMAND OPERATION
CODE for non-tape devices.

Fixes: 5b0cb8c984bf ("scsi: scsi_debug: Move some tape-specific commands to separate definitions")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
Changes in v2:
- Limit the device type check to FORMAT MEDIUM so tape LOG SENSE
  continues to reach its handler (Martin).
- Point the Fixes tag to the commit that removed the FORMAT MEDIUM
  device type check.

Tested in arm64 QEMU on 7.4-rc6 (07aa4b02beee) with the same config
and QEMU command line for both builds. Disk FORMAT MEDIUM caused a
KASAN NULL pointer dereference on the baseline. With v2 it returned
CHECK CONDITION (sense 05/20/00), and a subsequent INQUIRY succeeded.
On tape, FORMAT MEDIUM returned GOOD and LOG SENSE page 0 reported
pages 00, 0d, and 2f with both builds.

v1: https://lore.kernel.org/r/20261210112830.87485-1-zhaogongyi@bytedance.com

 drivers/scsi/scsi_debug.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index c5c4312e23aac..fa2dbbd48dfbe 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -3719,6 +3719,10 @@ static int resp_format_medium(struct scsi_cmnd *scp,
 	int res = 0;
 	unsigned char *cmd = scp->cmnd;
 
+	if (scp->device->type != TYPE_TAPE) {
+		mk_sense_invalid_opcode(scp);
+		return check_condition_result;
+	}
 	if (cmd[2] > 2) {
 		mk_sense_invalid_fld(scp, SDEB_IN_DATA, 2, -1);
 		return check_condition_result;

base-commit: aa4c3f7f1c683cbe2da332774e439376d651faa0
-- 
2.39.5 (Apple Git-154)
