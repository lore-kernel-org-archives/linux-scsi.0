Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611632;
	b=AAuGkCrohqttr70XrrWCbF2Ztw/HBLI/trPTrhbnq7o1TErF/r4r0E74glmx6brs/g6m
	 NiYC6jgVAHRm41A/hM74HIhgm4RRSEZOnyoBmRLmFduNjyg5ADxuc5JRqgX7fBtFr5Qhi
	 JEJu13JFHDxLqDoNhjd5J3YF9Z2FCdRR5odagBUMaDiDlvqd5eKmX/uk1/T1heA9Bdema
	 zOTh6Fs0ZHOPKfV2+kQNcBsmy+OLhzSOMfOoeuxe8Qb01gM/GTOmlFRkK4ShydIv3GsZS
	 aNCVhNBsyXwEwfRCoSlfzdap/kBWpBhqqwQgaSbGBpjCoTyztb2rkl8wTtjv12JyQhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZbgakvGxE5YwGuFLlW9Ea8luX0j08vxHXMlmZEVN+cE=;
	b=GZcRCrz/aK97/D7Gp6kAEnkekE40jx4yh4HMi97qIKqaY4DR4jHFzQ5DKUWImNt3khhN
	 io/fBrLjmOIlH/r4j/Z5XdrS7BYXfoaX99JGiabweFe+THbO/MtVOCootQhWudJWV2AwJ
	 6rvvb/nXndtEaEy2UA6jjmgS0awlOioh5pcxpkTWsIy57R5JgFwCUBqNoT3zwmffenI4P
	 XG4x0Urfr0sikP4SeoHqWkqmKE0kzAzv+iCOFyMacHOOTrvAVhRA/sUYbVJoCScga0lP6
	 sTgmnOsIF0+x6wmcv2WBMvhiU+NCBAtD/1c3Axr0SxnBG6ySd3ePSTsByXbwUSg341Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTV14rWm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4409606A31F
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 02:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTV14rWm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6FD1F00936;
	Mon,  7 Dec 2026 02:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796611632;
	bh=ZbgakvGxE5YwGuFLlW9Ea8luX0j08vxHXMlmZEVN+cE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fTV14rWmAhUs0TgI0d0fIBT7m7WHcqe0+EtWAJFonnGdJk4OIGgzu01073PkpiYtH
	 JJKz+9HSOF/6VHKkCoaXUdJmeuWVXmzaiV51xrZW8qfFnuBfiaa9o25zk+XMdRgYhg
	 m9FqsWpI3Ac80NJauCdTLngYQMTmLubQ5bWmP/akY5z8Pp9X7BBQHAOERexJ1uJ7dD
	 gHBx9S8cry12giHeg7ZqPb9aPBp07JgQDNutVLlDl+WjLbtBSH9Ig4sTifveVhc7Hd
	 ALlJn3pXbi2cj3NKpjTCtqK20yBvxB6T4QsZuZRm3YVbCCQn6s4M//ibqpVez0B9mK
	 EvI79K7Xz6KoA==
Message-ID: <sashiko-outbox-253136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] scsi: sd: Don't use WRITE SAME(10) on devices
 requiring 64-bit addressing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <f682ea7c8e3da2665b4d2e8d84d43fe6e05fa136.1796609223.git.chris@chrisdown.name>
References: <cover.1796609223.git.chris@chrisdown.name>
 <f682ea7c8e3da2665b4d2e8d84d43fe6e05fa136.1796609223.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:47:11 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] scsi: sd: zeroing_mode_store() races with
  sd_disable_write_same() on limits
- [Medium] scsi: sd: negative shift in sd_can_use_ws10() when
  sdp->sector_size is 0
- [Low] scsi: sd: undefined negative shift in sd_can_use_ws10() during
  sd_probe()
--

commit d91607e940cb786478fd4da55509a2852e600a66
Author: Chris Down <chris@chrisdown.name>

scsi: sd: Don't use WRITE SAME(10) on devices requiring 64-bit addressing

This commit prevents sd from selecting WRITE SAME(10) modes for discard and
write zeroes on disks larger than 2^32 logical blocks, and refuses them via
sysfs.  It also caps max_ws_blocks at 0xffff in writesame_10_unmap mode and
updates max_ws_blocks under the queue limits lock in
max_write_same_blocks_store().

> diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
> index 13e399631fa86..c43062feee2c1 100644
> --- a/drivers/scsi/sd.c
> +++ b/drivers/scsi/sd.c
> @@ -146,6 +146,22 @@ static void sd_large_pool_destroy(void)
>  	mutex_unlock(&sd_mutex_lock);
>  }
> =20
> +/* WRITE SAME(10) only has a 32-bit LBA field. */
> +static bool sd_can_use_ws10(struct scsi_disk *sdkp)
> +{
> +	sector_t max_blocks =3D (sector_t)U32_MAX + 1;
> +
> +	if (sdkp->capacity > max_blocks)
> +		return false;
> +
> +	/*
> +	 * sdkp->capacity is zero while a removable disk has no medium, but
> +	 * the gendisk keeps its old capacity until the next revalidate.
> +	 */
> +	return get_capacity(sdkp->disk) <=3D
> +	       logical_to_sectors(sdkp->device, max_blocks);
> +}

[Severity: Low]
Can logical_to_sectors() perform an undefined negative shift here when
sdp->sector_size is still 0?

scsi_alloc_sdev() leaves sdev->sector_size zero-initialized, and sd_probe()
calls device_add(&sdkp->disk_dev) before setting sdp->sector_size =3D 512.
If a sysfs write to provisioning_mode or zeroing_mode runs in that window,
sdkp->capacity is 0 so sd_can_use_ws10() evaluates ilog2(0) - 9 (-10)
inside logical_to_sectors(), triggering a CONFIG_UBSAN_SHIFT warning.

Returning early when get_capacity(sdkp->disk) is 0, or initializing
sdp->sector_size before device_add(&sdkp->disk_dev), would avoid this.

[ ... ]

> @@ -602,6 +618,11 @@ provisioning_mode_store(struct device *dev, struct d=
evice_attribute *attr,
>  		return -EINVAL;
> =20
>  	lim =3D queue_limits_start_update(sdkp->disk->queue);
> +	if ((mode =3D=3D SD_LBP_WS10 || mode =3D=3D SD_LBP_ZERO) &&
> +	    !sd_can_use_ws10(sdkp)) {
> +		queue_limits_cancel_update(sdkp->disk->queue);
> +		return -EINVAL;
> +	}
>  	sd_config_discard(sdkp, &lim, mode);

[Severity: Medium]
Can a sysfs write to provisioning_mode race with sd_probe() and hit
undefined behavior in sd_can_use_ws10() before sdp->sector_size is set?

CPU0                                CPU1
sd_probe()
  device_add(&sdkp->disk_dev)
                                    provisioning_mode_store()
                                      sd_can_use_ws10()
                                        logical_to_sectors() <-- shift by -=
10
  sdp->sector_size =3D 512;

device_add(&sdkp->disk_dev) publishes the sysfs attributes and emits
KOBJ_ADD before sd_probe() sets sdp->sector_size =3D 512.

If userspace writes writesame_10 during that window, logical_to_sectors()
computes blocks << (ilog2(0) - 9).  This triggers a UBSAN
shift-out-of-bounds splat (or traps under CONFIG_UBSAN_TRAP /
panic_on_warn) and relies on undefined ilog2(0) behavior.

[ ... ]

> @@ -643,6 +664,13 @@ zeroing_mode_store(struct device *dev, struct device=
_attribute *attr,
>  		return -EINVAL;
> =20
>  	lim =3D queue_limits_start_update(sdkp->disk->queue);
> +	if (mode =3D=3D SD_ZERO_WS10_UNMAP &&
> +	    (!sd_can_use_ws10(sdkp) ||
> +	     sdkp->max_ws_blocks > SD_MAX_WS10_BLOCKS)) {
> +		queue_limits_cancel_update(sdkp->disk->queue);
> +		return -EINVAL;
> +	}
> +
>  	sdkp->zeroing_mode =3D mode;
>  	sd_config_wzeroes_unmap(sdkp, &lim);
>  	err =3D queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);

[Severity: Medium]
Could a concurrent sd_disable_write_same() bypass the max_ws_blocks check
and leave stale write-zeroes limits committed?

CPU0                                CPU1
zeroing_mode_store()
  lim =3D queue_limits_start_update()
                                    sd_done()
                                      sd_disable_write_same()
                                        no_write_same =3D 1
                                        max_ws_blocks =3D 0
                                        blk_queue_disable_write_zeroes()
  max_ws_blocks > SD_MAX_WS10_BLOCKS
    (false: 0 <=3D 0xffff)
  zeroing_mode =3D SD_ZERO_WS10_UNMAP
  sd_config_wzeroes_unmap(sdkp, &lim)
  queue_limits_commit_update_frozen()
    <-- restores stale > 0xffff limit

sd_disable_write_same() runs from sd_done() without q->limits_lock, so it
can zero sdkp->max_ws_blocks and q->limits after lim is snapshotted.  The
check then sees max_ws_blocks =3D=3D 0 and commits the stale > 0xffff-block
max_write_zeroes_sectors back to the queue.

In this commit, that allows oversized REQ_OP_WRITE_ZEROES requests to
truncate nr_blocks to 16 bits in sd_setup_write_same10_cmnd().

Commit "scsi: sd: Fix truncation of WRITE SAME(10) requests that don't
fit" later prevents silent truncation by returning BLK_STS_TARGET, but the
restored non-zero limit still breaks blkdev_issue_zeroout() fallback so
REQ_NOUNMAP and oversized write-zeroes requests fail with -EREMOTEIO.

Validating lim.max_write_zeroes_sectors and checking sdp->no_write_same
after freezing the queue (with a fresh limits snapshot) would close the
race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796609223.gi=
t.chris@chrisdown.name?part=3D2
