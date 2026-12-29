Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522143;
	b=yKN5JFC/oZ1uiX2n/qcLxWFjr+70WrDxU9djhRTfM9l37Zwj8FoD5HS+K/hs+3Kfj0cw
	 VXu0Orrnkyoca4cCsVS3G+9EeT3tzH7oU9U2K+FfmVpJgk/4kuHH0j2ReSGl41JyEIBcl
	 fraBXeD4h67T8bkglsg40ySerA+9PuYB8ygiXTuV+fTmPGjkF9K5TUkYX1DVGrdVot1Lg
	 JahlL+3eyPZY6I9wQDr0b5e3JfKXXtxt9NtE2qh+bh+yhKhZZn3WjrAWs9W1RJvkSxr26
	 QFjXUG0Cu/SPitucLuKn+oajhtKpOwPDKtYgmMdc8i5QqwdPDpfGLFD+gPoyTHGCQPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522143;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZUC8BW4FlxuIFXVb73eIn6Gv4vWlbSRG5nHzx1Itnf0=;
	b=xkJHsQAD5Hx7ioTqFWVdK4Smnql5eQ//wwg13zL08Dvb+xrSRvgVMF+q/+nAXYY3wFZx
	 A0xg8miMdbpWrBcEKax3DrE5AGrdbVkm2XG7oJj3gkKvR8D0jZC9SnMM/XdYQrWk5qv3s
	 2ngaRmEm7Dn5J/WjdZWt6b8Rlt8SXz27kspF35kYSBAVMl8DkzRsgv+xwp2hBEUwKq6Ts
	 Ea1S864JjZPjW/9LZ226T82WN95e7F2BBFfaEPJyZSdTj9l3ekodVJjSuiQBzUJ7qLDmw
	 QfDO4zgoeOnC3FC8K0L8b53G9Pig4Im0KkeXRtjdByvHrmgHCLIwF0yqafT+1vrKq4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsDY9pAf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AF0606A31F
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 05:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsDY9pAf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EBF31F000D9;
	Tue, 29 Dec 2026 05:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798522143;
	bh=ZUC8BW4FlxuIFXVb73eIn6Gv4vWlbSRG5nHzx1Itnf0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EsDY9pAfjHEQ94YNPGAZyLFjERSNzq3gjpicNQqU2R4g8t6L7hYv+aSi/4kgX0dbI
	 pA4ot3NlgBUTZvxTmKhm9g+KqK1uhJWFf81pjnmcVNOjuSxTmh4ne4Co5qWuQI8kCA
	 KBETpw/YCSK0wEfiVWz40IIqyEXWmJbdk4KRNhRIMtcuzHZDC7AghgzCcjeUxtDi8N
	 NHYzsFcM2YTGhdwjWAHRTkVMu9TPTKJh6c+u6RNzMtJ3rPEQ+tj9KXdojcBLmyfqDM
	 cC9/4tnFOyvhQXwO3nc7miTukyjk0Mgn0Z5Ek7fnE2pRYNStfDSnA0b45rKCDwkzjx
	 fFfjxKVDPiMnQ==
Message-ID: <sashiko-outbox-291180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] scsi: sd: serialize sd_revalidate_disk()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damien Le Moal" <dlemoal@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261229051702.297405-4-dlemoal@kernel.org>
References: <20261229051702.297405-1-dlemoal@kernel.org>
 <20261229051702.297405-4-dlemoal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 05:29:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] scsi: sd: unlocked read of sdkp->capacity before revalidate_lock
- [Low] scsi: sd: missing mutex_destroy() on sd_probe() early error
  paths
--

commit 88cfb53cd1fccf20cf998f2a95dcfecabee827d9
Author: Damien Le Moal <dlemoal@kernel.org>

scsi: sd: serialize sd_revalidate_disk()

This commit adds a revalidate_lock mutex to struct scsi_disk and acquires it
in sd_revalidate_disk() to serialize concurrent disk revalidations.

> diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
> index 83a0e091c043b..061c094a43ae0 100644
> --- a/drivers/scsi/sd.c
> +++ b/drivers/scsi/sd.c

[ ... ]

> @@ -3850,6 +3851,8 @@ static void sd_revalidate_disk(struct gendisk *disk)
>  	unsigned int dev_max;
>  	int err;
> =20
> +	mutex_lock(&sdkp->revalidate_lock);
> +
>  	SCSI_LOG_HLQUEUE(3, sd_printk(KERN_INFO, sdkp,
>  				      "sd_revalidate_disk\n"));

[Severity: Low]
Should old_capacity be read from sdkp->capacity after acquiring
sdkp->revalidate_lock?

old_capacity is initialized from sdkp->capacity in the declarations above
mutex_lock(&sdkp->revalidate_lock).  If another caller updates
sdkp->capacity under the lock, a concurrent caller races on sdkp->capacity
and passes a stale value to sd_print_capacity().

Besides the unlocked 64-bit read, that stale snapshot can cause duplicate or
suppressed capacity change log messages.

[ ... ]

> @@ -4579,6 +4582,8 @@ static int sd_probe(struct scsi_device *sdp)
>  	if (!sdkp)
>  		goto out;
> =20
> +	mutex_init(&sdkp->revalidate_lock);
> +
>  	gd =3D blk_mq_alloc_disk_for_queue(sdp->request_queue,
>  					 &sd_bio_compl_lkclass);
>  	if (!gd)

[Severity: Low]
Does the early error path in sd_probe() miss mutex_destroy() on
sdkp->revalidate_lock?

If blk_mq_alloc_disk_for_queue() fails before device_initialize(), sd_probe=
()
jumps to out_free and frees sdkp directly without running
scsi_disk_release().  Adding mutex_destroy(&sdkp->revalidate_lock) at
out_free keeps the mutex lifecycle symmetric under CONFIG_DEBUG_MUTEXES.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229051702.2974=
05-2-dlemoal@kernel.org?part=3D3
