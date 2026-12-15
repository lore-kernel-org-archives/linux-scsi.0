Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354871;
	b=obPQoqc6/VVjnynC9qIF3uFMEgiiXESF26YVTXVXKrwLgQrUxkQ6TPY0lauiKv6EUsjz
	 TLNddSq2rQOCMKLRn4U+wJDO/rSbY0JXZWNUQ6quuAFMvtOf1cyMYzYw7Sdy6nlDIHYgL
	 PfdXBCKkHruCYwBR1WPxoxspctxABVVCWgw90WpAg7Q77UjrjajlNi1f0lMtWnhXbwPPb
	 49TFtIvzuk1seRjNw3Rw2cQ7yTmLjt4Zj0S+7T45s5GkHASVlMb/AVm+KuHSmsLRcIMY/
	 Bu50VIjUgZM0wfKmW3r+qUbdikeLbv4jkbAGpMhs2v02olW4MtLugMZmpicU7v3HHtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YZpG+ARKZxH68uH4s7bRCAwM/UM1hWqzqFAPrAbxtOU=;
	b=m0vid2BJjnDNGqWmie1kw3sBP62rbUKj41bWcSFfHsh6/CXC65piN7VoIoMaOi6lj2g1
	 PWKuNJQNxbIBQ7ehQcVDaBccicloJYWCyJhgmPrVHmaM85lcVW7JlKZIRWgHwH2vs7qBk
	 vYXHKghI/mGypyvZcXau3JrXbVVT8kjMgy9w5fvjo6Rvhtpgka4nEnEEo9VIHivcK+vFh
	 STHslqJVRVo5IfYNu91ePd9UvWmXPNQaxmRCopVLK/aqbpUn7AdR9q39USkfo2LaEq47y
	 WLGpQIsbX4MlSzQWVNfxJBgh/RWgi6lNz7fwXySN20t8Qx0ylw00jg7/nlJsIYgS0nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=L6IDLwSV;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432D8606A31D;
	Tue, 15 Dec 2026 17:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=L6IDLwSV
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jpkDk4yzQz1XLX6n;
	Tue, 15 Dec 2026 17:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797354868; x=1799946869; bh=YZpG+ARKZxH68uH4s7bRCAwM
	/UM1hWqzqFAPrAbxtOU=; b=L6IDLwSVyISNrx5whvnDvy2AtN7iA0Z0QDq5PScP
	Llh10uaoRhk4biX4dB/Qg9NmYPiVfPnMhQEnjbJTL4DOAE5quO8W65UGDtL4jBpD
	Yof1dvcYuhbm7t6fSEtWlh0c/4h0qCzKOOj8aua1fvo9j1XWfMGsje3DoCcQcdAc
	JatdJgVdYIKvzqpxh+ss7f5LtvF1EkTEWQ+FZevo5xS2myS+e42Rt9ZkcuV9Xy3H
	H6rceHtjQ3i/U7K82wkvKNCOIHclc0O3XmGrMttdyjVpGuaNoYZiwaaE6yaik2Pj
	WoHk+dQrs6zxWR71SQchIR2IwjlhfGMHazrrGrA7ulyZKg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id FOC-5cLeERgz; Tue, 15 Dec 2026 17:14:28 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:e96a:9afb:b8db:9c4a] (unknown [104.135.182.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jpkDh32WFz1XMYJj;
	Tue, 15 Dec 2026 17:14:28 +0000 (UTC)
Message-ID: <b9e36321-72f7-459a-bf86-b84beaef0b1c@acm.org>
Date: Tue, 15 Dec 2026 09:14:27 -0800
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
To: Ming Lei <tom.leiming@gmail.com>, John Garry <john.garry@linux.dev>
Cc: "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
 linux-block@vger.kernel.org
References: <fb203299-8103-4b81-8703-9ea8a1287a54@linux.dev>
 <e09097a3-e5b8-4045-891f-fef6872d756d@acm.org>
 <efe9b37d-144a-4433-8ec5-02af1885e74b@linux.dev>
 <ayErajUFlZxcgFU2@fedora-laptop>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <ayErajUFlZxcgFU2@fedora-laptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 3:58 AM, Ming Lei wrote:
 > The fix could be to stop using queue in del_gendisk() for the old disk.

Hi Ming,

Hmm ... I think that detaching single-owner queue state in del_gendisk()
is needed for shared-queue fields like q->disk (along with guarding
q->blk_trace and rejecting GD_DEAD bios), which the first patch in the
attached series does. However, trying to stop queue use for
blkcg/blk-throttle in del_gendisk() alone runs into several issues if
blkcg state stays on request_queue:

1. Calling blkcg_exit_disk() in del_gendisk() breaks post-del_gendisk()
    bio_associate_blkg() callers. An open fd or holder across unbind can
    still allocate bios via bio_init()/bio_reset() (e.g., from
    bdev_release() -> sync_blockdev(), blkdev_fsync() ->
    blkdev_issue_flush(), blkdev_direct_IO(), or page-cache writeback)
    before submit_bio() or GD_DEAD checks run:
    - For root-cgroup bios, bio_associate_blkg_from_css() unconditionally
      calls blkg_get(root_blkg), which dereferences NULL if del_gendisk()
      cleared q->root_blkg.
    - For non-root cgroups, blkg_create() checks blk_queue_dying(q),
      which remains false for shared-queue (!GD_OWNS_QUEUE) disks after
      __blk_mark_disk_dead(), allowing stale blkgs to be recreated or
      bios from the dead disk to associate with the newly bound disk's
      root_blkg.
    - Skipping association when GD_DEAD is set is also tricky because
      downstream paths (blk_cgroup_bio_start(), blk_throtl_bio(),
      bio_blkcg_css(), bio_clone_blkg_association()) assume bio->bi_blkg
      is non-NULL.

2. Asynchronous blkg_free_workfn() outlives del_gendisk(). Since commit
    f1c006f1c685 ("blk-cgroup: synchronize pd_free_fn() from
    blkg_free_workfn() and blkcg_deactivate_policy()"), blkg_destroy_all()
    leaves killed blkgs on blkg_list until after RCU grace periods and
    blkg_free_workfn() finish (which is why commit 8b8ace080319 had to
    move INIT_LIST_HEAD(&q->blkg_list) into blk_alloc_queue()). If a new
    disk binds while the old disk's blkgs are still on q->blkg_list,
    blkcg_activate_policy() skips hlist_unhashed entries while other
    walkers do not (for example, bfq_end_wr_async() ->
    bfq_end_wr_async_queues() dereferences blkg_to_bfqg(blkg) without a
    NULL check). Similarly, q->td can collide across overlapping disk
    lifetimes unless moved to struct gendisk.

3. More broadly, a dead disk cannot fully drop disk->queue /
    bdev->bd_queue in del_gendisk() while an opener remains:
    bdev_get_queue() is locklessly assumed to be non-NULL across
    limit/ioctl/bio helpers, and bdev_release() -> sd_release() can still
    issue scsi_set_medium_removal() through sdev->request_queue.

Moving the per-disk blkcg and throtl_data fields onto struct gendisk
with a per-disk blkcg_id (as anticipated in commit 1059699f87eb: "Long
term, we can move blkcg into gendisk completely") avoids these issues by
keeping overlapping gendisk instances isolated until disk_release() /
bdev_free_inode() completes.

Thanks,

Bart.
