Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640308;
	b=4t7BfoLi4mNqdWSlau7sb5ZlmPjhTf4Zim0782a6c+0WDtY4M80gbx4OsDIOkn4Qck+l
	 tdYW2w1j+a/coP6m8mZMwWttFbLF8JuNf6u9ROxOGT0hqexxwFkY4PcmgX7/jUb1AGUpm
	 gzpN4gA6SFO4e64k3p/EO4WrFn9VeNK6bYC/xE7nzXPzKYAiKUrJxzAz689lcORRp/J/G
	 KrkCi4UqdKuWVgSrac4SoDML+25C08NpeFgjpQKa7qE86EL9kSrEbk/SblUAOD8LO21kM
	 V04X7GL49n70w9V/eA+RIV73lSv1WdWzElB4OmmS8jOhafHso+ClulwX8z6/DNb3syw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EIk+45/U2MU91H6Uv6eDYwjDjiImAj7gY6UDDxVyBqo=;
	b=h93xrUhPLIFGa4bfg4i5mt+AUO2hWbg4AzZhV/eSws9+Yc/0Q+EfdqVyWb/cjBHvEV0v
	 R/KQlsI0MiMfFUqzKgAtVbFPyPxskkyn7XS81HesjsMq9j3JpYX8ibwl9nJ1L3KzHFxno
	 rDaqTCjKb8FcoYOwY1fGpiSgPHhD5L/9CztVo3fjOWqjPmnxUBsyygM65skfjYGxXSKzr
	 g36RJ/5UjW/ALRZrR2IqfhH3yIiG8/HF8uAL21UkXPnnOmkZTyse2wSecTW9FyY6k8fgA
	 Nz5ELkxwnDySZHTCNx3z8lsDeDP8sRDbTuHPJlRXqFcovhlzepHkOWwS6ZP01+tbE6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcmFperh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BE4606A31F
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 14:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcmFperh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9C421F000D9;
	Wed, 30 Dec 2026 14:18:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640308;
	bh=EIk+45/U2MU91H6Uv6eDYwjDjiImAj7gY6UDDxVyBqo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VcmFperhKLiIfM3k+W6X0Y2sSf3JbyZfZNG9TdPtz1ZV3fwi+usqOJK2TuvDRxI38
	 A2/CxtLhCGdD2vgEdtenZ+KlVYdP1fqdJcGr9zJSnqjiI36IkbYS3iBRf7YAifwJBw
	 SNo3NT7C5NdwzEPaHpwTVWm6EvuocyOpKaXoGfOn7z2SdAfEd1VuNXmPMm3t8GuUk4
	 GAECl0+B+4IFQ0eET0fqpDDjjJskRiOnNbFMacy6gjIcjtC7Q1Jzg8Q1vnW0L5QYLy
	 c1xHikUofRc3WxoJMf2VgGqHdEM5PcvMA6UvJnSyGf74AA1pS0hSnP8ZIBrqXDFNug
	 TakIbNJDa/vgw==
Message-ID: <sashiko-outbox-292920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: st: validate EOM sense residual against transfer
 blocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Li" <junlin_0118@163.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261230140348.2653192-1-junlin_0118@163.com>
References: <20261230140348.2653192-1-junlin_0118@163.com>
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
Date: Wed, 30 Dec 2026 14:18:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: st: gating SENSE_EOM on uremainder64 drops ST_EOM_ERROR
  and -EIO
--

commit 4a79faae4bf8e519050a2780975185f4b0046e09
Author: Junlin Li <junlin_0118@163.com>

scsi: st: validate EOM sense residual against transfer blocks

This commit adds a cmdstatp->uremainder64 <=3D blks check to the SENSE_EOM
handling condition in st_write() so out-of-range EOM residuals fall
through to the generic error path.

> diff --git a/drivers/scsi/st.c b/drivers/scsi/st.c
> index e9d41e3cc2dd3..018ef7b43e194 100644
> --- a/drivers/scsi/st.c
> +++ b/drivers/scsi/st.c
> @@ -1825,7 +1825,10 @@ st_write(struct file *filp, const char __user *buf=
, size_t count, loff_t * ppos)
>  			struct st_cmdstatus *cmdstatp =3D &STp->buffer->cmdstat;
> =20
>  			DEBC_printk(STp, "Error on write:\n");
> -			if (cmdstatp->have_sense && (cmdstatp->flags & SENSE_EOM)) {
> +			if (cmdstatp->have_sense &&
> +			    (cmdstatp->flags & SENSE_EOM) &&
> +			    (!cmdstatp->remainder_valid ||
> +			     cmdstatp->uremainder64 <=3D blks)) {
>  				scode =3D cmdstatp->sense_hdr.sense_key;
>  				if (cmdstatp->remainder_valid)
>  					undone =3D (int)cmdstatp->uremainder64;

[Severity: Medium]
Can gating the outer SENSE_EOM check on uremainder64 <=3D blks drop
ST_EOM_ERROR latching and silently lose deferred EOM write errors?

On a drive-buffered tape, a large write can succeed into drive RAM while
the trailing chunk of a multi-chunk write receives a deferred SENSE_EOM
error whose uremainder64 refers to the earlier write and exceeds blks.

Falling into the generic else branch skips setting STps->eof to
ST_EOM_ERROR, so MTIOCGET stops reporting GMT_EOT and subsequent
st_write() calls do not return -EIO.

In that multi-chunk case, the else branch also adds do_count back to
count, so the exit path overwrites retval =3D -EIO with positive
total - count:

drivers/scsi/st.c:st_write() {
    ...
	if (retval || retry_eot) {
		if (count < total)
			retval =3D total - count;
		goto out;
	}
    ...
}

Because the drive clears the one-shot deferred error once reported and
ST_EOM_ERROR is not latched, neither the current write nor later writes
report -EIO.

Similarly, if a fixed-block retry_eot write returns SENSE_EOM with
uremainder64 > blks, the else branch discards STp->buffer while leaving
STps->eof at ST_EOM_OK instead of ST_EOM_ERROR, letting the next
st_write() continue after losing previously acknowledged data.

Should uremainder64 > blks be checked inside the SENSE_EOM block and
routed to the ST_EOM_ERROR / -EIO path instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230140348.2653=
192-1-junlin_0118@163.com?part=3D1
