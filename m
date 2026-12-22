Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797919296;
	b=GsHcSTP5u/hgcCORIeGKUzk8Pe1rgXHwTQeg5lB1Dus8z2kdKbZ9MKfmREqMzo4vwGI1
	 h8ofEES5RcGr24sCEsve1HwDvYqNU9NrNePxIWnkBAXZH/1ZeiX0nT/mndPDXmQzur9dm
	 TXkKZxnv+0e07dEtzDdTiPfEGHPM3Jt/ldifFDIsINb0/BblYER5d0VLUw7wJaSFlCZhu
	 u/1SNfNZSgNReWldEqSCPoDu8/JiAD0AMJxMn675UvsP/4PL2NxYF/Cd9M0yN1JjJbKMn
	 g2D2/bW9DSoJ25j//yncCUbmmRs7L0Ahdu8Fcvpc4EyYvrU9L1X9Y6IuaaF8cxL98VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797919296;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=pamvFHF2B2t6JmdJRQjVKVRmkQsoiAXavTMn6ch4JOg=;
	b=01Fhfe0fch/OFiJNX4bhXvu2r+g7oBtfXTkYxTk6mLPESI7DA0J5tYxk76p186ciDIGD
	 H+vPCBHsJpIUQsIIvyKp5zuE8cRvU590yfYOoRO4A31TkHvZxbZmR7VGMop5gkc0wlJhh
	 ASS0mNuluHCSws1wuv6QX/I8arnTGQQsOpmAzmq1Nk8KfGX2YZqRpivxWgN85MQbMSlCP
	 WM3sBwMik5MYaGH03AnW1ppbDLHqbL5hRsvh/yX0GT4YEUzu5YaIC76ggaDWhFE9KrRbl
	 J74lLLKOeeVudxTAwEyrAI1fjegEDwq3GbRJL9X7lG8onb6RkSrQhQom15Z/OAg+qow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b="ev/Fw9wv";
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64894606A31A;
	Tue, 22 Dec 2026 06:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64894606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ev/Fw9wv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=pamvFHF2B2t6JmdJRQjVKVRmkQsoiAXavTMn6ch4JOg=;
	b=ev/Fw9wvgEYDtcHeo3xSjQCg2WIP+jqjN8r1qqZ93+mo1AmWCdOKBbRj/RzYx0
	VI4hR6aPieLYsPy7jzul7v1R3mb7n3nHpXU6bQ4mE5c9BxRsT2/E7JQAKy7+ohMQ
	mp6Wp+glHMIqfcoHg/cB446Y5dVKpXSg5HyhdQmQ1NKAw=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgDXhR05Eiprjg7AAA--.38443S2;
	Tue, 22 Dec 2026 14:01:29 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wAXDl02Eiprd3QdAQ--.39195S2;
	Tue, 22 Dec 2026 14:01:28 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Dongdong Hao <doubled@leap-io-kernel.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] scsi: leapraid: deadlock between adapter_reset_mutex and
 leapraid_clean_active_fw_evt()
Date: Tue, 22 Dec 2026 14:01:26 +0800
Message-ID: <179791928684.243262.12331260322423663305@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgDXhR05Eiprjg7AAA--.38443S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXryfKw1DXry5Jw4kKr17Jrb_yoWrAw17pr
	Z3Jr17G34DtF9xZrs8Xa1jvF1rX3WrtF48Ar95Gw48Cws8CF1DGw4vkFyIgFyUtr97Zrya
	9ryUX345u3W2kFDanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_Jr
	v_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY02Av
	z4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4UJVWxJr1lIxAIcVC2z280aV
	CY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jWeHgUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcJCGspRmUdegABsA

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
deadlock between adapter->reset_desc.adapter_reset_mutex in
leapraid_hard_reset_handler() and cancel_work_sync() in
leapraid_clean_active_fw_evt().

I am sending this as a bug report rather than a patch because simply
skipping cancel_work_sync() during hard reset allows active firmware
event work (including LEAPRAID_EVT_REMOVE_DEAD_DEV /
leapraid_hardreset_async_logic()) to run concurrently with controller
reset and topology scanning.

1. Deadlock paths
-----------------
Thread A enters leapraid_hard_reset_handler()
(drivers/scsi/leapraid/leapraid_func.c:6689) and holds
adapter_reset_mutex across leapraid_clean_active_fw_evt():

  leapraid_hard_reset_handler()
  -> mutex_lock(&adapter->reset_desc.adapter_reset_mutex)
     (leapraid_func.c:6696)
  -> leapraid_clean_active_cmds() (leapraid_func.c:6743, :634)
    -> leapraid_clean_active_fw_evt()
       (leapraid_func.c:637, :3054)
      -> cancel_work_sync(&fw_evt->work)
         (leapraid_func.c:3071 on dequeued fw_evt, and
          leapraid_func.c:3086 on adapter->fw_evt_s.cur_evt)

Meanwhile, Thread B runs on the ordered workqueue
adapter->fw_evt_s.fw_evt_thread in leapraid_run_fw_evt_work()
(leapraid_func.c:2995) -> leapraid_fw_work() (leapraid_func.c:5112).
Any firmware event handler that calls leapraid_hard_reset_handler() on
command timeout or error recovery blocks on adapter_reset_mutex held by
Thread A.  For example:

  leapraid_run_fw_evt_work() (leapraid_func.c:2995)
  -> leapraid_fw_work() (leapraid_func.c:5112)
    -> leapraid_set_led() (leapraid_func.c:5151, :5039)
      -> leapraid_send_enc_cmd() (leapraid_func.c:5058, :4987)
        -> leapraid_hard_reset_handler() (leapraid_func.c:5030)
          -> mutex_lock(&adapter->reset_desc.adapter_reset_mutex)
             (leapraid_func.c:6696)

Two paths in leapraid_clean_active_fw_evt() trigger this deadlock:
1) Lines 3077-3088 explicitly take adapter->fw_evt_s.cur_evt and call
   cancel_work_sync(&fw_evt->work) whenever cur_evt_task != current.
   When cur_evt is blocked on adapter_reset_mutex inside
   leapraid_hard_reset_handler(), Thread A deadlocks waiting for
   cur_evt to exit.
2) Even for items on fw_evt_list, there is a window after
   fw_evt_thread starts executing leapraid_run_fw_evt_work() and before
   leapraid_fw_work() assigns cur_evt under fw_evt_lock (:5118-5121)
   where leapraid_next_fw_evt() (:3070) can dequeue fw_evt and call
   cancel_work_sync(&fw_evt->work) (:3071) on the active work item.

2. Why a simple change is non-trivial
-------------------------------------
Skipping cancel_work_sync() on cur_evt during hard reset avoids waiting
for a blocked event worker, but if cur_evt is already executing
LEAPRAID_EVT_REMOVE_DEAD_DEV -> leapraid_hardreset_async_logic()
(leapraid_func.c:5146, :4969) or another topology/device event, it
would continue mutating sas_dev_list / raid_volume_list and
shost_recover_async concurrently with leapraid_hard_reset_handler()'s
post-reset topology rebuild (:6757-6766).  Conversely, checking
shost_recovering before acquiring adapter_reset_mutex in
leapraid_hard_reset_handler() introduces a TOCTOU race and breaks
callers that rely on adapter_reset_mutex to wait for the active reset
to finish.

3. Possible fix directions
--------------------------
1) Avoid calling leapraid_hard_reset_handler() synchronously from
   fw_evt_thread (for example, queue an async reset request or bail out
   when shost_recovering is already set and let the active reset finish
   cleaning up), or
2) During reset (as opposed to remove/shutdown where host_removing is
   set and adapter_reset_mutex is not held), use non-blocking
   cancel_work() on queued items and coordinate cur_evt completion
   (especially LEAPRAID_EVT_REMOVE_DEAD_DEV) outside
   adapter_reset_mutex.

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.  Maintainer guidance on the preferred synchronization
design would be appreciated.

Thanks.

