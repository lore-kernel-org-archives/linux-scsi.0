Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857795;
	b=pEPKnODcDA5ZqScIb4Eyg9R/CsEWZajwtcJ9vGCorKwxXIDZk1cFZ04VGUwrinzQMXP/
	 e2iDvBhaTis1YZACrUuYByH1GvqNrlXHIm8Nz+ddaQRAEsrad1mOHytnpGozHV81ulQYh
	 pYWpK75iOhKRBJlrAoLdsi+JwDa87hUAkqPYJupmCaZfFQon42GdYIf4FuJhBCWO0Jf0H
	 LeP+5v+p5+qxWUZGM1X/NT+e9AWk1e06xkPaqLR8hw4AlaU3M23paPbEyT5JI8ajGhSwR
	 kBMrla8dw0rIxbXsAiPPUnXivJUcShme/keastm4eHtNvGevN2thTxwTyE8Hq5ShyMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857795;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UmmGkZUG++NBZivam+4F8cDyoR2WBnpSXmNAPnGuRzc=;
	b=lqmTvTsIWcPGpSFywCaq5q3qjtQaw1nBiK0WFnM9caNX5FyXR8j4Hp/5cjiAdm+QNWHS
	 VQtkt5aQ7heHLM20fYXbStZfkJM3sePqIy4IrSsm+RPd8/XqQ60uOt2EP41zsAcpGbULB
	 0t3FOKNx72g3c9Loc1JWPE2/iRN/o0VvGwMg80nZ4eFfX8+C/mWqdxJAEImmGwA24GS6X
	 xeHFOcbSdRZBeW/6Z0+8y1MXzsP4EwJuCzkvkAbj7peA73S5n5ZJUh1EWUdw6WvRp+ca0
	 y+FzEYgfPFlTKRexrNeCBuH7wClPjTT95iIGsu1j492rSTdoPZnQOEO8TF72r5lOP5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=EuOuwXIe;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D08A1606A33E;
	Mon, 21 Dec 2026 12:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08A1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=EuOuwXIe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=UmmGkZUG++NBZivam+4F8
	cDyoR2WBnpSXmNAPnGuRzc=; b=EuOuwXIe24tWbko4yWhHLKhlDYx3dECyG901i
	dw/XHJrlcmHOGe4FHMhSOmRHC/pKeI2NtHi3Rj4tdkjEHM/EPQSq8xllii6DhIIV
	2oMk97mTv4ScSG0ogToz5aTNySFU/YioLVJsQz2GP9Q/T+7KqsYysmKFUxaMSFq+
	CZQsl8=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCHfRj_ISlrSzyLAA--.36142S2;
	Mon, 21 Dec 2026 20:56:31 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAHtFnxISlrhXMxAQ--.46896S5;
	Mon, 21 Dec 2026 20:56:30 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [BUG] scsi: target: PREEMPT AND ABORT sq->work/lun_reset_mutex
 deadlock in target_scsi3_emulate_pr_out() (withdrawing v1 patch)
Date: Mon, 21 Dec 2026 20:56:11 +0800
Message-ID: <179785777146.243232.14622618372571116181@whu.edu.cn>
In-Reply-To: <179782980660.186134.8180756421319047578@whu.edu.cn>
References: <179782980660.186134.8180756421319047578@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgCHfRj_ISlrSzyLAA--.36142S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3GF1xCw1xWF4rtw1UZr17GFg_yoW7KFyfp3
	43GrnxJrWDJFWktwn7Jr47ZrW8Ww1UKFW7ZFyxJFZ7Aws0yFyUJr18tF4FvFWDJa95CrWj
	9ayDAw4v9rWjvFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkFb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8E
	rcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jdqXLUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGsn9OU24wAAsM

Hi,

I would like to withdraw my earlier patch:
  [PATCH] scsi: target: defer PERSISTENT_RESERVE_OUT execution off submission workqueue
  Message-ID: <179782980660.186134.8180756421319047578@whu.edu.cn>

Review and further auditing against Linux v7.4-rc4 (7cd8495c0f16)
identified four synchronization and lifecycle flaws in the v1 deferral
approach (notably an AB-BA deadlock on dev->lun_reset_mutex via
dev->queues[i].state_list, abort/stop/completion state races, unbalanced
task-attribute accounting, and undrained system_percpu_wq work on
rmmod target_core_mod). Because a sound fix requires coordinating
target_core_pr, target_core_tmr, and target_core_transport workqueue and
state_list draining, I am withdrawing the v1 patch and filing this report
for maintainer guidance.

1. Confirmed deadlock in mainline v7.4-rc4
------------------------------------------
When a device uses TARGET_QUEUE_SUBMIT (for example tcm_loop with
submit_type=2), target_submit() -> target_queue_submission()
(drivers/target/target_core_transport.c:1960-1997) queues commands onto
target_submission_wq via &se_dev->queues[cpu].sq.work.

When target_queued_submit_work() (target_core_transport.c:1929-1954)
executes a PERSISTENT RESERVE OUT command with service action
PRO_PREEMPT_AND_ABORT:

  target_queued_submit_work()           [running &dev->queues[cpu].sq.work]
  -> __target_submit()
  -> transport_generic_new_cmd()        (target_core_transport.c:2903)
  -> target_execute_cmd()               (target_core_transport.c:2349)
  -> __target_execute_cmd()             (target_core_transport.c:2219)
  -> target_scsi3_emulate_pr_out()      (drivers/target/target_core_pr.c:3590)
    -> core_scsi3_emulate_pro_preempt() (target_core_pr.c:3136)
      -> core_tmr_lun_reset(dev, NULL, &preempt_and_abort_list, cmd)
                                        (drivers/target/target_core_tmr.c:354)
        -> mutex_lock(&dev->lun_reset_mutex)      (target_core_tmr.c:399)
        -> core_tmr_drain_state_list(...)         (target_core_tmr.c:405)
          -> flush_work(&dev->queues[i].sq.work)  (target_core_tmr.c:301)

Because core_tmr_drain_state_list() iterates over all queues
0..dev->queue_cnt-1 and calls flush_work(&dev->queues[i].sq.work),
this immediately self-deadlocks on the currently running sq->work.
In addition, a concurrent TMR_LUN_RESET running from target_tmr_work()
(target_core_transport.c:3649) acquires dev->lun_reset_mutex before
calling flush_work(&dev->queues[i].sq.work), inverting
dev->lun_reset_mutex -> sq->work against sq->work ->
dev->lun_reset_mutex.

2. Why simply deferring target_scsi3_emulate_pr_out() in v1 is unsafe
---------------------------------------------------------------------
1) dev->lun_reset_mutex AB-BA via dev->queues[i].state_list:
   transport_generic_new_cmd() adds cmd to dev->queues[cmd->cpuid].state_list
   (target_core_transport.c:2901) before target_execute_cmd(). If
   target_scsi3_emulate_pr_out() queues cmd->work and returns 0, cmd
   remains on state_list with CMD_T_ACTIVE | CMD_T_SENT. A concurrent
   TMR_LUN_RESET (target_tmr_work() -> core_tmr_lun_reset(dev, tmr, NULL,
   NULL)) holds dev->lun_reset_mutex (target_core_tmr.c:399) and walks
   state_list in core_tmr_drain_state_list(). Since prout_cmd is NULL
   (or different from a second PREEMPT AND ABORT command),
   core_tmr_drain_state_list() skips only prout_cmd == cmd
   (target_core_tmr.c:317), sets CMD_T_ABORTED, and blocks in
   target_put_cmd_and_wait(cmd) (target_core_tmr.c:350) while holding
   dev->lun_reset_mutex. Meanwhile, the deferred PREEMPT AND ABORT worker
   that has already passed any initial CMD_T_ABORTED check blocks on
   mutex_lock(&dev->lun_reset_mutex) at target_core_tmr.c:399, creating
   an AB-BA deadlock.

2) Error-path completion race with CMD_T_ABORTED / CMD_T_STOP /
   CMD_T_COMPLETE:
   Calling transport_generic_request_failure() directly from an async
   worker races with concurrent CMD_T_ABORTED or CMD_T_STOP transitions
   and never sets CMD_T_COMPLETE under cmd->t_state_lock, whereas normal
   async backend completion uses target_complete_cmd_with_sense()
   (target_core_transport.c:953-983).

3) Missing abort/stop guard and task-attribute reference balance:
   An async PR-OUT worker must synchronize with CMD_T_ABORTED and
   CMD_T_STOP before executing __target_scsi3_emulate_pr_out(), and an
   aborted/stopped command exiting before completion must still release
   the dev->non_ordered percpu_ref / ordered sync acquired in
   target_handle_task_attr() via transport_complete_task_attr(cmd)
   (target_core_transport.c:2416-2442).

4) Undrained workqueue on module unload:
   Using schedule_work(&cmd->work) puts work onto system_percpu_wq, which
   is not drained on rmmod target_core_mod
   (target_core_configfs.c:3872 -> release_se_kmem_caches() in
   target_core_transport.c:162-174). Using a dedicated module workqueue
   still hits issue (1) if flushed while holding dev->lun_reset_mutex.

3. Possible fix directions
--------------------------
1) Avoid holding dev->lun_reset_mutex across flush_work(&sq->work) /
   deferred PR work draining, or execute PREEMPT AND ABORT /
   target_scsi3_emulate_pr_out() on a dedicated target_core_mod workqueue
   whose lifetime and draining are coordinated with core_tmr_lun_reset()
   and state_list handling without holding dev->lun_reset_mutex across
   target_put_cmd_and_wait() or workqueue flushes.
2) Route async PR-OUT failures through target_complete_cmd_with_sense()
   (or handle CMD_T_ABORTED / CMD_T_STOP and transport_complete_task_attr()
   uniformly with target_tmr_work() and target_complete_ok_work()).

Any guidance from the target maintainers on the preferred locking and
workqueue model would be greatly appreciated.

Thanks.

