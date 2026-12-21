Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885593;
	b=t3NrnDAgrl4arKiV24uzsDS9WoINqNM8ngRDfRozBIY/DngOYW7UQi5baUGDWnU2qvub
	 +eWtYi/7XdgtN5nlSY96TIaXN8AOgkykORTm/Iozl2x0xZP8SmW5WN/uWJfkTzugFI0ag
	 21/gZbU0FE8BbZMOkrvbEg2FCKdQVzWS9/U7IRkoiEwKzChINSdACK+Gt4J4hzs6DVgfN
	 AFVGEwgBwqh7o7F2lL8TOF1H4Idkv0SQ+K4gxe4cK8qv1Pwvd9T48FYcLEOnuz/ft3Eu9
	 y1uyelUDvw3Ypr0lYrZX0z2fmuevC1y25K0Lm9w7X5+lxnS901O85quR3NN2hD0XH6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885593;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jFo34hZTXJxXHsC5WDOjN/JKmVjuiZOB7/RpUnfzdIs=;
	b=ogLLfwXUjYXYkPNGYkns71OsdMjfQUyfCOkYFYpBhAM4hEnjfixIcX5QwUyciNgY0gq+
	 knBbtGAInSz7ZHf0FMzxAzXP6UcgXBzAq9PL3e2ASvRYR+3QvL9dabBoc9d2ZC49U6KzX
	 Cn/QsQywv0er6xDnNfbNp5vzfjO3rqcXgfgcBsciSptPScTlMi3LUvIzmbss1cCjGTFoL
	 LjHnBkF6Ub6QIEouj2e/MSvQrNPob0ufAtIQ7KZG1Sd1OcXsjqvrM780itn0/e48sBMq3
	 NyLISOOJTHll0qY2QGilq5bB+xbU+H3olCloDO/xOrOmj+Y0SuNaSp1FamxyuT8gcPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=IjzkHhps;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EBF15606A31A;
	Mon, 21 Dec 2026 20:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=IjzkHhps
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=jFo34hZTXJxXHsC5WDOjN/JKmVjuiZOB7/RpUnfzdIs=;
	b=IjzkHhpstXcaXASgIPxWd92HVfKz/tChSV2gqIrZ1i3QejbnM2dyI/oRJGYcrB
	P4MDl+9kxGF4Q/ya+qtbyApCMpCYKtY/TF6RtPZopNiqJOmu9XV6+36ELhCJBCp6
	UocjgdQ16eonrEsE8V13WAS1RfwDVzh2OnYCKMLpJw210=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCXjRiTjilrCL+LAA--.36705S2;
	Tue, 22 Dec 2026 04:39:47 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAH8umRjilrg+4yAQ--.49785S2;
	Tue, 22 Dec 2026 04:39:46 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Satish Kharat <satishkh@cisco.com>, Sesidhar Baddela <sebaddel@cisco.com>,
 Karan Tilak Kumar <kartilak@cisco.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] scsi: fnic: deadlock calling timer_delete_sync() on fdmi_timer
 under fnic->fnic_lock
Date: Tue, 22 Dec 2026 04:39:45 +0800
Message-ID: <179788558578.243262.2978640593249066938@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgCXjRiTjilrCL+LAA--.36705S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXrykGF1xJry8Xr13urWUXFb_yoWrtFykpF
	WSqwnxAw1DX342yr1UJw4xGFyfuF9xCrWUCr4kGa95AF1fAFy5tF18tayxXFW5CF97AFnx
	Zr1kXw13ZF18AFJanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_Jrv_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY
	02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4
	IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAI
	cVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87
	Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUfGNtDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcICGspRmUF6QAAsL

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
timer-deletion deadlock in the fnic FDMI discovery paths where
timer_delete_sync(&iport->fabric.fdmi_timer) is called while holding
fnic->fnic_lock.

I am sending this as a bug report rather than a patch because simply
dropping fnic->fnic_lock around timer_delete_sync() (or switching to
async timer_delete()) has subtle concurrency interactions across
multiple fnic workqueues and link-down paths.

1. Deadlock on fnic->fnic_lock vs. fdls_fdmi_timer_callback()
-------------------------------------------------------------
In drivers/scsi/fnic/fdls_disc.c:2439, fdls_fdmi_timer_callback()
acquires fnic->fnic_lock via spin_lock_irqsave(&fnic->fnic_lock, flags)
at line 2448.

Meanwhile, four paths in drivers/scsi/fnic/fdls_disc.c call
timer_delete_sync(&iport->fabric.fdmi_timer) while holding
fnic->fnic_lock:

  - fdls_process_fdmi_plogi_rsp() (fdls_disc.c:3868)
    <- fnic_fdls_recv_frame() (fdls_disc.c:5176)
    <- fnic_handle_frame() (drivers/scsi/fnic/fnic_fcs.c:294, :327)
  - fdls_process_fdmi_reg_ack() (fdls_disc.c:3937)
    <- fnic_fdls_recv_frame() (fdls_disc.c:5250)
    <- fnic_handle_frame() (drivers/scsi/fnic/fnic_fcs.c:294, :327)
  - fdls_process_fdmi_abts_rsp() (fdls_disc.c:4032)
    <- fnic_fdls_recv_frame() (fdls_disc.c:5221)
    <- fnic_handle_frame() (drivers/scsi/fnic/fnic_fcs.c:294, :327)
  - fnic_fdls_link_down() (fdls_disc.c:5294)
    <- fnic_fdls_link_status_change() (drivers/scsi/fnic/fnic_fcs.c:93, :112)
    <- fnic_handle_fip_frame() (drivers/scsi/fnic/fip.c:656, :669)
    <- fnic_work_on_fcs_ka_timer() (drivers/scsi/fnic/fip.c:977, :978)

If fdls_fdmi_timer_callback() is running concurrently or fires just
before deletion, it spins on fnic->fnic_lock while the caller waits in
timer_delete_sync(), causing a deadlock.

2. Why a simple drop-lock helper is tricky
------------------------------------------
drivers/scsi/fnic/fnic_fdls.h:165 already declares
`int del_fdmi_timer_inprogress;` in struct fnic_fdls_fabric_s, mirroring
fnic_del_fabric_timer_sync() (fdls_disc.c:420-428).  However, directly
adding a drop-and-reacquire fnic_del_fdmi_timer_sync() helper has two
hazards:

1) Re-arming after concurrent link-down:
   fdls_process_fdmi_plogi_rsp() (fdls_disc.c:3868-3883) and
   fdls_process_fdmi_abts_rsp() (fdls_disc.c:4032-4034) send new FDMI
   frames and call mod_timer(&iport->fabric.fdmi_timer, ...) immediately
   after the deletion point.  Dropping fnic->fnic_lock inside those
   functions allows fnic_fdls_link_down() (on fnic_fip_queue, link_work,
   or fnic_reset()) to transition the port to FDLS_STATE_LINKDOWN during
   the unlocked window, after which the resumed response handler can
   still transmit FDMI requests and re-arm fdmi_timer on a downed link.

2) Non-serialized concurrent deletions:
   fnic_handle_frame() runs on fnic_event_queue while
   fnic_work_on_fcs_ka_timer() runs on fnic_fip_queue and
   fnic_fdls_link_status_change() runs on link_work / fnic_reset().  If
   two callers invoke a drop-lock deletion helper concurrently using a
   boolean del_fdmi_timer_inprogress flag, the first caller to finish
   timer_delete_sync() clears del_fdmi_timer_inprogress = 0 while the
   second caller is still inside timer_delete_sync().

In addition, fnic_remove() in drivers/scsi/fnic/fnic_main.c:1325-1326
gates timer_delete_sync(&fnic->iport.fabric.fdmi_timer) on
`fnic->iport.fabric.fdmi_pending > 0`, which can skip waiting for an
already-running callback if fdmi_pending was cleared to 0.

3. Possible fix directions
--------------------------
1) Use async timer_delete() under fnic->fnic_lock at the four locked
   sites (combined with a generation counter or state check so an
   already-running fdls_fdmi_timer_callback() ignores stale expirations
   if fdmi_pending is re-armed before the callback acquires fnic_lock),
   and call timer_delete_sync() unconditionally in fnic_remove()
   (fnic_main.c:1325) outside fnic->fnic_lock.
2) Or, if keeping fnic_del_fdmi_timer_sync(), re-check link/fabric state
   after re-acquiring fnic->fnic_lock before sending FDMI requests or
   calling mod_timer(), and use a refcount/counter rather than a boolean
   for del_fdmi_timer_inprogress.

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.  Maintainer guidance on the preferred synchronization
design would be appreciated.

Thanks.

