Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927897;
	b=PZpgCvOHpFkB4jnRfcQFpLoFm9f2Gvrf9Ss6J9TQy+EPgFEzIlzpOUwXo2bUmK0NFBpP
	 3PezDEk0RDsH2KODcohOlMQqQtCYYIBDESaoBKeWeW8MAWKpdnOnmFLMt418Q/MtteT1v
	 fefvW7OdwnAIr2mKvg5AWbwKTI5IMVdzlTmqQJa+s3M1JsnSsDusTJ+YH3NpOnt67UAVi
	 ZVrxVm0CVg4iE8HTbHJG5l01/lVTWYGIkEpvdv+LDhaNZdNWFTY1QWbRXLcxoVVTVHDbz
	 ZDuHTyrnzT4QN+ncxIsMjMMZ+muY82y2bxuLJNnybIeYsEU7g5vA/4tbi487eKqEoQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927897;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Message-Id:Content-Type:
	 Mime-Version:Subject:Date:In-Reply-To:Cc:To:References:X-Mailer;
	bh=3L8Sr7PpIbRImNc7YtW+qqbdGG+c0lkQRjG0srOaFAE=;
	b=bOMWEkg95FBPmgC8VjtfhiYdbLYNEi7abWTY8NlcmS2PUk2zKif6AXxGPYzan0FOcVij
	 0rGPnfssQ9FuLvAvrPl7XWjEXW1+mFMC+h3c6Av9feUmmOyFTlq31gpmsdyQydFk5X2I4
	 /j85EiNT7/BxLsebqIrnTtlL7cy77f4qhsEqtURrRsjPHSM+xUcR1icTQ3MoCqG0US8Sl
	 gWa2NqpiTuchS3EEQ1TCSMiJEauWci26sxuHDmRP/jkb7lIR05vBlgL1LX5PYGZ5aQhDS
	 62uSFNMZWLC/VWbDt9KsFly2ATK9eKUX8sJTmVWwQW8qO82norJHb3RZSW5gGfF1H5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hunter.camera;
	spf=pass smtp.mailfrom=hunter.camera;
	dkim=pass header.d=hunter.camera header.i=@hunter.camera header.a=rsa-sha256 header.s=key1 header.b=TQ4+Oh1O;
	arc=none smtp.remote-ip=91.218.175.108
Received: from mta0.migadu.com (out-108.mta0.migadu.com [91.218.175.108])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C21606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 18:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hunter.camera
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hunter.camera
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hunter.camera header.i=@hunter.camera header.a=rsa-sha256 header.s=key1 header.b=TQ4+Oh1O
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wSyk4UBf/8k/J3FsAWhQmfNhOwrX8eOKMCU1EQGdKcg=;
 c=simple/simple; d=hunter.camera;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796927894; v=1; x=1797532694;
 b=TQ4+Oh1OImaHM3ZIlBO79GcfU55VI4btnuH0n5i/9QoAd0ypymGc+gKVkOi4VImdaMlhMoc/
 P1s+rq6lTaLrKGObmvhHf6b/sCVwK3DmVKtGnDONgwiRNE0btDWVuzBJ+B1FXiFJghg+8H378qZ
 m8vkdUaaKvgT0B7+Td8uVfnw=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 9f0eccdbc2fa55f4;
	Thu, 10 Dec 2026 18:38:13 +0000
X-Mizu-Trace-ID: 9f0eccdbc2fa55f4
X-Migadu-Flow: FLOW_OUT
From: Andrew Hunter <andrew@hunter.camera>
Message-Id: <CDDAC087-0221-4273-8933-F244829BF8B7@hunter.camera>
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_9E3D5369-3E04-43E1-AD63-1ADD1A0E6FA4"
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: UAS: ATECH 11b0:a019 (ProGrade PG05 CFexpress reader) needs
 IGNORE_UAS
Date: Thu, 10 Dec 2026 13:37:57 -0500
In-Reply-To: <0dc5d9a0-8b15-4d5f-8f01-78a71a281fb9@suse.com>
Cc: linux-usb@vger.kernel.org,
 linux-scsi@vger.kernel.org
To: Oliver Neukum <oneukum@suse.com>,
 michal.pecio@gmail.com
References: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
 <0dc5d9a0-8b15-4d5f-8f01-78a71a281fb9@suse.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)


--Apple-Mail=_9E3D5369-3E04-43E1-AD63-1ADD1A0E6FA4
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii

Hi Oliver and Michal,
> On Dec 10, 2026, at 04:43, Oliver Neukum <oneukum@suse.com> wrote:
>=20
>=20
>=20
> On 09.12.26 21:58, Andrew Hunter wrote:
>> Hi Oliver,
>> The ProGrade PG05 CFexpress Type B reader (ATECH, 11b0:a019) hangs
>> repeatedly in UAS mode during sustained reads. Roughly every 35-40
>> seconds a single 512 KiB READ(10) never completes, hits the 30 s SCSI
>> timeout, and is recovered by a device reset. Transfers stall for ~30 =
s
>> each time.
>> For disclosure, debugging and preparing this report was assisted by =
Claude Opus 5.5.
>=20
> Thank you,
>=20
> before we swing the big axe, could you please test the quirk
> introduced in this patch:
> =
https://lore.kernel.org/linux-usb/20261009081225.304319-2-luca.cecchi.info=
@gmail.com/


Thanks for pointing me at the QDEPTH_075 series. Testing around queue
depth led me to a more specific trigger: the bridge stalls a READ when
a TEST UNIT READY arrives while several READs are streaming. I also saw
the device die twice after a stall, and the USB captures show a tag
being reused at the abort in both cases. Details below; captures and
scripts are available.

SETUP

Device: ProGrade CFexpress PG05 reader, ATECH 11b0:a019, bcdDevice 1.00
Link:   SuperSpeed Plus Gen 2x1 (10 Gbps), 32 streams
        can_queue=3D30, queue_depth=3D30, max_hw_sectors_kb=3D512
        read_ahead_kb=3D65532 by default (the device reports a 32 MiB
        optimal transfer size); removable, so media polling is active
Kernel: 7.3.8 (elrepo kernel-ml, EL9)
Host:  01:00.0 USB controller [0c03]: Advanced Micro Devices, Inc. [AMD] =
X399 Series Chipset USB 3.1 xHCI Controller [1022:43ba] (rev 02)

METHOD

All tests are read-only raw reads of the block device to /dev/null with
dd. Nothing was written to the card.

- Queue depth: queue_depth is read-only on stock 7.3.8 (uas has no
  .change_queue_depth), so I controlled depth from userspace. Each dd
  process with bs=3D512k iflag=3Ddirect keeps exactly one 512 KiB =
READ(10)
  outstanding, so N parallel processes give a continuous depth of N.
  Buffered reads were limited with nr_requests or read_ahead_kb.
- Measurement: a script sampled /sys/block/sdX/device/device_busy
  every ~5 ms, and reported a depth histogram, throughput, and the
  uas_eh_abort_handler and reset messages logged during each test.
- USB captures: usbmon text captures. An analyzer pairs each Command IU
  with the status and data-in URBs submitted for its tag, and reports
  stalled commands, what the bridge returned, Response IUs, and what
  was in flight. At ~1 GB/s the text reader drops some events
  (text_lost); every stall quoted below is cross-checked against its
  dmesg abort.
- Media polling: TEST UNIT READY commands come mainly from block-layer
  media polling. I disabled it with events_poll_msecs=3D0 (and stopped
  udisks2, which re-enables it) and counted TEST UNIT READY commands in
  the captures.

1. WHAT A STALL LOOKS LIKE (usbmon)

The bridge accepts a READ(10) and never services it: no data, no Sense
IU. All other tags carry on. During one 30 s stall, 57,632 other
commands on tags 2-5 completed normally. At the timeout, uas aborts
and resets the host. Usually the reset succeeds and I/O resumes.

Once it has stalled, the bridge tends to repeat it. After each reset,
the first READs and a TEST UNIT READY are held for ~0.86 s and then all
complete at once, and the next READ stalls again, giving a ~31 s cycle.

2. TRIGGER: TEST UNIT READY DURING STREAMING READS

In every stall captured (6 of 6), a TEST UNIT READY was outstanding
when the stalled READ was issued, usually within a millisecond.
Normally a TEST UNIT READY completes in under 1 ms, about once per
second, so it is outstanding only a tiny fraction of the time.

Controlled test, QD4 direct (4 parallel dd, continuous):
- media polling on (default):   stalls within 2-8 s, every run
- polling off, udisks stopped:  600 s, 0 aborts, 1007 MB/s
                                (10 TEST UNIT READY in the capture,
                                vs ~1/s with polling on)
- polling back on (1000 ms):    stalls within seconds again

Other tests with polling off:
- 4 MiB direct reads (8 commands per batch): 300 s, 0 aborts, 907 MB/s
- buffered at default settings (depth 30 for 83% of samples):
  331 s, 1 abort, 745 MB/s. The capture shows a TEST UNIT READY sent
  0.8 ms before the stalled READ, with 29 READs in flight (polling was
  off; I haven't identified the source).

With polling on (the default), the results first pointed at queue
depth:
- QD1, QD3 direct: clean (QD3 for ~7 min in total, ~1 GB/s)
- QD4, QD8 direct, buffered defaults: stall
- buffered with nr_requests=3D4: 600 s clean, 673 MB/s (the queue drains
  to idle ~26% of the time)

Those results fit the TEST UNIT READY trigger: 3 READs plus a TEST UNIT
READY seem to survive, and 4 or more do not. Without a TEST UNIT READY,
depth 4, 8 and 30 all ran fine. So QDEPTH_075 (a cap of 24 here) would
not help, and a depth cap in general only works around the trigger.

3. DEVICE DEATHS AND TAG REUSE AT ABORT

Twice the device died after a stall. It stopped answering SET_ADDRESS
after the port reset ("Device not responding to setup address",
error -71), uas_eh_host_reset_handler failed with err -19, and only a
power cycle recovered it.

=46rom the first capture (usbmon timestamps in us):

  ...662142 S Bo ep4  Command IU tag 1, READ(10) LBA 270714880
                      (NEW command on tag 1; the stalled tag-1 READ
                      from 30 s earlier is still outstanding)
  ...662289 C Bi ep3  Response IU tag 1, code 0x0a OVERLAPPED TAG
                      ATTEMPTED, completing the OLD tag-1 status URB
  ...662448 C Bi ep1  old tag-1 data URB killed (-2), 306 us after the
                      tag was reused
  ...662615 C Bi ep1  new tag-1 data URB unlinked (-104)
  then: tags 3 and 4 stop (tag 4 mid-transfer at 144384 bytes), the
  next timeout and port reset fail, and the device is gone. The
  original stalled command finally failed with cmd_age=3D94s.

The second death followed the same pattern: a stalled READ on tag 3,
the tag reused at the abort ~30.05 s later, OVERLAPPED TAG ATTEMPTED,
then death.

In both deaths, the capture shows a new command issued on the stalled
command's tag before the old command's URBs were killed, with no ABORT
TASK sent. The bridge answered OVERLAPPED TAG ATTEMPTED and then
stopped responding. None of the 5 stalls that recovered showed this.

The following reading of the abort path was done with Claude Opus 5.5
(an AI model) against uas.c at v7.3.8, so please check it:
uas_eh_abort_handler() clears devinfo->cmnd[uas_tag - 1] under
devinfo->lock, drops the lock, and only then usb_kill_urb()s the data
URBs. It doesn't kill the sense URB and sends no task management IU.
uas_queuecommand_lck() takes the lowest free slot, and
devinfo->resetting is only set later in the host reset handler. So the
next command can reuse the aborted tag while the device still has it
active. I can't tell whether the reuse causes the death, or whether the
bridge would have died anyway.

RULED OUT

- Cable: stalls with both a Thunderbolt 4 cable and a plain USB-C
  10 Gbps cable
- Transfer size: max_sectors_kb=3D128 doesn't help
- SG layout / THP: no effect either way
- LPM: the device has no usb3_hardware_lpm_* attributes (never enabled)
- Runtime PM: power/control=3Don, runtime_status=3Dactive
- Thermal: the first stalled READ was issued ~14 s after plug-in, and
  10-minute runs at ~1 GB/s are clean when no TEST UNIT READY is sent

MACOS

Same reader and card on an Apple Silicon Mac, with
IOUSBMassStorageUASDriver confirmed via ioreg: a short raw dd read
(4 MiB transfers) ran at a steady ~730 MB/s with no stalls. That run
was too short to rule out occasional stalls.

With IGNORE_UAS (usb-storage, BOT) there are no stalls. A copy to a
ZFS pool ran at 300-500 MB/s; I didn't measure raw BOT reads.

CONCLUSION

1. Bridge firmware: a TEST UNIT READY arriving while several READ
   streams are active makes the bridge accept one READ and never
   service it. That traffic is legal, so this is a firmware defect.
   I'll report it to ProGrade too, though as it's older hardware I
   don't expect a firmware fix.

2. In both device deaths, the stalled command's tag was reused at the
   abort before its URBs were cancelled and without an ABORT TASK; the
   bridge replied OVERLAPPED TAG ATTEMPTED and then died. This may be
   worth a look in the uas abort path, since a reused tag on a device
   that still has it active could affect other devices too.

Possible mitigations for 11b0:a019:
- keep non-data commands (TEST UNIT READY) from overlapping queued I/O
  on this device, if that's feasible as a quirk
- IGNORE_UAS
- a queue-depth cap of 3, which works around the trigger empirically
  but is less targeted

For now I'm using IGNORE_UAS. With media polling disabled, TEST UNIT
READY still appeared occasionally (10 in a 600 s run), and one preceded
the only stall I saw in a 331 s depth-30 run. I haven't identified what
sent them.

I'm happy to test patches for either issue, and can send the usbmon
captures, the analyzer and the test script. The test and
capture-analysis scripts were written with Claude Opus 5.5.

Thanks,
Andrew=20

--Apple-Mail=_9E3D5369-3E04-43E1-AD63-1ADD1A0E6FA4
Content-Disposition: attachment;
	filename=dmesg-crash-2.txt
Content-Type: text/plain;
	x-unix-mode=0700;
	name="dmesg-crash-2.txt"
Content-Transfer-Encoding: quoted-printable

Dec 10 12:31:20 davincibox kernel: sd 12:0:0:0: [sdr] tag#14 =
uas_eh_abort_handler 0 uas-tag 5 inflight: CMD IN=20
Dec 10 12:31:20 davincibox kernel: sd 12:0:0:0: [sdr] tag#14 CDB: =
Read(10) 28 00 07 74 8c 00 00 04 00 00
Dec 10 12:31:20 davincibox kernel: scsi host12: =
uas_eh_host_reset_handler start
Dec 10 12:31:20 davincibox kernel: usb 2-2: reset SuperSpeed Plus Gen =
2x1 USB device number 36 using xhci_hcd
Dec 10 12:31:20 davincibox kernel: scsi host12: =
uas_eh_host_reset_handler success
Dec 10 12:31:50 davincibox kernel: sd 12:0:0:0: [sdr] tag#13 =
uas_eh_abort_handler 0 uas-tag 3 inflight: CMD IN=20
Dec 10 12:31:50 davincibox kernel: sd 12:0:0:0: [sdr] tag#13 CDB: =
Read(10) 28 00 10 14 54 00 00 04 00 00
Dec 10 12:31:50 davincibox kernel: scsi host12: =
uas_eh_host_reset_handler start
Dec 10 12:31:50 davincibox kernel: usb 2-2: reset SuperSpeed Plus Gen =
2x1 USB device number 36 using xhci_hcd
Dec 10 12:31:50 davincibox kernel: scsi host12: =
uas_eh_host_reset_handler success
Dec 10 12:32:21 davincibox kernel: sd 12:0:0:0: [sdr] tag#18 =
uas_eh_abort_handler 0 uas-tag 3 inflight: CMD IN=20
Dec 10 12:32:21 davincibox kernel: sd 12:0:0:0: [sdr] tag#18 CDB: =
Read(10) 28 00 18 ac 84 00 00 04 00 00
Dec 10 12:32:21 davincibox kernel: sd 12:0:0:0: [sdr] tag#23 response iu =
10 uas-tag 3 inflight: IN=20
Dec 10 12:32:21 davincibox kernel: sd 12:0:0:0: [sdr] tag#23 CDB: =
Read(10) 28 00 03 74 44 00 00 04 00 00
Dec 10 12:32:51 davincibox kernel: sd 12:0:0:0: [sdr] tag#22 =
uas_eh_abort_handler 0 uas-tag 1 inflight: CMD IN=20
Dec 10 12:32:51 davincibox kernel: sd 12:0:0:0: [sdr] tag#22 CDB: =
Read(10) 28 00 11 37 e8 00 00 04 00 00
Dec 10 12:32:51 davincibox kernel: sd 12:0:0:0: [sdr] tag#21 =
uas_eh_abort_handler 0 uas-tag 2 inflight: CMD IN=20
Dec 10 12:32:51 davincibox kernel: sd 12:0:0:0: [sdr] tag#21 CDB: =
Read(10) 28 00 09 bc 04 00 00 04 00 00
Dec 10 12:32:51 davincibox kernel: scsi host12: =
uas_eh_host_reset_handler start
Dec 10 12:32:55 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:32:59 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:32:59 davincibox kernel: usb 2-2: device not accepting address =
36, error -71
Dec 10 12:33:03 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:33:08 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:33:08 davincibox kernel: usb 2-2: device not accepting address =
36, error -71
Dec 10 12:33:12 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:33:16 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:33:16 davincibox kernel: usb 2-2: device not accepting address =
36, error -71
Dec 10 12:33:20 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:33:25 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:33:25 davincibox kernel: usb 2-2: device not accepting address =
36, error -71
Dec 10 12:33:25 davincibox kernel: scsi host12: =
uas_eh_host_reset_handler FAILED err -19
Dec 10 12:33:25 davincibox kernel: sd 12:0:0:0: [sdr] tag#21 FAILED =
Result: hostbyte=3DDID_ERROR driverbyte=3DDRIVER_OK cmd_age=3D64s
Dec 10 12:33:25 davincibox kernel: sd 12:0:0:0: [sdr] tag#21 CDB: =
Read(10) 28 00 09 bc 04 00 00 04 00 00
Dec 10 12:33:25 davincibox kernel: usb 2-2: USB disconnect, device =
number 36
Dec 10 12:33:25 davincibox kernel: I/O error, dev sdr, sector 163316736 =
op 0x0:(READ) flags 0x800 phys_seg 128 prio class 2
Dec 10 12:33:25 davincibox kernel: sd 12:0:0:0: [sdr] tag#22 FAILED =
Result: hostbyte=3DDID_ERROR driverbyte=3DDRIVER_OK cmd_age=3D64s
Dec 10 12:33:25 davincibox kernel: sd 12:0:0:0: [sdr] tag#22 CDB: =
Read(10) 28 00 11 37 e8 00 00 04 00 00
Dec 10 12:33:25 davincibox kernel: I/O error, dev sdr, sector 288876544 =
op 0x0:(READ) flags 0x800 phys_seg 128 prio class 2
Dec 10 12:33:25 davincibox kernel: sd 12:0:0:0: [sdr] tag#18 FAILED =
Result: hostbyte=3DDID_ERROR driverbyte=3DDRIVER_OK cmd_age=3D94s
Dec 10 12:33:25 davincibox kernel: sd 12:0:0:0: [sdr] tag#18 CDB: =
Read(10) 28 00 18 ac 84 00 00 04 00 00
Dec 10 12:33:25 davincibox kernel: I/O error, dev sdr, sector 413959168 =
op 0x0:(READ) flags 0x800 phys_seg 128 prio class 2
Dec 10 12:33:25 davincibox kernel: I/O error, dev sdr, sector 57951232 =
op 0x0:(READ) flags 0x800 phys_seg 128 prio class 2
Dec 10 12:33:29 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:33:33 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:33:33 davincibox kernel: usb 2-2: device not accepting address =
37, error -71
Dec 10 12:33:37 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:33:42 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:33:42 davincibox kernel: usb 2-2: device not accepting address =
38, error -71
Dec 10 12:33:47 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:33:51 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:33:51 davincibox kernel: usb 2-2: device not accepting address =
39, error -71
Dec 10 12:33:55 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:34:00 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:34:00 davincibox kernel: usb 2-2: device not accepting address =
40, error -71
Dec 10 12:34:04 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:34:08 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:34:08 davincibox kernel: usb 2-2: device not accepting address =
41, error -71
Dec 10 12:34:12 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:34:17 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:34:17 davincibox kernel: usb 2-2: device not accepting address =
42, error -71
Dec 10 12:34:22 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:34:26 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:34:26 davincibox kernel: usb 2-2: device not accepting address =
43, error -71
Dec 10 12:34:30 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:34:35 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:34:35 davincibox kernel: usb 2-2: device not accepting address =
44, error -71
Dec 10 12:35:39 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:35:43 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:35:44 davincibox kernel: usb 2-2: device not accepting address =
45, error -71
Dec 10 12:35:48 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:35:52 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:35:52 davincibox kernel: usb 2-2: device not accepting address =
46, error -71
Dec 10 12:35:57 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:36:01 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:36:02 davincibox kernel: usb 2-2: device not accepting address =
47, error -71
Dec 10 12:36:06 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:36:10 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:36:10 davincibox kernel: usb 2-2: device not accepting address =
48, error -71
Dec 10 12:36:40 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:36:44 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:36:44 davincibox kernel: usb 2-2: device not accepting address =
49, error -71
Dec 10 12:36:48 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:36:52 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:36:52 davincibox kernel: usb 2-2: device not accepting address =
50, error -71
Dec 10 12:36:57 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:37:01 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:37:02 davincibox kernel: usb 2-2: device not accepting address =
51, error -71
Dec 10 12:37:06 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:37:10 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:37:10 davincibox kernel: usb 2-2: device not accepting address =
52, error -71
Dec 10 12:37:14 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:37:18 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:37:19 davincibox kernel: usb 2-2: device not accepting address =
53, error -71
Dec 10 12:37:23 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:37:27 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:37:27 davincibox kernel: usb 2-2: device not accepting address =
54, error -71
Dec 10 12:37:32 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:37:36 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:37:37 davincibox kernel: usb 2-2: device not accepting address =
55, error -71
Dec 10 12:37:41 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:37:45 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:37:45 davincibox kernel: usb 2-2: device not accepting address =
56, error -71
Dec 10 12:38:50 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:38:54 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:38:54 davincibox kernel: usb 2-2: device not accepting address =
57, error -71
Dec 10 12:38:58 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:39:02 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:39:02 davincibox kernel: usb 2-2: device not accepting address =
58, error -71
Dec 10 12:39:08 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:39:12 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:39:12 davincibox kernel: usb 2-2: device not accepting address =
59, error -71
Dec 10 12:39:16 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:39:20 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:39:20 davincibox kernel: usb 2-2: device not accepting address =
60, error -71
Dec 10 12:39:50 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:39:54 davincibox kernel: usb 2-2: Device not responding to =
setup address.
Dec 10 12:39:54 davincibox kernel: usb 2-2: device not accepting address =
61, error -71
Dec 10 12:39:58 davincibox kernel: usb 2-2: Device not responding to =
setup address.

--Apple-Mail=_9E3D5369-3E04-43E1-AD63-1ADD1A0E6FA4
Content-Disposition: attachment;
	filename=pg05-abort.txt
Content-Type: text/plain;
	x-unix-mode=0700;
	name="pg05-abort.txt"
Content-Transfer-Encoding: quoted-printable

ffff8ba5dee48780 1996659946 C Bi:2:024:1 0 524288 =3D af1f95c4 9caf4cfe =
69c2b933 b996e49e 1e4e3abe 3d9b97de e7271e7d 7297e2f2
ffff8ba8f57889c0 1996660013 C Bi:2:024:3 0 16 =3D 03000003 00000000 =
00000000 00000000
ffff8ba4367729c0 1996660084 S Bi:2:024:3 -115 112 <
ffff8baa6ffafec0 1996660092 S Bi:2:024:1 -115 524288 <
ffff8baf48e97740 1996660114 S Bo:2:024:4 -115 32 =3D 01000003 00000000 =
00000000 00000000 280008ae f8000004 00000000 00000000
ffff8baf48e97740 1996660133 C Bo:2:024:4 0 32 >
ffff8bab60ab0cc0 1996660465 C Bi:2:024:1 0 524288 =3D 7cf1f8cf f4ecf4d2 =
ccf1e67e 59fdae9f 099f0f2f a7ae3e65 79f0f89f 87b39f8b
ffff8bac2dfba000 1996660505 C Bi:2:024:3 0 16 =3D 03000002 00000000 =
00000000 00000000
ffff8ba7721ecd80 1996660553 S Bi:2:024:3 -115 112 <
ffff8baf9ff67440 1996660560 S Bi:2:024:1 -115 524288 <
ffff8bae546cc180 1996660580 S Bo:2:024:4 -115 32 =3D 01000002 00000000 =
00000000 00000000 28001022 c4000004 00000000 00000000
ffff8bae546cc180 1996660599 C Bo:2:024:4 0 32 >
ffff8bad3cbcfc80 1996660987 C Bi:2:024:1 0 524288 =3D 00000000 00000000 =
00000000 00000000 00000000 00000000 00000000 00000000
ffff8baf48e92240 1996660991 C Bi:2:024:3 0 16 =3D 03000004 00000000 =
00000000 00000000
ffff8ba44e20af00 1996661078 S Bi:2:024:3 -115 112 <
ffff8bad33a4b440 1996661086 S Bi:2:024:1 -115 524288 <
ffff8baffdac8600 1996661104 S Bo:2:024:4 -115 32 =3D 01000004 00000000 =
00000000 00000000 28001796 60000004 00000000 00000000
ffff8baffdac8600 1996661124 C Bo:2:024:4 0 32 >
ffff8baa6ffafec0 1996661502 C Bi:2:024:1 0 524288 =3D 14cb5886 fb08e7c4 =
8d006547 135da930 84d650ca 5d93aac3 bac1cc45 c8c52509
ffff8ba4367729c0 1996661542 C Bi:2:024:3 0 16 =3D 03000003 00000000 =
00000000 00000000
ffff8bad73704480 1996661634 S Bi:2:024:3 -115 112 <
ffff8baab98d1a40 1996661646 S Bi:2:024:1 -115 524288 <
ffff8baaba0c0480 1996661677 S Bo:2:024:4 -115 32 =3D 01000003 00000000 =
00000000 00000000 280008ae fc000004 00000000 00000000
ffff8baaba0c0480 1996661696 C Bo:2:024:4 0 32 >
ffff8baf9ff67440 1996662024 C Bi:2:024:1 0 524288 =3D d611d744 ea64e2a5 =
94ce43ba 58044792 68aad84b 4104f180 05206e3b cc598bb2
ffff8ba7721ecd80 1996662027 C Bi:2:024:3 0 16 =3D 03000002 00000000 =
00000000 00000000
ffff8ba88f19b980 1996662110 S Bi:2:024:3 -115 112 <
ffff8ba88f18ce40 1996662120 S Bi:2:024:1 -115 524288 <
ffff8ba9c3048d80 1996662142 S Bo:2:024:4 -115 32 =3D 01000001 00000000 =
00000000 00000000 28001022 c8000004 00000000 00000000
ffff8ba9c3048d80 1996662162 C Bo:2:024:4 0 32 >
ffff8baaacbe4c00 1996662289 C Bi:2:024:3 0 8 =3D 04000001 0000000a
ffff8ba4367792c0 1996662448 C Bi:2:024:1 -2 0
ffff8ba88f18ce40 1996662615 C Bi:2:024:1 -104 0
ffff8baab98d1a40 2026995393 C Bi:2:024:1 -2 0
ffff8bad33a4b440 2026995834 C Bi:2:024:1 -2 144384 =3D 00000000 00000000 =
00000000 00000000 00000000 00000000 00000000 00000000
ffff8ba88f19b980 2027003369 C Bi:2:024:3 -2 0
ffff8bad73704480 2027003814 C Bi:2:024:3 -2 0
ffff8ba44e20af00 2027004261 C Bi:2:024:3 -2 0
ffff8ba44e20af00 2027006973 S Ci:2:001:0 s a3 00 0000 0002 0004 4 <
ffff8ba44e20af00 2027006990 C Ci:2:001:0 0 4 =3D 03020000
ffff8ba44e20af00 2027006999 S Co:2:001:0 s 23 03 0004 0002 0000 0
ffff8ba44e20af00 2027007013 C Co:2:001:0 0 0
ffff8ba44e20af00 2027069014 S Ci:2:001:0 s a3 00 0002 0002 0008 8 <
ffff8ba44e20af00 2027069037 C Ci:2:001:0 0 8 =3D b1020000 55000000
ffff8baf9ff7e3c0 2027130034 S Ci:2:001:0 s a3 00 0002 0002 0008 8 <
ffff8baf9ff7e3c0 2027130051 C Ci:2:001:0 0 8 =3D f1020000 55000000
ffff8ba3817b66c0 2027136202 C Ii:2:001:1 0:2048 2 =3D 0400
ffff8ba3817b66c0 2027136211 S Ii:2:001:1 -115:2048 2 <
ffff8ba3817b66c0 2027208033 C Ii:2:001:1 0:2048 2 =3D 0400
ffff8ba3817b66c0 2027208040 S Ii:2:001:1 -115:2048 2 <
ffff8baaacbe03c0 2027336025 S Ci:2:001:0 s a3 00 0002 0002 0008 8 <
ffff8baaacbe03c0 2027336041 C Ci:2:001:0 0 8 =3D 03023000 55000000
ffff8baaacbe03c0 2027336048 S Co:2:001:0 s 23 01 0014 0002 0000 0
ffff8baaacbe03c0 2027336056 C Co:2:001:0 0 0
ffff8baaacbe03c0 2027336060 S Co:2:001:0 s 23 01 001d 0002 0000 0
ffff8baaacbe03c0 2027336066 C Co:2:001:0 0 0
ffff8baaacbe03c0 2027336070 S Co:2:001:0 s 23 01 0019 0002 0000 0
ffff8baaacbe03c0 2027336077 C Co:2:001:0 0 0
ffff8baaacbe03c0 2027336080 S Co:2:001:0 s 23 01 0010 0002 0000 0
ffff8baaacbe03c0 2027336088 C Co:2:001:0 0 0
ffff8baaacbe03c0 2027336091 S Ci:2:001:0 s a3 00 0000 0002 0004 4 <
ffff8baaacbe03c0 2027336098 C Ci:2:001:0 0 4 =3D 03020000
ffff8bae169e8840 2035719032 S Co:2:001:0 s 23 03 0005 0302 0000 0
ffff8bae169e8840 2035727209 C Co:2:001:0 0 0
ffff8bae169e8840 2035727220 S Ci:2:001:0 s a3 00 0000 0002 0004 4 <
ffff8bae169e8840 2035727225 C Ci:2:001:0 0 4 =3D 63020000
ffff8bae169e8840 2035727229 S Co:2:001:0 s 23 03 0004 0002 0000 0
ffff8bae169e8840 2035727236 C Co:2:001:0 0 0
ffff8bae169e8840 2035789025 S Ci:2:001:0 s a3 00 0002 0002 0008 8 <
ffff8bae169e8840 2035789042 C Ci:2:001:0 0 8 =3D b1020000 55000000
ffff8ba3817b66c0 2035838457 C Ii:2:001:1 0:2048 2 =3D 0400

--Apple-Mail=_9E3D5369-3E04-43E1-AD63-1ADD1A0E6FA4--
