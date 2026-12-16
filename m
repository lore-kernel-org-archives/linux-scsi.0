Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436221;
	b=a6vgcLTMc1F+qPYe2Ei2rSeDHJZ0Matb9PYC7lfxLoIvFaJRq+1xRXi8xIbS0gOcsiJI
	 oHvP8giP3+V1ZDF0UF75qazPsPcZJiKg2gw9OZ2U7XcncOyuTvWB05bcPe5ZsIx5ntITI
	 vuastS+ktMSiPwFrtYhmw3i2LYsNrPty4qjJyXW2cYtXFZklmW+FHFueyNNUSB5drPv5b
	 JJyevUrOJnR4Of/R2jA2NWpdPSzaYfKeSVsjG2tTUZ5VqDlVoK7HwUnuTTv6KS0UAmlO8
	 XjpdGyAmh4KCuy0b89lHjH5TJyqtfI2dVVRkVfFuhCF+FFBVhW0UoQlD44Ps2rul6zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=q5b6wJA/JbK7wSj7yE+9dy/KQ5QadjfKzBILt3FTGTo=;
	b=wDPlLi1jC6+fPooBZBghY+AA+DuR+VjJnNofPTXOlVe+FkmByYPf1aJUIixPFicnlpvD
	 OWgtvXbKZWeHtUELas5HoEcZvTzmG1Np6PYaEmPg7H6OgwBLOD7z60gzBDMDlpo9vRRdp
	 G+T3Vio4Q4b0GXAEgLAvv3E443voxcRqN9avpMUT0wWWr/3aK3w0xyYGHLRQL4CMV4yJl
	 LqZHH34O76VNTNSFdwi1PJ7GwQ9yrzCki+huBQRT1fpMHmv2UpyzxwwsIyg/KX01Sj44K
	 SHZP6U9XQq4ZwLNIrYy3aHY6w2S/zd80vwtrZBMQGVBZoWAZbhYq+j2l2RDEoadJmTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oyptk5df;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F721606A33E
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 15:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F721606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oyptk5df
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1179831a12.2
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 07:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436221; x=1798041021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q5b6wJA/JbK7wSj7yE+9dy/KQ5QadjfKzBILt3FTGTo=;
        b=Oyptk5dfoIzHfdLqshFc67pdoj1HHyMEUNOotgMBTAReDXTdWTZhpVK490fQm3Bq1b
         iauF+8bR5b+p2lM1eh5gCG6wszCkuTL3G8Hoc9DP3+6Rjb6iEXSIEbbMWY8fxLB8Ltqx
         WFokRceuloo0HjRYiIDAaZ8RTZZx695Ra1Spjyl5GJJqL2qo+bzQTO80vhc/wG92wD4x
         +q2PuHZV/lNNvdCv/VwzjwTOGAGN+xQMVW2sO4Sq0lwsGV6WauRgO0p4os3HwDzUX//5
         dkej4yO6FGN0+vB2gu3MN5aPBAJ2r3z4CoYNDFJFSrsQykiykBzd/8HRY7VpR9AGppR3
         9Awg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436221; x=1798041021;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5b6wJA/JbK7wSj7yE+9dy/KQ5QadjfKzBILt3FTGTo=;
        b=Uq7n1uyr+PRbLsTzAwpVWR9LWBAy+RxEdVNmDv4BAYdZ4GizNPmMU1YvOsmActBuTp
         UZDPGls1fxEHBDGqjfpC/PzJZ/UIJCO5Z2qtsmLmpoSRBJpXpJgV+Lmepw3L38+pxIM5
         R4qBDO9YyXmitFS/k5sp/6BfFcGEyVL/0OeYSLRt67pdJidZZu/fbEN+34f9tE60+mHq
         1D3BTArnFGww79ZggVzcVWb6p6vqfdjM4EkZ8KWs7w/K6aRPhx6yEnDZSg30MIMHoLUq
         JHTIZx66USTmAx2cyrfbBSgH7pG5YLZVTS1M1gWe8PQCDjkQFjTo9FO67upDhV9CWTVO
         ehyw==
X-Gm-Message-State: AB4q+uGHzkcCOw1F3h8uxkXf3EOvIQw8s8HtEGDMshK71flCQxK/7fcb
	+p8/76r9h0Ic8h+IMO8cREP7OIagQpO9TMzz2vfXRthqtNAcJs9/1OUI
X-Gm-Gg: AZFdTZfVSApDZ7BfjzHzxl83Qv6QMvahXTA0zwwNGkVTCyURdLfbh1+3CNK/molnm/3
	EBQa1mHDxJCy/ANVeRH9sH9WeMDZjOKJu09StSmp03VmATPQMneeyvCLH+/O1Vlubg/s1DHTIke
	fI5e4dCoQF7RdFiNLcEiuL6yAsNhDpycC9C2Y60eH9hai1iVpXLFMICjFaf11aeWBX2BRcdyOZI
	WCev2OYgz5Js3VH2bTh96XkNlSZCQXGPf908V7EegcBhI7JgEpdJfoAL5fu4fJXFM9/PVhFc7tR
	FumspBKf481n4vLBrmrNmqxEFHgVWQrzTZD4L9WvkcSdrx9yvAkj+J+a7TkLrW41xwhEY9lzppc
	h34+Oth1lj0Zlhb3RobFPL3yV6z7Ju/KF/ULsVzsaBKkfVl7xtVl+8rGfMwuHj0+wOJDbd0ogKV
	eQsq56o3ulpiGcUyoMw1bMo7/QKXC7o2mxY2LNZf/M4vcU09HKSCvl7lXu7TfoHONSbsq8XVzVu
	P4uA5crb9rbrDbDjkqcQ9UKP5A7F/EDkNxAd+gCeQHeboDuXcz/MoXA3W8yF5gbV4UB6S6JniCu
	e4o5IT+vJvOmNPNoZJu9qyz07Qcmr/Gu0Tb42s/7CN+z0Wevwpiyg/w47x04SrwKnkuz/z+SvKc
	Itnlrb4BFigD5zu4aIxCc9Xs/Bg6MziSU+BuieFusR8aeYK6OxhOVI855BB+XKH3xtXarMklMaw
	5ux+ZEI+V1Cm6ctj5u1nRoDbHc7h3+ll/za7hEHx9NIpoVn9J+LRY7ZYvHnoHn82xRfCwHx2Ouc
	ttnRmc/DGIAQnm74LrtDkdHQmVmfge1d3GSa347X+nao/HcC0G70zq5eyUgBSnjUriHZvLsFBRw
	7w==
X-Received: by 2002:a05:6300:210d:b0:3e1:e757:205e with SMTP id adf61e73a8af0-42860498994mr3293969637.42.1797436220868;
        Wed, 16 Dec 2026 07:50:20 -0800 (PST)
Received: from end (ec2-13-237-147-153.ap-southeast-2.compute.amazonaws.com. [13.237.147.153])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae66ee7sm3318918a12.5.2026.12.16.07.50.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:50:20 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH 1/3] scsi: target: core: Don't abort XCOPY pass-through commands on LUN reset
Date: Thu, 17 Dec 2026 02:50:07 +1100
Message-ID: <20261216155009.93582-1-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Since commit b92fcfcb687d ("scsi: target: use the stack for XCOPY
passthrough cmds") the READ(16) and WRITE(16) commands that EXTENDED
COPY issues internally live on the stack of target_xcopy_read_source()
and target_xcopy_write_destination(). They still go through
transport_generic_new_cmd(), so they sit on the device state list while
they run.

A LOGICAL UNIT RESET for that device, sent by any initiator with access
to it, finds such a command in core_tmr_drain_state_list(), marks it
aborted and takes a reference on it. The pass-through command then
completes with TASK ABORTED status, xcopy_pt_check_stop_free() wakes the
XCOPY worker, and the worker drops its own reference with
transport_generic_free_cmd(se_cmd, 0) and returns. The TMR worker still
holds a reference. It first waits for the EXTENDED COPY command itself
when that command is earlier on its list, and then calls list_del_init()
and target_put_cmd_and_wait() on a stack frame that is gone and has
often been reused by then:

  Unable to handle kernel paging request at virtual address 000000042543d951
  Internal error: Oops: 0000000096000044 [#1]  SMP
  Workqueue: events target_tmr_work
  pc : core_tmr_lun_reset+0x7b0/0xcd0
  Call trace:
   core_tmr_lun_reset+0x7b0/0xcd0 (P)
   target_tmr_work+0x260/0x37c
   process_one_work+0x5f0/0xcb8

core_tmr_lun_reset+0x7b0 is the list_del_init() in the inlined
core_tmr_drain_state_list(). The fault is a write through a pointer
read from the dead frame. PREEMPT AND ABORT drains the same list.

Making the XCOPY worker wait for the last reference instead deadlocks:
the TMR worker waits for the EXTENDED COPY command, which waits for the
XCOPY worker, which would wait for the TMR worker.

core_tmr_abort_task() never matches these commands, because they do not
belong to the session of the TMR. Skip them in
core_tmr_drain_state_list() as well. When the EXTENDED COPY command was
received through the reset logical unit, it is still aborted and the
reset still waits for it, and so for the copy to finish. A reset of
the other logical unit of the copy no longer aborts the pass-through
commands queued there, so the copy now runs to completion instead of
hitting the crash above. The pass-through commands also no longer
reach target_handle_abort(), which
would call the .aborted_task() callback that xcopy_pt_tfo does not
provide when TAS is disabled.

The problem was found with Claude, an AI coding assistant, while
testing EXTENDED COPY together with task management functions on a KASAN
kernel. It also helped write the fix and this changelog.

Fixes: b92fcfcb687d ("scsi: target: use the stack for XCOPY passthrough cmds")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
Tested on v7.4-rc7 (arm64, KASAN and DEBUG_LIST) with fileio and iblock
backstores. Without the patch, a LOGICAL UNIT RESET racing an EXTENDED
COPY from another session crashes within the first few dozen attempts.
With it, 2000 rounds ran clean and normal EXTENDED COPY still works.
I can send the reproducer off-list.

 drivers/target/target_core_tmr.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/target/target_core_tmr.c b/drivers/target/target_core_tmr.c
index db7388e20..b69824231 100644
--- a/drivers/target/target_core_tmr.c
+++ b/drivers/target/target_core_tmr.c
@@ -321,6 +321,15 @@ static void core_tmr_drain_state_list(
 			if (WARN_ON_ONCE(!sess))
 				continue;
 
+			/*
+			 * The READ and WRITE commands issued by EXTENDED COPY
+			 * live on the stack of the XCOPY worker, which returns
+			 * as soon as they complete. Do not take a reference
+			 * on them here.
+			 */
+			if (sess->se_tpg == &xcopy_pt_tpg)
+				continue;
+
 			spin_lock(&sess->sess_cmd_lock);
 			rc = __target_check_io_state(cmd, tmr_sess, tas);
 			spin_unlock(&sess->sess_cmd_lock);
-- 
2.47.3

