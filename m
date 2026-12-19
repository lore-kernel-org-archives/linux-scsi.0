Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669141;
	b=oGZmxIxgaoh2/yjNZwmdpa8ANNvL38ho6Y2QFaZqDbxreJNQP2IbMOORrEvPVULEyCIv
	 NAY5kFuCl/StVIGQyH5nwUECBf+iT6XfEfogLmaes7+L5TKDrKqtwhft8W7BtofGq75Cl
	 9hjunHqqlbfPw7Auv4WKp+q6AbSukGqHi4YygvZlcOmtWvuxaER6BfK3am+JnJxQAhAfe
	 OMSSaINu8VzMBT3ntR6kPRqc94jerHC21ebJh8B4C89hcmqbRw5DDNlQimb7GTjKVBjJh
	 rvaWoEpTqJFhLyeSgQjHgXnxK4fbzYwGjd0uuuYnS1f0yf79f86qItiAjvILAiDzQKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669141;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KzaC5wxDGyZRwE+4C22StdBNDm1LPEdTzoII7HnyBAc=;
	b=weK7IpAMJYJOXiEDhkuoCqMUozPEiQJ7kXHtv+aSmzEeGI5t7tp+n5EgqO/ydeytT+Fi
	 NdPQQgAe2JB7iqp38+ItsCEfyMrZXZ50AlNoRIrnJYRXsQUJLLgq+GMlBVvDB6tF/g7cR
	 ldPbdvGuMn4/1yOYCQcQMlNJVdsU6/G6+eiHdcOs0v9QOyX+zUk1a1tMTbgSQ6udvaYT3
	 ole7a7rgmM20zBxdnxdgWuGma5W+VdwAxPpyMBiSZO9oeGuu3d9IxXN4X8Q7gXlHaJGIA
	 KlZ3VAXA+hhNrFFXhKxtgEbLE6+DGOLD3KUf9GFf8lRinbG0HS1UgtpOKpK9qCvcdpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYtW2POh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EE9606A32F;
	Sat, 19 Dec 2026 08:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYtW2POh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A7151F000D9;
	Sat, 19 Dec 2026 08:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797669140;
	bh=KzaC5wxDGyZRwE+4C22StdBNDm1LPEdTzoII7HnyBAc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TYtW2POhZm6vrxUd1sf9n6ijcE8G1hVKZ9EsGNP1og9KUIgmsGXLVnAMw4z7AinSQ
	 VjFBADUogkqBGyIVD4tXik300tF+vnDNBGGaP83TO06OAYKmmupXWsr6YufmFlIw/s
	 GXINXvMHpJ6+v6s2wMzBabJjpPFMQGYxrdtguErJO7NikOnI37eFJ1Z+2Om6aQO0Dv
	 8AheZRWmwRNMJm51r5zjVSZjY4zbz9TC3EdOrlWxdflrFNFhhUjP5uOLmvvcssDeHp
	 U1i8SXKw0wS00NiAfmRR0QUO54SH+V1EpRKC4Kj7bvwMbMaXRhrC7/hUNpncK1XJWf
	 pQark3qDS7jfA==
Message-ID: <284d48a3-bbc5-413d-8f10-f0bf3fa1e637@kernel.org>
Date: Sat, 19 Dec 2026 17:32:17 +0900
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ata: libata: move ATA_FLAG_SAS_HOST out of
 driver-reserved bits
To: Frank Vladmir MacBride III <frankvmacbride@gmail.com>,
 Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org, John Garry <john.garry@linux.dev>,
 Jason Yan <yanaijie@huawei.com>, Mikael Pettersson <mikpelinux@gmail.com>,
 Tejun Heo <tj@kernel.org>, stable@vger.kernel.org
References: <20261219034111.2047470-1-frankvmacbride@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261219034111.2047470-1-frankvmacbride@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/19/26 12:41, Frank Vladmir MacBride III wrote:
> Bits 24 to 31 of ap->flags are reserved for flags that are private to
> the low-level drivers, but ATA_FLAG_SAS_HOST, which marks the ports
> that libsas creates, is defined as bit 24. Three drivers use that bit
> for a flag of their own:
> 
>   sata_sil24    SIL24_FLAG_PCIX_IRQ_WOC  SiI3124 in PCI-X mode
>   sata_promise  PDC_FLAG_GEN_II          second generation controllers
>   sata_svw      K2_FLAG_SATA_8_PORTS     8-port controllers
> 
> libata therefore treats the ports of these controllers as SAS ports:

libata therefore treats the ports of these controllers as SAS ports instead of
regular ATA ports.

See below.

> 
>  - ata_scsi_port_error_handler() does not queue ap->hotplug_task, so a
>    device that is attached after the port has been probed gets no SCSI
>    device, and a device that is detached is not removed.
> 
>  - ata_tport_add() registers the port with ata_port_sas_type, which has
>    no power management operations.
> 
>  - ata_scsi_qc_new() takes the qc tag from the budget token of the SCSI
>    command instead of the tag of its request.
> 
> The last point breaks sata_sil24 with a port multiplier. A budget token
> is unique per SCSI device only, while the tag selects the qc in
> ap->qcmd[] and the command slot of the controller, and both of these
> belong to the port. When two devices behind the multiplier have
> commands outstanding, the second command can be given the tag of the
> first. ata_qc_reinit() then wipes a qc that is in flight, and
> sil24_qc_prep() rewrites the PRB and the SGEs of a command slot that
> the controller is still executing. sata_promise and sata_svw have a
> queue depth of 1, so both values are always 0 there and only the first
> two points apply to them.
> 
> On a Mac Pro 5,1 with two SiI3124 controllers in PCI-X mode and SiI3726
> port multipliers with five disks each, the disks cannot be used. With
> v7.4-rc7, reading from the five disks of one multiplier at the same
> time gives (excerpt):
> 
>   ata11.03: exception Emask 0x2 SAct 0x100d602 SErr 0x0 action 0x6 frozen
>   ata11.03: irq_stat 0x00060002, ran out of SGEs while reading
>   ata11.03: failed command: READ FPDMA QUEUED
>   ata11: controller in dubious state, performing PORT_RST
>   WARNING: drivers/ata/libata-eh.c:4113 at ata_eh_finish+0xf8/0x110, CPU#10: scsi_eh_11/1895
>   sd 11:2:0:0: [sdh] tag#13 FAILED Result: hostbyte=DID_TIME_OUT driverbyte=DRIVER_OK cmd_age=34s
>   I/O error, dev sdh, sector 2511544704 op 0x0:(READ) flags 0x800 phys_seg 64 prio class 2
>   WARNING: drivers/ata/libata-core.c:5299 at ata_qc_issue+0x34c/0x3a0, CPU#10: kworker/10:1H/684
>   DMAR: [DMA Write NO_PASID] Request device [0000:08:00.0] fault addr 0xffb40000 [fault reason 0x05] PTE Write access is not set
> 
> A trace of ata_qc_issue and ata_qc_complete_* shows the first command
> that is issued with a tag which another device of the port still holds
> 88 ms after the reads start, and 57 such commands before the port stops
> making progress. Most reads fail or never return, and three completed
> without an error with wrong data. A disk that is powered on after the
> driver has been loaded is identified by libata, but no SCSI device is
> created for it. With a distribution kernel (Ubuntu 6.8.0-155) the same
> failure starts during boot, as soon as the disks have been attached.
> 
> With this patch on the same machine and kernel, two runs issued 166,280
> commands to the SiI3124 ports, with five disks on one port and, in the
> second run, ten disks on two ports. All 31 tags were in use and no tag
> was held by two devices at once. No read failed or returned other data
> than in a reference run, there was no warning and no DMAR fault, and
> powering an enclosure on and off added and removed its five disks.
> 
> ATA_FLAG_SAS_HOST was added as bit 25 by commit 5067c0469c64 ("ata: Add
> a new flag to destinguish sas controller"), where it already shared a
> bit with PDC_FLAG_SATA_PATA and K2_FLAG_NO_ATAPI_DMA, and it became
> bit 24 in merge commit a1480a166dd5 ("Merge branch 'for-4.1' of
> git://git.kernel.org/pub/scm/linux/kernel/git/tj/libata"). At that time
> it only selected the tag allocator, and both allocators handed out tags
> that were unique per port. The hotplug check was added by commit
> 6f54120e17e3 ("ata: do not schedule hot plug if it is a sas host"), the
> port type by commit 75e2bd5f1ede ("ata: libata-core: Do not register PM
> operations for SAS ports") and the budget token by commit 4f1a22ee7b57
> ("libata: Improve ATA queued command allocation"), which is where the
> tag collisions start.
> 
> Move ATA_FLAG_SAS_HOST to bit 3, which has been unused since commit
> 3696df309971 ("libata: remove ATA_FLAG_MMIO"), and leave the driver
> flags where they are. libsas sets the flag and libata tests it by name
> only, so nothing changes for SAS ports.

Move this paragraph up to where I commented "see below" and drop all the above
AI slope, please. We do not need a full white paper as a commit message to
explain the issue and the simple fix.

-- 
Damien Le Moal
Western Digital Research
