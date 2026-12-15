Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326380;
	b=lnAI8O7U7/r67OgI8zZxvYgO2ewMVkIyr4UL8LLxt4nNVNdChYpIv2w+fLpN2G7uArS+
	 L63AKbQfHmRFF1Gxp2MtK64MBkQobNM9nLRuZ+PQMM+K8Zxy8LmS+WCwWGp20QnLCp3XX
	 pixV92RQ5GR1gw/zNmA4xHoNSsB0ZGoRFTX2W1D019QsAZNkqV7WjhB4yWz/gaTDedhk+
	 li1VWHqNokHuSRpTPGyXSbihOKBbWZaXF5G8hzIC/AT4IdRkYK5009VPgBIRhlD/iDatC
	 T1eqmE1ys/6TYUumJbJYHN6+TmCTcBhnppTKgn5ebaziZ/swpY1FNkktLQQARhxI0Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326380;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qj3kxyZUySldSBMtFyCC7oEFs18AGlii+rpjtfaHkQ8=;
	b=2AxNHDB69F/JvgvgorZnToOBkwCfnk5ydOBD1dPSse+zpJE46UkApTMufTDVlKS/JTqW
	 N42jmpdGB0AN1BGK1u+yEmf826QZ5t9KA4buPRd23UsKcUO1kYiG9bia2fT4WqGIMg2tZ
	 TUgIViTIpTZeOKIXQhn/o+mtY8fSBN4M6Wx/aypV56bsJqrHDGxP+5vZyCIiO7KZQQECe
	 xTgo/5Th6hpMJfKsXhnu3ZnhFGX7hJY9FGQ3dD1ebbNUEXfQvgkBfDx94c1CmAdM34As9
	 jLd8qaEQbNoNMjEwbJWdU7pe+wWgPRcbCfEK5m4tDxBekUkDdHDs5LtKdcwwbrJ7Q1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uIt3gXdx;
	arc=none smtp.remote-ip=95.215.58.73
Received: from mta1.migadu.com (out-73.mta1.migadu.com [95.215.58.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AE2606A31D
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 09:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38AE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uIt3gXdx
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kN877HocXDUCEEd9zDGHPvOPVhtdU8tAOff2YcRp0LA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797326378; v=1; x=1797931178;
 b=uIt3gXdxvZapKz4e64hJJgMt/6YXKfBksd6n/PU9KCsKJWKG3rRDNj4k/jBBFeNgm/R3eq3a
 2iF4GEFQlgCCb4KqjQGSme85wOFT85/aTNIcOXjZQ7SWtoldHhmbvX2mRogPs3nU717QfUUisET
 Tq9F2iAASy0wpFO6vUqsaD1I=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 030b4137388a7f91;
	Tue, 15 Dec 2026 09:19:38 +0000
X-Mizu-Trace-ID: 030b4137388a7f91
X-Migadu-Flow: FLOW_OUT
Message-ID: <efe9b37d-144a-4433-8ec5-02af1885e74b@linux.dev>
Date: Tue, 15 Dec 2026 09:19:37 +0000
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
Subject: Re: Hang in blkcg_init_disk()
To: Bart Van Assche <bvanassche@acm.org>,
 "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
 linux-block@vger.kernel.org, tom.leiming@gmail.com
References: <fb203299-8103-4b81-8703-9ea8a1287a54@linux.dev>
 <e09097a3-e5b8-4045-891f-fef6872d756d@acm.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <e09097a3-e5b8-4045-891f-fef6872d756d@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/26 17:49, Bart Van Assche wrote:

+ Ming

> On 12/14/26 12:42 AM, John Garry wrote:
>> I'll continue to check, but if anyone has any ideas (then let me know).
> The opinion from an LLM about this issue is available below. The
> patches and the reproducer that the LLM came up with have been attached
> to this email. I have not tried to verify the LLM output.
> 
> If the output of the LLM is valid, how about converting the reproducer
> into a blktests test?
> 

I find it odd that it suggests that CONFIG_DM_MULTIPATH exposes the 
issue, as I would not expect the clean scsi_debug disk to be a member of 
an DM array.

But I can check further when I get a chance.

Thanks,
John

> 
> -----------------------------------------------------------------------
> 
> The hang is caused by the unbounded wait_var_event() added to
> blkcg_init_disk() by commit 3dbaacf6ab68 ("blk-cgroup: wait for blkcg
> cleanup before initializing new disk"), combined with the fact that
> blkcg state is stored on struct request_queue while blkcg_exit_disk()
> only runs in disk_release() (since commit 1059699f87eb, "block: move
> blkcg initialization/destroy into disk allocation/release handler").
> 
> For sd (and sr), struct scsi_device keeps sdp->request_queue alive
> across unbind and bind, and sd_probe() reuses that queue via
> blk_mq_alloc_disk_for_queue() -> __alloc_disk_node() ->
> blkcg_init_disk().
> 
> When sd/unbind runs, sd_remove() calls del_gendisk() and put_disk().
> If anything still holds a reference to the old gendisk (e.g., an open
> fd on /dev/sda or a partition, or a kernel holder such as dm-multipath,
> which opens the backing bdev with hops = NULL in open_table_device()
> and links bd_holder_dir), put_disk() does not drop the refcount to 0,
> so disk_release() -> blkcg_exit_disk() -> blkg_destroy_all() does not
> run. As a result, q->root_blkg stays non-NULL and the old root_blkg
> entry remains in blkcg_root.blkg_tree at slot q->id.
> 
> When sd/bind then runs sd_probe() -> blkcg_init_disk():
> 
> - On v7.0 (before 3dbaacf6ab68), blkg_create() calls
>    radix_tree_insert() for q->id and fails with -EEXIST.
>    __alloc_disk_node() turns that into NULL, so sd_probe() fails with
>    -ENOMEM.
> 
> - On v7.3 and v7.4-rc6 (after 3dbaacf6ab68), blkcg_init_disk() blocks
>    in:
> 
>        wait_var_event(&q->root_blkg, !READ_ONCE(q->root_blkg));
> 
>    while holding device_lock(&sdp->sdev_gendev), and hangs indefinitely
>    until the old gendisk reference is released.
> 
> Testing v7.4-rc6 built with your defconfig diff in QEMU:
> - With nothing holding /dev/sda open (including after I/O from a
>    non-root cgroup v2), sd/unbind runs disk_release() synchronously and
>    sd/bind succeeds immediately.
> - With /dev/sda held open across sd/unbind, sd/bind reproduces the
>    exact hung-task stack trace in blkcg_init_disk(), and unblocks as
>    soon as the opener closes /dev/sda.
> 
> As for why this happens with your defconfig diff and not vanilla
> x86_64_defconfig: vanilla x86_64_defconfig already enables
> CONFIG_BLK_CGROUP and CONFIG_BLK_DEV_DM, but does not enable
> CONFIG_DM_MULTIPATH (or CONFIG_SCSI_DH / CONFIG_TARGET_CORE). If your
> VM runs multipathd (or another service that claims scsi_debug /dev/sda
> via DM or TCM), dm-multipath will claim /dev/sda only with your
> defconfig and keep the old gendisk pinned across sd/unbind. Checking
> lsblk / dmsetup ls / lsof /dev/sda before unbind should confirm what is
> holding the disk open.
> 
> The underlying block-layer issue is that commit 3dbaacf6ab68 assumes
> disk_release() always completes shortly after del_gendisk(), which is
> not true whenever an opener or holder keeps the old gendisk alive.
> Because bio_associate_blkg_from_css() unconditionally dereferences
> bdev_get_queue(bio->bi_bdev)->root_blkg on any open (even dead) bdev,
> blkcg_exit_disk() cannot simply move to del_gendisk() without further
> changes. (Similarly, disk_release() unconditionally clears
> disk->queue->disk = NULL, which would also race with a rebound disk if
> blkcg_init_disk() didn't wait.) Either blkcg lifetime needs to be
> decoupled from gendisk release (or moved entirely onto gendisk with a
> per-disk key instead of q->root_blkg / q->id), or rebind should fail
> instead of sleeping uninterruptibly in blkcg_init_disk().
> 
> -----------------------------------------------------------------------

