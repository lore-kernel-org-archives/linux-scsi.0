Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611434;
	b=40MX2pKq/hoPvUlzSGt990WV3u4QdzU4IzhnRPscgKAR0jgt2b4jQlC8FuoRaAVLGCG0
	 KQytGl1kga/h+6/Y11b8DpKStFOO9K/i/ZGwAs7ZAU6XNUFYBDbHZEzfpw8GuCsj3Almq
	 7xEJ/gA5uk2Lt30tfKRlorIW/pFSsEbQBWrigRECMWfrvfcGLUX749ZDAf0zw/nc8jIZE
	 dLxOvf8mZ7bORaj8cMezhiLWxOvmlqHqunaaCV590XlFhX4WJp3Ecf5sW0910Ks9NoHpa
	 v6KCP42Py7joFgfpnjP2Fud3xOMgvG7ilIf/kY58H2rTnPi+cm/BlX4fDloEBJbywog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611434;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gSX9W3+IItzU2Grz+14Uq5gOExogMgkns4J8CRNfPzg=;
	b=uOKNsAKBfrClFvY15QdXijVb8Lmt9GVgg8Ro2thw43uCmthHEXtsmiiGG8ffHb5oFFJ4
	 6sqMg9rJWZSv73C8cJf588mw3+22vOkJYmgo698X012G3/luR7VQ4aScTELVFNsit1QNg
	 EQIGdBts1RelCTaZICq/I8iDKLx+tY4px9wKbQ/8vHZDtSzZHAOhyl+07Gt8QCTRqV02y
	 OuAJbWdDDdqg15G7yo++v5SqVn6+gH7ItuGbtQA3EjxHmASWk7HP8uFAJNNehnZHG+3ls
	 pJ4fiXk92Ul6eOJm0x22X/YoRUTNbjlY2C8jITLgyuNzkpHRi7TJHMat6zzgyef8ixg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxMnndF9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7928C606A31F
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 02:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxMnndF9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD791F00936;
	Mon,  7 Dec 2026 02:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796611434;
	bh=gSX9W3+IItzU2Grz+14Uq5gOExogMgkns4J8CRNfPzg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NxMnndF99j5ELSMBKbmf8Zl3ZBU5+Wbs4mFBIRr8XtDiR3YxdEB5dy+4w20Mn5+28
	 v3U2k0fcG/pQR1doYeUEKQ1ywuVEG9n+/QQWp86u+kyRdzD/KCAgjql8s1jVSuHbkY
	 6OpePw6cJqbVLvWGvcYonooflcvbHuNXJDqgqKyl2tz2XBCI9WLbN631tVgt9qqLak
	 AdqhUaUyV1I4y8K6EOiaXCyoADpcSv6D8qlgmyhdOXFCsd/Kw8F8FG8P6heFmcqVjJ
	 +60uMBP4vg7x+meZtgRTyApeGuIskfaXzZaRFkkSuB4LMgW2Jo85R8H8SN90hzKY95
	 2iHYs9OwuHuiw==
Message-ID: <sashiko-outbox-253135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] scsi: sd: Fix WRITE SAME(10) count truncation
 and defer capacity growth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <edd3dae0547bdb67dceae680c9bcbca11ec95e6a.1796609223.git.chris@chrisdown.name>
References: <cover.1796609223.git.chris@chrisdown.name>
 <edd3dae0547bdb67dceae680c9bcbca11ec95e6a.1796609223.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:43:53 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: sd: zeroing_mode_store() commits stale limits across
  queue freeze
--

commit a4c4de237baaf254d251c32f29df242098b1d8b7
Author: Chris Down <chris@chrisdown.name>

scsi: sd: Fix WRITE SAME(10) count truncation and defer capacity growth

This commit freezes the request queue before updating provisioning_mode,
zeroing_mode, and write same limits in the sysfs stores and
sd_revalidate_disk(), and defers setting a grown disk capacity until after
the limits commit.

> diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
> index c43062feee2c1..2de9757ea1fad 100644
> --- a/drivers/scsi/sd.c
> +++ b/drivers/scsi/sd.c

[ ... ]

> @@ -671,9 +677,15 @@ zeroing_mode_store(struct device *dev, struct device=
_attribute *attr,
>  		return -EINVAL;
>  	}
> =20
> +	/*
> +	 * Write zeroes queued before sd_disable_write_same() cleared
> +	 * max_ws_blocks can be too big for WRITE SAME(10).
> +	 */
> +	memflags =3D blk_mq_freeze_queue(sdkp->disk->queue);
>  	sdkp->zeroing_mode =3D mode;
>  	sd_config_wzeroes_unmap(sdkp, &lim);
> -	err =3D queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
> +	err =3D queue_limits_commit_update(sdkp->disk->queue, &lim);
> +	blk_mq_unfreeze_queue(sdkp->disk->queue, memflags);
>  	if (err)
>  		return err;
>  	return count;

[Severity: Medium]
Can zeroing_mode_store() commit a stale lim snapshot if
sd_disable_write_same() runs before the queue finishes freezing?

queue_limits_start_update() snapshots q->limits and checks
sdkp->max_ws_blocks before blk_mq_freeze_queue() drains in-flight I/O,
while sd_done() calls sd_disable_write_same() without q->limits_lock:

CPU0                                CPU1
zeroing_mode_store()
  lim =3D queue_limits_start_update()
                                    sd_done()
                                      sd_disable_write_same()
                                        sdp->no_write_same =3D 1
                                        sdkp->max_ws_blocks =3D 0
                                        blk_queue_disable_write_zeroes()
  /* max_ws_blocks =3D=3D 0, accepts
   * SD_ZERO_WS10_UNMAP */
  blk_mq_freeze_queue()
  sdkp->zeroing_mode =3D mode
  sd_config_wzeroes_unmap(..., &lim)
  queue_limits_commit_update(..., &lim)  <-- restores stale limits

If max_write_zeroes_sectors was above SD_MAX_WS10_BLOCKS, this allows
SD_ZERO_WS10_UNMAP with an oversized limit and truncates the 16-bit
WRITE SAME(10) block count.

Commit "scsi: sd: Fix truncation of WRITE SAME(10) requests that don't
fit" prevents the truncation, but a stale non-zero max_write_zeroes_sectors
with sdp->no_write_same set still stops blkdev_issue_write_zeroes() from
returning -EOPNOTSUPP, leaving write zeroes failing with -EREMOTEIO.

Refreshing lim from sdkp->disk->queue->limits and checking
sdkp->max_ws_blocks > SD_MAX_WS10_BLOCKS after blk_mq_freeze_queue()
avoids both the check bypass and the stale limit commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796609223.gi=
t.chris@chrisdown.name?part=3D3
