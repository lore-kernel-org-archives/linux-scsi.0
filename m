Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580101;
	b=YTPsJAj7wHjltvqHheXGaMJnRl9wYUldXreeki0QJbonFFxj1AmREcI192w3rJXB2i0t
	 PhGd6tHCm9hvTzznjFF2k3LH9slhllDOioTahj+BN54Yr8HLbavf9Z4czODeK30NnaULg
	 bCvPQum/sl5EufY0q6CuZ6SRV0QiWnvT9Gjtyazr2154IcPSoeDgjEABN5DqEFzohpqIf
	 LfrLW60hiYe1CKbnjcWcqG//4nTvNl528llrS5hqG9q4PwashUuFjdYQFSykRhPdcv0jT
	 z1MwyQTV8ZtXsDpTJcwxnt2d/H7D621fAKnLR85Qr9Xu+aRgq59rEOuJLNMHSfgGNfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580101;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=feo/szvbtNsyouQllFrdWY4PErvIR9xY7LcbofLQPoE=;
	b=jm4WjT0dYtdQrpenO6gjNKIqvMtjbHa0lZ50jaZ99pyDcYjbEtVee287jbxOSLoMC00V
	 MFIV08A8NC20E4DXw5GUnDFEpqlxH4OiGdiV0zdM/imANWmg13SmCbgKOHekx2J/t/ezH
	 rx+a+aePD8hlvxwAs4qql1ylOEwzcKp3pvcIuXLbWxbECCGMhJecZRjlKPwLEZMk7W7ch
	 ZVh7UCYRbzJ8IGu88tVISKyiaVhDTMCfv0OI7DoHqv+ETDZuW12mgZ1v0VEZI1dvwf8hG
	 y5w0K8Boo2y2PBejGtMJQ4hIe0M36Wk7Q/gbei17VxluMNfiMyLJGGyQWKhRWkHzV6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TxeXTrWa;
	arc=none smtp.remote-ip=91.218.175.1
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB45606A31F
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 18:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB45606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TxeXTrWa
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YpjyXjoX7NdosF8DnAbSeNY3AyHD2Hgcl9H/r1PFZGU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796580098; v=1; x=1797184898;
 b=TxeXTrWa3wSQY87p8Q7Q57omNOo56PtGatiUwwgtE5pPHbS3TfURadyakmerqRqmJh5usnAF
 Dqi4S6ntRarVGEP7Nx5DG++cm1pfR1iDfgOzOiuFPv/XXeSkIguyshM6XhX8FiIddvVt78LBIrQ
 K/ga+QieczGodMJ843yLqmCQ=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id f2197fcbb3a6ffc6;
	Sun, 06 Dec 2026 18:01:38 +0000
X-Mizu-Trace-ID: f2197fcbb3a6ffc6
X-Migadu-Flow: FLOW_OUT
Message-ID: <6806ade7-3135-43fa-9958-07406ea39e2b@linux.dev>
Date: Sun, 6 Dec 2026 18:01:33 +0000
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
Subject: Re: [PATCH v9 09/29] libmultipath: Add support for block device IOCTL
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-10-john.garry@linux.dev>
 <sashiko-outbox-204063@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204063@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 21:09, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] libmultipath: deadlock in mpath_bdev_ioctl() holding SRCU lock
>    across ioctl
> --
> 
> commit df75a2df3968a2931d7f98024b2fce55905a7703
> Author: John Garry <john.garry@linux.dev>
> 
> libmultipath: Add support for block device IOCTL
> 
> This commit adds mpath_bdev_ioctl() and wires up .ioctl and .compat_ioctl
> in mpath_ops to forward block device ioctls to an active path's gendisk.
> 
>> diff --git a/lib/multipath.c b/lib/multipath.c
>> index ae5a73d570b33..d59d7ba81087f 100644
>> --- a/lib/multipath.c
>> +++ b/lib/multipath.c
>> @@ -455,11 +455,53 @@ static void mpath_bdev_release(struct gendisk *disk)
>>   	mpath_put_head(mpath_head);
>>   }
>>   
>> +static int mpath_bdev_ioctl(struct block_device *bdev, blk_mode_t mode,
>> +		    unsigned int cmd, unsigned long arg)
>> +{
>> +	struct gendisk *disk = bdev->bd_disk;
>> +	struct mpath_head *mpath_head = mpath_gendisk_to_head(disk);
>> +	struct mpath_device *mpath_device;
>> +	int srcu_idx, err;
>> +
>> +	/*
>> +	 * This check is duplicated from sd_ioctl() as we don't pass the
>> +	 * partition bdev to fops->ioctl. That is not yet possible as the
>> +	 * per-path disk is hidden and, as such, does not have partitions
>> +	 * scanned.
>> +	 */
>> +	if (bdev_is_partition(bdev) && !capable(CAP_SYS_RAWIO))
>> +		return -ENOIOCTLCMD;
>> +
>> +	srcu_idx = srcu_read_lock(&mpath_head->srcu);
>> +	mpath_device = mpath_find_path(mpath_head);
>> +	if (!mpath_device) {
>> +		err = -EWOULDBLOCK;
>> +		goto out_unlock;
>> +	}
>> +
>> +	if (!mpath_device->disk->fops->ioctl) {
>> +		err = -ENOTTY;
>> +		goto out_unlock;
>> +	}
>> +
>> +	err = mpath_device->disk->fops->ioctl(
>> +			mpath_device->disk->part0, mode, cmd, arg);
>> +out_unlock:
>> +	srcu_read_unlock(&mpath_head->srcu, srcu_idx);
>> +	return err;
>> +}
> 
> [Severity: High]
> Can holding mpath_head->srcu across fops->ioctl() self-deadlock when the
> underlying ioctl synchronously blocks or removes the path?
> 
> For example, when fops->ioctl() dispatches to sd_ioctl() -> scsi_ioctl(), a
> host reset ioctl (SG_SCSI_RESET) on ib_srp or a host rescan ioctl on
> pqi/hpsa can synchronously block or remove the SCSI device in the same
> task:
> 
> mpath_bdev_ioctl()
>    srcu_read_lock(&mpath_head->srcu)
>    sd_ioctl()
>      scsi_ioctl()
>        scsi_ioctl_reset()
>          ...
>            srp_reset_host()
>              srp_reconnect_rport()
>                scsi_block_targets()
>                  ...
>                    scsi_device_block()
>                      scsi_mpath_dev_clear_path()
>                        mpath_synchronize()
>                          synchronize_srcu(&mpath_head->srcu)  <-- deadlocks
> 
> Waiting for the mpath_head->srcu grace period while the same task holds
> srcu_read_lock(&mpath_head->srcu) hangs the caller in uninterruptible sleep
> and blocks subsequent path removals and state transitions on mpath_head.

So previously I was getting report of a deadlock if a device is removed 
(in the ioctl context), and this should not happen in the SCSI ioctl. 
Indeed NVMe does deal with this by dropping the SRCU read lock in 
certain paths - see nvme_ns_head_ctrl_ioctl().

I am going to have to check further viability of report above, and maybe 
we need to handle like NVMe does, but similar handling is pretty messy 
in libmultipath/SCSI case.

> 

