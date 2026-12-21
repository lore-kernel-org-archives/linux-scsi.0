Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829830;
	b=NY1wpWmAmEr2pATe1On2eK1Z/pFtXHtPbpWFcN+oQ9u+x/dHJQAI51TJ+jRXhP2pVXG6
	 P5qMEYw2wNECxLfD2jUDNETf9Pmn+PCF8YbGkfWwluRKcu5/CrwdlevfsTOLkmlIyzSQf
	 l9zT4cH2yaVmlR0I3VP5feAh02/ULH2UH3cjeLsvKKKL6q5OQhFyKflvptNS7BBAQsZHh
	 SQAh1qMSe6cc96kaCmtVrFnEJrzz/sZXdFhd+L4JBS/Hl1wLMGjF6Y7B86AKEjE9bxsPX
	 haA3ec0Xbyao3QKWgW2v8mO0VLU/VZn5yfnOZZZq5sI0bh780RdwT1XKv/M+ufcWnzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829830;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=SdZvtmARALVX+zsAVsARRUawtHyqvqOYTAc/q+V04lY=;
	b=JNJ48wPdHNBZj7cDtnprZ8eP/KppC+/rIU8biIfYYHXRMd1RgZYPHaUhvlLrIYKhTKFh
	 8RkVqX9TFP5G8HLDqN+EHTD6Xc+0d7Nu4ba6VKPNkkRFj/scBNGrpHZ4fHCV8IZg0vRpD
	 AtaHV0plguchuatPCr2x+Vt58vdqKEhJlB8HSipuGsuFB+fmDrdTONSA9DnxMfm0fVuyO
	 WmJE6hOEHd9QABJYb3azRtrPcuTOn0XuRhDNUtbuqkQY7wY7mfD27xMZB4meeP6V30r6F
	 QgIpA7XJyg8nhtwfGx+lLmfQb+K1cmg6AHOx53IvoK5jaLPuLXsRuatCDcq6acmMRQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JvBzBYor;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06C6D606A31A;
	Mon, 21 Dec 2026 05:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06C6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JvBzBYor
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=SdZvtmARALVX+zsAVsARRUawtHyqvqOYTAc/q+V04lY=;
	b=JvBzBYorm6XssdxR6isvN+iMEOYEU9fwvOxN6iN14SsKSIjhTrYtToCOdDSMmJ
	nj2EmboSJQxkgpDnta/Re4OfI7iQCQCA5MpailJcPuxEk+dxVScSmhWx8r0OjHbw
	VzZBYqLnHnxwrvS/gy2gI0/cIsenaHR8kZIL9joMrspio=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgA35BvDtChr8vC9AA--.10341S2;
	Mon, 21 Dec 2026 13:10:27 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wC3ct25tChrL9MaAQ--.51439S6;
	Mon, 21 Dec 2026 13:10:27 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: target: defer PERSISTENT_RESERVE_OUT execution off
 submission workqueue
Date: Mon, 21 Dec 2026 13:10:06 +0800
Message-ID: <179782980660.186134.8180756421319047578@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgA35BvDtChr8vC9AA--.10341S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxJFW8tw47Zr4fCr4DKw1rZwb_yoWrXrWfpF
	s8Gw15Jr4kGFWxKw1fuF4jvryFgw18Kry7XFyxWayIyw15JF98G34ktFyYvFWUAF4Sk3yY
	9a9rZwnYkr48ZFDanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Yb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr
	1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCT
	nIWIevJa73UjIFyTuYvjxUfGNtDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcICGsn9bQbsgAAsh

When a device uses TARGET_QUEUE_SUBMIT (e.g. tcm_loop with
submit_type=2), SCSI commands are executed inside
target_queued_submit_work() on &dev->queues[i].sq.work.  If a
PERSISTENT RESERVE OUT command with PREEMPT AND ABORT runs in that
context, target_scsi3_emulate_pr_out() ->
core_scsi3_emulate_pro_preempt() -> core_tmr_lun_reset() acquires
dev->lun_reset_mutex and calls core_tmr_drain_state_list(), which calls
flush_work(&dev->queues[i].sq.work) for every queue including the
currently executing work item.

This causes an immediate self-deadlock on (&q->sq.work) as well as a
lock-order inversion between dev->lun_reset_mutex (held by
target_tmr_work() during flush_work()) and sq.work (waiting on
dev->lun_reset_mutex).  Reproduced in QEMU with tcm_loop + submit_type=2
and lockdep enabled:

  WARNING: possible recursive locking detected
  Workqueue: target_submission target_queued_submit_work
   __flush_work+0x231/0x560
   core_tmr_lun_reset+0x299/0x570
   core_scsi3_emulate_pro_preempt+0x5a0/0x760
   target_scsi3_emulate_pr_out+0x379/0xa80

Defer target_scsi3_emulate_pr_out() onto cmd->work via schedule_work(),
matching target_tmr_work(), so core_tmr_lun_reset() never executes from
target_submission_wq and all submission queues can be flushed safely.

Fixes: 3d75948b8320 ("scsi: target: core: Flush submission work during TMR processing")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/target/target_core_pr.c | 32 ++++++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index ca1a2802aa22..88110b8bdc86 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -14,6 +14,7 @@
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/list.h>
+#include <linux/workqueue.h>
 #include <linux/vmalloc.h>
 #include <linux/file.h>
 #include <linux/fcntl.h>
@@ -3586,8 +3587,8 @@ target_try_pr_out_pt(struct se_cmd *cmd, u8 sa, u64 res_key, u64 sa_res_key,
 /*
  * See spc4r17 section 6.14 Table 170
  */
-sense_reason_t
-target_scsi3_emulate_pr_out(struct se_cmd *cmd)
+static sense_reason_t
+__target_scsi3_emulate_pr_out(struct se_cmd *cmd)
 {
 	struct se_device *dev = cmd->se_dev;
 	unsigned char *cdb = &cmd->t_task_cdb[0];
@@ -3739,6 +3740,33 @@ target_scsi3_emulate_pr_out(struct se_cmd *cmd)
 	return ret;
 }
 
+static void target_scsi3_emulate_pr_out_work(struct work_struct *work)
+{
+	struct se_cmd *cmd = container_of(work, struct se_cmd, work);
+	sense_reason_t ret;
+
+	ret = __target_scsi3_emulate_pr_out(cmd);
+	if (ret) {
+		spin_lock_irq(&cmd->t_state_lock);
+		cmd->transport_state &= ~CMD_T_SENT;
+		spin_unlock_irq(&cmd->t_state_lock);
+		transport_generic_request_failure(cmd, ret);
+	}
+}
+
+sense_reason_t
+target_scsi3_emulate_pr_out(struct se_cmd *cmd)
+{
+	/*
+	 * Defer PR OUT execution off target_submission_wq so PREEMPT AND ABORT
+	 * can safely flush submission queue work items in core_tmr_lun_reset()
+	 * without self-deadlock or inverting dev->lun_reset_mutex against them.
+	 */
+	INIT_WORK(&cmd->work, target_scsi3_emulate_pr_out_work);
+	schedule_work(&cmd->work);
+	return 0;
+}
+
 /*
  * PERSISTENT_RESERVE_IN Service Action READ_KEYS
  *

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

