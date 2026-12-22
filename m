Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898384;
	b=bneEqpls4qg+1R5wEnPo2bdpgv8MjXe2d/ohMRKUUU1Kx/DsZ/oXyWEnrDziySz8Q/qu
	 V6Pv5WE5G08kUqptkLJsGoJ+EPB1p8jYvQruK9f/BsSSTRWh+JGgFRKia/MEdwlvnAj1f
	 vWHcMvchshc1RWLzpit5WPKI9BO9s1/8bWX9bkBUsWFu3Es+qCY+cnytMOrJnORFQfqmV
	 YZVlCn7RnQmJUmWMlVZxrUJFJPxy1iT2yY8zYxV+UJbvgef97KjKqYb1UCp2h/XMrXcxr
	 wE9xcUgIumN78sgSBWcHk9ZbHryf2YaRuQmL2b4P0VO+DWdzm7JpH+0HFF3ZguqE55w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898384;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=JkZeuLuiJuoVwFuUBJ54QOBWIrWrC/T0IZzk9pLM9dQ=;
	b=DrI8HbL6JSWXYFtEV5gDENc39vap8DrPF0tFWmpND2fBWnsxnuUq3vCzFurxN4gueHTf
	 1xzGvbmCYKCfvXqbZiobQF8s4CKcuJ1Bh/9hKfHSHaRyMjghl58L3BRyt2oREZsN1TQ4o
	 BafirfwE2oRdUfl38nHcX3YCqKyCHirERBBx+szAS/DZKc71KJj4pMPPD7buc3uDAZDjY
	 yRI9o+exDFen/p2HR9rV1LWjMbXg0oCXNxFm/J6jH1g1NMx7vZ+6/b/rZigX+wvQ7Ibe9
	 APWHqJqXz+bfdd71VRvNZcmwlPlBfQzl8Au+q4S7YdBn6m4uZc8ND2IsXGHDqNZI/mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ipAcxgBq;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77DD6606A31A;
	Tue, 22 Dec 2026 00:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ipAcxgBq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=JkZeuLuiJuoVwFuUBJ54QOBWIrWrC/T0IZzk9pLM9dQ=;
	b=ipAcxgBqX23sL1KYalZ4Y+GQa6qGb2AMILRrMLUBWNZOV8WyP05HHuiZ25dO8p
	QTPnGTkMWmf6w7ro2dM83DAJTJ3v99XoUNFQony7JYS2b5WfD+F82ogjohpP5eeO
	xVl/fJmdFHmsZTCbU0cWkJJaCFT8H4FeowxvwB4hMaXTs=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgC3rRiKwClrFPGLAA--.36706S2;
	Tue, 22 Dec 2026 08:12:58 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAXxFmGwClro4gzAQ--.48067S2;
	Tue, 22 Dec 2026 08:12:56 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Sathya Prakash <sathya.prakash@broadcom.com>,
 Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
 Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
 Ranjan Kumar <ranjan.kumar@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: MPT-FusionLinux.pdl@broadcom.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [BUG] scsi: mpt3sas: deadlock between reset_in_progress_mutex and
 _scsih_fw_event_cleanup_queue()
Date: Tue, 22 Dec 2026 08:12:54 +0800
Message-ID: <179789837450.243262.13690781014341372178@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgC3rRiKwClrFPGLAA--.36706S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXrykGF1xZw4xtw1DCFWrAFb_yoWrKw1kpr
	ZxJF9xtF4DCw1IqrsrWw4UAw4UZr1rKF4DJr40qFs5Zw45AryvqFWIkF4F9FyrCr97Aana
	q39FgrWS9FWUAFJanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4UJVW0owA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_Jr
	v_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCY02Av
	z4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4UJVWxJr1lIxAIcVC2z280aV
	CY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jJvtZUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYJCGspRmUKAgAAsv

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
remaining deadlock between ioc->reset_in_progress_mutex in
mpt3sas_base_hard_reset_handler() and cancel_work_sync() in
_scsih_fw_event_cleanup_queue() on ioc->firmware_event_thread.

I am sending this as a bug report rather than a patch because avoiding
cancel_work_sync() unconditionally during reset conflicts with the
back-to-back reset serialization invariant for
MPT3SAS_REMOVE_UNRESPONDING_DEVICES documented in commit e2fac6c44ae0
("scsi: mpt3sas: Fix deadlock while cancelling the running firmware
event").

1. Deadlock paths
-----------------
Thread A (e.g., _base_fault_reset_work() at
drivers/scsi/mpt3sas/mpt3sas_base.c:695) enters
mpt3sas_base_hard_reset_handler() (mpt3sas_base.c:8945):

  mpt3sas_base_hard_reset_handler()
  -> mutex_lock(&ioc->reset_in_progress_mutex) (mpt3sas_base.c:8965)
  -> _base_clear_outstanding_commands() (mpt3sas_base.c:8992, :8807)
    -> mpt3sas_scsih_clear_outstanding_scsi_tm_commands()
       (drivers/scsi/mpt3sas/mpt3sas_scsih.c:11889)
      -> _scsih_fw_event_cleanup_queue()
         (mpt3sas_scsih.c:11907, :3795)
        -> cancel_work_sync(&fw_event->work) (mpt3sas_scsih.c:3857)

Meanwhile, Thread B runs on the ordered workqueue
ioc->firmware_event_thread in _firmware_event_work()
(mpt3sas_scsih.c:12069) -> _mpt3sas_fw_work() (mpt3sas_scsih.c:11943)
and can invoke mpt3sas_base_hard_reset_handler() ->
mutex_lock(&ioc->reset_in_progress_mutex) (for example via
_scsih_sas_ir_config_change_event() at :12030 -> _scsih_ir_fastpath() at
:10150, :10228, or via config/TM helpers during event handling).

Even with commit e2fac6c44ae0 skipping cancel_work_sync() when
fw_event == ioc->current_event and event !=
MPT3SAS_REMOVE_UNRESPONDING_DEVICES (mpt3sas_scsih.c:3829-3834), two
deadlock paths remain:

1) Window before ioc->current_event is set:
   When a worker on firmware_event_thread dequeues &fw_event->work and
   starts _firmware_event_work() -> _mpt3sas_fw_work(), it has not yet
   assigned ioc->current_event = fw_event (mpt3sas_scsih.c:11945) or
   removed fw_event from ioc->fw_event_list (:11946).  If
   _scsih_fw_event_cleanup_queue() calls dequeue_next_fw_event()
   (:3812) in this window, fw_event != ioc->current_event, so it calls
   cancel_work_sync(&fw_event->work) while holding
   reset_in_progress_mutex.  Once _mpt3sas_fw_work() reaches
   mpt3sas_base_hard_reset_handler(), both threads deadlock.

2) MPT3SAS_REMOVE_UNRESPONDING_DEVICES is still cancelled synchronously:
   When ioc->current_event->event ==
   MPT3SAS_REMOVE_UNRESPONDING_DEVICES, line 3830 explicitly proceeds to
   cancel_work_sync(&fw_event->work) while holding
   reset_in_progress_mutex.  Once _mpt3sas_fw_work() moves past the
   shost_recovery loop (:11962-11971) into
   _scsih_remove_unresponding_devices() (:11972) or
   _scsih_scan_for_devices_after_reset() (:11977), any config read or
   reset trigger that invokes mpt3sas_base_hard_reset_handler() blocks
   on reset_in_progress_mutex and deadlocks with Thread A.

(As a side note, _scsih_fw_event_cleanup_queue() also calls
cancel_work_sync(&fw_event->work) on events requeued with
_scsih_fw_event_requeue() at :3702, which use delayed_work rather than
work.)

2. Why a simple change is non-trivial
-------------------------------------
Skipping cancel_work_sync() for MPT3SAS_REMOVE_UNRESPONDING_DEVICES
during reset breaks the back-to-back host reset invariant explained in
mpt3sas_scsih.c:3821-3827 (concurrent or back-to-back execution of
_scsih_remove_unresponding_devices() against device-list rebuilds).
Conversely, checking shost_recovery before acquiring
reset_in_progress_mutex in mpt3sas_base_hard_reset_handler() leaves a
TOCTOU window and violates callers expecting reset completion
synchronization.

3. Possible fix directions
--------------------------
1) Never call mpt3sas_base_hard_reset_handler() synchronously from
   firmware_event_thread (e.g., schedule fault_reset_work or return when
   reset is already active), or
2) Mark an in-flight firmware event before queueing / under
   fw_event_lock (closing the current_event assignment window) and use
   non-blocking cancel_work() / cancel_delayed_work() during
   shost_recovery while synchronizing MPT3SAS_REMOVE_UNRESPONDING_DEVICES
   outside reset_in_progress_mutex or via an explicit state check.

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.  Maintainer guidance on the preferred approach would
be appreciated.

Thanks.

