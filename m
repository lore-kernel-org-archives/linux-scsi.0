Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611428;
	b=ZcoghPGUqA2SypVMV/Kbsv5Tqmj6elno0pf04ZNi6cKhPbhgfYVyHVi+LoPsz9ak3J5G
	 fOjoHV5QweYYuZ5bmDVuQEcShf9/nW6JieVVI85k31hwnnXZwJ5LM4hFilZfAPX7fnmqX
	 Ajsg1fPbBRwz3EFu+50JWffTK/KF3oytIIxQhPnzAaay6E1/iRL3GBIDZrvjxyVuvW0tI
	 +HsVMFMLOqU1osId7vGDxmttZ8bKfq+5WkXBNIUZ/tjk+x8aiSiVaCvN/KH6/9lHyseR3
	 HJeRF/WDgyCn8TX89sN8x602G0YmtY8vHk1wZ5uzyqtp9wM2BMn90v2lwzsYjZe+7PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VYn2olMTiQ3CHgJ2EP91WguVLEYNhAdsViO7745OVVg=;
	b=RG62ExbzgLBONu30gL2ZoKaGn9MO7MdnYQQHBBLZULgAYWub4Z2nXd6NW4j1KUtdOlti
	 yseyzBGl+wIQ95p2kMkhw1yEicbARMB9+6l6AyT25PlTw9/mWRZtiSFxC9IP8GT4QyHQh
	 gdEIsfeP5tS6aOwFRhtxchgP+PQeFa4GqXv2k7i7UHbNINsWOxkNScOZD88pKgTzHQB/Z
	 WRZ/3x5ynrlYQhgUBSQv1dvxQ9ZL9J1Pri4XfrNF82ZqHq3K4JilBxj3YBxkjXCIcQa/g
	 m4e7jn+EdtWLVUITVsKKqumLZKIt6nf/jnkB5EilcJJvTfhqm7vEtqlZMKUNj4AEj+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVQWGscb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5CA606A31F
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 02:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVQWGscb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DDAB1F00936;
	Mon,  7 Dec 2026 02:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796611428;
	bh=VYn2olMTiQ3CHgJ2EP91WguVLEYNhAdsViO7745OVVg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fVQWGscbe0hRSwn9Q3WqKLKiU1tejqtqTMNEhaM4KWmhoevsRZf+7W66VA4LeRxyW
	 YXTLEboM477nZosv/J1aVyiuABZQ5NpqC3YnmXr107FkmyAg7ycFCLiXojd/V+6bFz
	 CF6oio0YZHcV65sB0vesiqykAv/rzdbGQFOpMRrOR/LPXPetCXRXSpBVDWjef8zBdK
	 swme3CD4nD0kdz/1CufU+wApbgt1xIaOO663PzDMp7yk54zTxzQDYl2aC5TdaUgyL3
	 Dp1JQHbrz+AqgvtMHL05Em1v1IXPn6T13oG5+GqOJGdVXhwUTCNyfOyMOJhA0/aa0n
	 uVbqCfM9ITLmQ==
Message-ID: <sashiko-outbox-253134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] scsi: sd: Fix stale max_hw_wzeroes_unmap_sectors
 after a mode change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <bf0b160bf12518df4fe4d4f931341155e317259f.1796609223.git.chris@chrisdown.name>
References: <cover.1796609223.git.chris@chrisdown.name>
 <bf0b160bf12518df4fe4d4f931341155e317259f.1796609223.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:43:47 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: sd: zeroing_mode_store() does not restore zeroing_mode
  on commit error
- [Medium] scsi: sd: zeroing_mode_store() snapshots limits before
  freezing queue
--

commit 5e0c9d2c8494ae441b04f9dcd7fb89629d9b30fd
Author: Chris Down <chris@chrisdown.name>

scsi: sd: Fix stale max_hw_wzeroes_unmap_sectors after a mode change

This commit adds a helper to set or clear max_hw_wzeroes_unmap_sectors based
on sdkp->zeroing_mode and updates zeroing_mode_store() to commit the updated
queue limits.

> diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
> index dc45df819c426..13e399631fa86 100644
> --- a/drivers/scsi/sd.c
> +++ b/drivers/scsi/sd.c

[ ... ]

> @@ -630,8 +642,12 @@ zeroing_mode_store(struct device *dev, struct device=
_attribute *attr,
>  	if (mode < 0)
>  		return -EINVAL;
> =20
> +	lim =3D queue_limits_start_update(sdkp->disk->queue);
>  	sdkp->zeroing_mode =3D mode;
> -
> +	sd_config_wzeroes_unmap(sdkp, &lim);
> +	err =3D queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);

[Severity: Medium]
Can snapshotting q->limits before freezing the queue restore stale write
zeroes limits if an in-flight write same command fails while draining?

CPU0                                   CPU1
zeroing_mode_store()
  lim =3D queue_limits_start_update(q)
  queue_limits_commit_update_frozen()
    blk_mq_freeze_queue(q)
                                       sd_done()
                                         sd_disable_write_same()
                                           no_write_same =3D 1
                                           blk_queue_disable_write_zeroes()
    queue_limits_commit_update(q, &lim) <-- restores stale limits

blk_queue_disable_write_zeroes() clears max_write_zeroes_sectors without
holding q->limits_lock, so committing the pre-freeze copy overwrites it back
to a non-zero value while sdp->no_write_same remains set.

Later blkdev_issue_zeroout() calls then keep submitting REQ_OP_WRITE_ZEROES,
which sd_setup_write_zeroes_cmnd() rejects with BLK_STS_TARGET (-EREMOTEIO).
Because bdev_write_zeroes_sectors() is still non-zero, blkdev_issue_zeroout=
()
never falls back to zero-page writes and fails permanently.

Freezing the queue before snapshotting q->limits would avoid committing sta=
le
limits.

> +	if (err)
> +		return err;

[Severity: Medium]
Should sdkp->zeroing_mode be restored (or only updated on success) when
queue_limits_commit_update_frozen() fails?

blk_validate_limits() can return -EINVAL on previously committed limits, for
example on a DIX-capable disk with logical_block_size > PAGE_SIZE where
blk_validate_integrity_limits() raised lim->dma_alignment above PAGE_SIZE on
initial probe.

Leaving sdkp->zeroing_mode updated after returning an error puts it out of
sync with max_hw_wzeroes_unmap_sectors in q->limits, reintroducing the same
mismatch this patch fixes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796609223.gi=
t.chris@chrisdown.name?part=3D1
