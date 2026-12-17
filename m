Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471557;
	b=j60tuzTLHb2IXPaaky4YOshd0377lr+XtieHG6CHcRucQvVLYk6Di4yGAKlTSvKA3nrN
	 kXOT4bVxGr4S+AuQDmA86ajKwGdJ91s98Z0grdbAicOPuPNYW9nUqCMK9Ayh4kruhObi4
	 u1RQtYYSvr4nqkmzC+A5Nc2dJnlzHkA79Xpr/jGqrM/SD7P2rQfDluwyb9q8ioovk1Q2y
	 Soq/dSnYMaTgaVurKW0lsUBpXA9HMcW9SyNzC1s6Np2IQneV1w0FGz7m/9CGz5RBhDLl8
	 bOIzcuRXHJFhOkXfrqtyld9D5CVcByibwSwl0FrH/rcuAZyh/bdl76nqYLbxIs7hNMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dJ85TxyL0+7FgCA1khEq8YL8AG/HegQLq6mfuZKAApI=;
	b=mDmyIzhcOwYvbC9c2h1mrRe0sEhcOoSAoSAvfQSWc+314cXSvKt17Ntm3rQqLsEsozFY
	 G3xVs92/rqMNL01gbb5ptV+TLt2KAhnSfZhwYQXYfN5PfvcrlCW3v4fnwwhFupI8bfA5E
	 tredAV6zOC4wPOVmbprL/iF+1odYwcSpbn/SLRVRYPHH4/a/md/qzbHwtkxZRuml3BEih
	 UfCmuKOsg0LL/yAcMGjRI1lm3cneiI3IPKlHgq2DbRkQY7tf18NuapKvlaKUo8RdCRdWy
	 fBtnPpypYjV28K4VFfig6qZlHdHkpgTlHvaWBQqUiU1Zp3szLxlpgqo1+PsZ2wt5Xsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrG6Xwyo;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB3A606A320
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 01:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB3A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrG6Xwyo
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso551838c88.0
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471556; x=1798076356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dJ85TxyL0+7FgCA1khEq8YL8AG/HegQLq6mfuZKAApI=;
        b=FrG6XwyoqD5X3g4hFk/M5+AmxucBx7zpJsuc9Bf9LllYWcR3N6ch/Gv2Ynd65E+fVU
         9Owf139wgf+1uWs/jdi2pfNySebBBCu7kuKKunJwWJ8xUjNiLksR6L+Av44wef36RoD4
         vLwyH5d1IFwOvRvNpHXaOSmpfRdADpAFwe1ZJrFNr0vWTb9iJk7PCdJ74v1yUDgQHC0W
         gYUOX2/DS8wECWlwvV8TZ5nJ1zUnyC9SA3BpmKoXY3NWaKXQ10a2/34Lm8a5NC8jFmdo
         EA0s7B7ZCDqW6NOgP26sqJ0CvzvGTt/rygKBEiSTnBPb/ck8Jp9Zl/N/j3r5xPbcZFbM
         8sHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471556; x=1798076356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dJ85TxyL0+7FgCA1khEq8YL8AG/HegQLq6mfuZKAApI=;
        b=IlGXmrj0ZPb67N4prdCj1npGoH7L8LOMJjOZGk1JEvOlQ01ufhbL6SmBhCMQjMn0Xe
         sKlOFy764Hzg0q6qq9T0411Rey8iStr/zhMH3ezR3PKRlRtLVUNraYzoGJ8xIRum6nzl
         uHPmpFpfAwy9N9kqQYqiL20dec8bZgFaQtMf/+cBFRek8yhbvBJMYcsLFJLQBeRnclKw
         4tCsD8nDa7O9lIK1NEctiA5qRes7/nLBf+MQhMaGi2K2dKETxzzKuqEWK0BWnH9CIGAn
         x7u5GN9te5qGAQSBbVuHoa5lWnAoW489BG24QEstHbbTeJbUM8uXVXJKrA/IjypZZvew
         j/JQ==
X-Gm-Message-State: AB4q+uEA4TbAUVkqIeHS1Yl56aKnOYFJdooLFagJSVfYtnGX5DeZ7YQM
	cKGY6D6JoiCV4C2wzncmk6ECpkk3jhBMzZDYaTbvfQaa80TDJkSmRhUV
X-Gm-Gg: AZFdTZdCInqmy0tflnfD1ajmTwqu8lhYRgxmb+/vmKB/SFAhc3ssq3fY+EJdQOAwWmY
	0O8Lj0Zmibrm6rB04kQsGheO2MIwo6cSQcjtGRkwxIVoY1e1np4E9qEM3nP1tMF94mHPRunHup7
	x3qKo+PrVAr8Uh8MYy1rriclrcpMiR+MqHHZozWBAorfFNDbtT7JAqjYeg+j54Sphdi/4FNnSUw
	KHRcIlaJQw22Vb3gWRJ5ZgfaD6Nlk5fkJ+RJTpdGEcH8W6b2TcMrTUFuWvyq7PvBmfq1dY+9iEn
	wNYgDLwDxeBbcTbTxfE5sY7mOedxH8onF7hkvKXPu6+/9lQny3gje37Xo+bw3zRsAb4eKi24e8y
	t2hPxhzlHmAWgbmrdYFMe5jJG5WqjTzP7NyOZ2TBsS9JjHfrWWZXBujnymqR1H6cGZhvjD4yMir
	tkx8HH215mGwmQPkMzqN2Nze5dtfmbCJkXmBSn3hZHRJWtaR7yhKv8p+y1vsqi3J/UcDMXTd/dh
	WBMmVEnAYhD3+XDY6z7imBXo0v1cXXatijmSzospfwhosc6+xArh9kFolT42dC0bmt1BV4uALAD
	Fi+D5IKpk/sROrQN8h6z2KUvnci8nyN5XWcKS7cQTLAXcXjbYASGxzkaZruAfN1oWFAgzFVs5nK
	DjjeSrghOJ26dFKb8QKLnaRZ3czu3KPHZ6qKKgsIU598EETwo8tWCUjTEQL3fOf22/HbctpsHkR
	k7OEcILeCdRPh/YoFBfD5Pe6F96zPDTXa93oZgaiW8/86xxQmnqtv6UBi/4VFZcknV2Lp9fomEx
	LCC0ySGEh0X8PDLOkIsU5LwZutQoYC+L67FR+XzDktxrtZIQRqtai6MyGJIyyEbvfaAFm4pQE+t
	kg==
X-Received: by 2002:a05:7022:b191:10b0:1b6:2f33:5380 with SMTP id a92af1059eb24-1bc0a220f5emr220514c88.11.1797471556320;
        Wed, 16 Dec 2026 17:39:16 -0800 (PST)
Received: from end (ec2-13-237-147-153.ap-southeast-2.compute.amazonaws.com. [13.237.147.153])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm14075002c88.3.2026.12.16.17.39.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:39:15 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH v2 1/3] scsi: target: xcopy: Fix use-after-free of pass-through commands on LUN reset
Date: Thu, 17 Dec 2026 12:39:02 +1100
Message-ID: <20261217013904.30066-1-sujaltuladhar1231@gmail.com>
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
aborted and takes a reference on it. With TAS enabled, the default, the
pass-through command then completes with TASK ABORTED status,
xcopy_pt_check_stop_free() wakes the XCOPY worker, and the worker drops
its own reference with transport_generic_free_cmd(se_cmd, 0) and
returns. The TMR worker still
holds a reference, and later calls list_del_init() and
target_put_cmd_and_wait() on a stack frame that is gone and has often
been reused by then:

  Unable to handle kernel paging request at virtual address 000000042543d951
  Internal error: Oops: 0000000096000044 [#1]  SMP
  Workqueue: events target_tmr_work
  pc : core_tmr_lun_reset+0x7b0/0xcd0
  Call trace:
   core_tmr_lun_reset+0x7b0/0xcd0 (P)
   target_tmr_work+0x260/0x37c
   process_one_work+0x5f0/0xcb8

core_tmr_lun_reset+0x7b0 is the list_del_init() in the inlined
core_tmr_drain_state_list(). PREEMPT AND ABORT drains the same list
and hits the same use-after-free.

Allocate the pass-through commands on the heap again, as before that
commit, and free them in xcopy_pt_release_cmd() when the last reference
is dropped. The XCOPY worker does not wait for that, so it cannot
deadlock with a reset that is waiting for the EXTENDED COPY command.
A reset still aborts a pass-through command that is in flight on the
reset device, and the copy then fails.

With TAS disabled, target_handle_abort() calls ->aborted_task()
without checking for it, and xcopy_pt_tfo has none, so aborting a
pass-through command jumps to a NULL function pointer. That has been
the case since ->aborted_task() was added. Add one that sets TASK
ABORTED status, so the XCOPY worker fails the copy in that case too.

The problem was found with Claude, an AI coding assistant, while
testing EXTENDED COPY together with task management functions on a
KASAN kernel. It also helped write the fix and this changelog.

Fixes: b92fcfcb687d ("scsi: target: use the stack for XCOPY passthrough cmds")
Fixes: 131e6abc674e ("target: Add TFO->abort_task for aborted task resources release")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
v2: Allocate the pass-through commands on the heap instead of skipping
them in core_tmr_drain_state_list(), and add ->aborted_task(), following
the Sashiko review of v1. With v1 a reset of the other logical unit of
a copy no longer aborted the pass-through commands running there.
Chunks the XCOPY worker issues after a reset has completed are still
not stopped, since it does not check for a reset between chunks; this
patch does not change that.

Tested on v7.4-rc7 (arm64, KASAN and DEBUG_LIST) with fileio and iblock
backstores: about 4000 rounds of LOGICAL UNIT RESET racing EXTENDED
COPY (from another session and from the same session, with TAS on and
off) and 420 rounds of PREEMPT AND ABORT racing EXTENDED COPY, with no
reports and no hangs. Without the patch the reset test crashes within
the first few dozen rounds, the PREEMPT AND ABORT test within ten, and
with TAS off the first aborted pass-through command oopses. I can send
the reproducers off-list.

v1: https://lore.kernel.org/r/20261216155009.93582-1-sujaltuladhar1231@gmail.com

 drivers/target/target_core_xcopy.c | 48 ++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 16 deletions(-)

diff --git a/drivers/target/target_core_xcopy.c b/drivers/target/target_core_xcopy.c
index 62d42944c07b..f5024672114d 100644
--- a/drivers/target/target_core_xcopy.c
+++ b/drivers/target/target_core_xcopy.c
@@ -418,8 +418,17 @@ static void xcopy_pt_release_cmd(struct se_cmd *se_cmd)
 	struct xcopy_pt_cmd *xpt_cmd = container_of(se_cmd,
 				struct xcopy_pt_cmd, se_cmd);
 
-	/* xpt_cmd is on the stack, nothing to free here */
-	pr_debug("xpt_cmd done: %p\n", xpt_cmd);
+	/*
+	 * This is the last reference. A LUN reset or PREEMPT AND ABORT can
+	 * still hold one after the XCOPY worker is done with the command.
+	 */
+	kfree(xpt_cmd);
+}
+
+static void xcopy_pt_aborted_task(struct se_cmd *se_cmd)
+{
+	/* Make target_xcopy_issue_pt_cmd() fail the copy when TAS is off. */
+	se_cmd->scsi_status = SAM_STAT_TASK_ABORTED;
 }
 
 static int xcopy_pt_check_stop_free(struct se_cmd *se_cmd)
@@ -450,6 +459,7 @@ static const struct target_core_fabric_ops xcopy_pt_tfo = {
 	.fabric_name		= "xcopy-pt",
 	.get_cmd_state		= xcopy_pt_get_cmd_state,
 	.release_cmd		= xcopy_pt_release_cmd,
+	.aborted_task		= xcopy_pt_aborted_task,
 	.check_stop_free	= xcopy_pt_check_stop_free,
 	.write_pending		= xcopy_pt_write_pending,
 	.queue_data_in		= xcopy_pt_queue_data_in,
@@ -574,15 +584,18 @@ static int target_xcopy_read_source(
 	sector_t src_lba,
 	u32 src_bytes)
 {
-	struct xcopy_pt_cmd xpt_cmd;
-	struct se_cmd *se_cmd = &xpt_cmd.se_cmd;
+	struct xcopy_pt_cmd *xpt_cmd;
+	struct se_cmd *se_cmd;
 	u32 transfer_length_block = src_bytes / src_dev->dev_attrib.block_size;
 	int rc;
 	unsigned char cdb[16];
 	bool remote_port = (xop->op_origin == XCOL_DEST_RECV_OP);
 
-	memset(&xpt_cmd, 0, sizeof(xpt_cmd));
-	init_completion(&xpt_cmd.xpt_passthrough_sem);
+	xpt_cmd = kzalloc_obj(struct xcopy_pt_cmd);
+	if (!xpt_cmd)
+		return -ENOMEM;
+	init_completion(&xpt_cmd->xpt_passthrough_sem);
+	se_cmd = &xpt_cmd->se_cmd;
 
 	memset(&cdb[0], 0, 16);
 	cdb[0] = READ_16;
@@ -592,9 +605,9 @@ static int target_xcopy_read_source(
 		(unsigned long long)src_lba, transfer_length_block, src_bytes);
 
 	__target_init_cmd(se_cmd, &xcopy_pt_tfo, &xcopy_pt_sess, src_bytes,
-			  DMA_FROM_DEVICE, 0, &xpt_cmd.sense_buffer[0], 0,
+			  DMA_FROM_DEVICE, 0, &xpt_cmd->sense_buffer[0], 0,
 			  NULL);
-	rc = target_xcopy_setup_pt_cmd(&xpt_cmd, xop, src_dev, &cdb[0],
+	rc = target_xcopy_setup_pt_cmd(xpt_cmd, xop, src_dev, &cdb[0],
 				remote_port);
 	if (rc < 0) {
 		ec_cmd->scsi_status = se_cmd->scsi_status;
@@ -604,7 +617,7 @@ static int target_xcopy_read_source(
 	pr_debug("XCOPY-READ: Saved xop->xop_data_sg: %p, num: %u for READ"
 		" memory\n", xop->xop_data_sg, xop->xop_data_nents);
 
-	rc = target_xcopy_issue_pt_cmd(&xpt_cmd);
+	rc = target_xcopy_issue_pt_cmd(xpt_cmd);
 	if (rc < 0)
 		ec_cmd->scsi_status = se_cmd->scsi_status;
 out:
@@ -619,15 +632,18 @@ static int target_xcopy_write_destination(
 	sector_t dst_lba,
 	u32 dst_bytes)
 {
-	struct xcopy_pt_cmd xpt_cmd;
-	struct se_cmd *se_cmd = &xpt_cmd.se_cmd;
+	struct xcopy_pt_cmd *xpt_cmd;
+	struct se_cmd *se_cmd;
 	u32 transfer_length_block = dst_bytes / dst_dev->dev_attrib.block_size;
 	int rc;
 	unsigned char cdb[16];
 	bool remote_port = (xop->op_origin == XCOL_SOURCE_RECV_OP);
 
-	memset(&xpt_cmd, 0, sizeof(xpt_cmd));
-	init_completion(&xpt_cmd.xpt_passthrough_sem);
+	xpt_cmd = kzalloc_obj(struct xcopy_pt_cmd);
+	if (!xpt_cmd)
+		return -ENOMEM;
+	init_completion(&xpt_cmd->xpt_passthrough_sem);
+	se_cmd = &xpt_cmd->se_cmd;
 
 	memset(&cdb[0], 0, 16);
 	cdb[0] = WRITE_16;
@@ -637,16 +653,16 @@ static int target_xcopy_write_destination(
 		(unsigned long long)dst_lba, transfer_length_block, dst_bytes);
 
 	__target_init_cmd(se_cmd, &xcopy_pt_tfo, &xcopy_pt_sess, dst_bytes,
-			  DMA_TO_DEVICE, 0, &xpt_cmd.sense_buffer[0], 0,
+			  DMA_TO_DEVICE, 0, &xpt_cmd->sense_buffer[0], 0,
 			  NULL);
-	rc = target_xcopy_setup_pt_cmd(&xpt_cmd, xop, dst_dev, &cdb[0],
+	rc = target_xcopy_setup_pt_cmd(xpt_cmd, xop, dst_dev, &cdb[0],
 				remote_port);
 	if (rc < 0) {
 		ec_cmd->scsi_status = se_cmd->scsi_status;
 		goto out;
 	}
 
-	rc = target_xcopy_issue_pt_cmd(&xpt_cmd);
+	rc = target_xcopy_issue_pt_cmd(xpt_cmd);
 	if (rc < 0)
 		ec_cmd->scsi_status = se_cmd->scsi_status;
 out:
-- 
2.54.0 (Apple Git-157)

