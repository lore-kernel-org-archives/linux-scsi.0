Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642352;
	b=J7X29fC0YVWTkcFx7FYdn65if2IUYL4j2vXzQ86th8cb/kvIazRWsExFMLqCt/NkBTb8
	 b2XKyQ4R0OcefFBTXx7gg5H/vBI8mJ82h46kLvQYD4a2fC+r2m7ORQoHMGr0n/so8PUMy
	 JicjTo5UVVRhlnVJFHhEZd98vmhflr3umcdAWPH9gR0b0Qf22CeFKdHFhRccK7gaJ3VUs
	 /lBIZEKTU5n/CQ8gpQpxFCPMW7FKGE5vNCY2RTATf+5Avgg4KO9p/Nu7JleuYc7nenEXE
	 3RaAdbaG+CXkLjWi5l/ajkl9DkfNKZuCqxF73ahbi2j57kNfdSHksFzDN89MeCM7ZYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642352;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NeBOc/onQjOqBt/O+2lQ7i/V2YsAn8COQxsPb/uGYWM=;
	b=rRPRH/mZhfVZsMErWMz9MjTaCcLnpyMlo6TVBsPjgPuj1eUKhF6rfbgg774b8MYfmqvN
	 RvTnMMPThb7Jsiz1B7O4yDxlBfRt3Uu6XQ4nLMbsnniagKAseOzbYMmopHxc7xPMVSUES
	 ZPtd5Pke372ydaUtWShS6HYyCWvhECfQlDsoPWmKcVut/BJ/Q59hIbokmqx+R2EGLSZV5
	 Tcbyotto1nqK3pZ0qrrqDoqWk0RVOJGcRO6DOWTOll5VcVCH/CTcrT9TmjpfbFPlXZWih
	 eoTSY1EXYLH/GiTp4DjhhUVfTHKoWVR3Uy3+hjSnIN3tFEv+YlJRteNQnSjGoUAdNHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgA+iWm2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC9E606A31D
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 11:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgA+iWm2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3985F1F0093B;
	Mon,  7 Dec 2026 11:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642352;
	bh=NeBOc/onQjOqBt/O+2lQ7i/V2YsAn8COQxsPb/uGYWM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mgA+iWm2GYmgTQwIrCXB3wZ/W5civU+8idPShhxg8EZCluFEu5IPdMxdtqU/keuso
	 INMRWUJ6iWL4o3D1kbwH550GSv/7Goo0qPNC6adRPjwVaINJEjs2lhjA7lQls1K01I
	 NLm1PTG4dgs5h5jeSpQx5EC7K7IMF//1rexwnqRkv+KuvUzUz6r1UPwxC21oB/wmws
	 cyoI6zmDIAfnXqmfUoxBHmmP7VbWBei095s/WXoo1skFL3NUg6c/D7mgWtliO//A6b
	 ztJlM7AmDVYs8nbXmGX0unMiIo5fCJoDKL0nIVkSO3oTubMGwSwkdkvArbZORX0m7u
	 VykBVH86zp8tg==
Message-ID: <sashiko-outbox-253882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/10] scsi: scsi_debug: Mark COMPARE AND WRITE as a
 write access
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261207105742.2643076-2-lee@kernel.org>
References: <20261207105742.2643076-1-lee@kernel.org>
 <20261207105742.2643076-2-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:19:11 +0000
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
- [Medium] scsi: scsi_debug: resp_comp_write() opens ZBC zone before
  compare succeeds
- [Low] scsi: scsi_debug: resp_comp_write() validates access after alloc
  and fetch
--

commit 45e927327e3a454f439fae569b2a3467b6f1da3c
Author: Lee Jones <lee@kernel.org>

scsi: scsi_debug: Mark COMPARE AND WRITE as a write access

This commit moves check_device_access_params() in resp_comp_write() under
sdeb_meta_write_lock(), passes true for the write parameter, and advances
the ZBC write pointer with zbc_inc_wp() after a successful write.

> diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
> index a7d1ee41cce49..b3e063a8c3f12 100644
> --- a/drivers/scsi/scsi_debug.c
> +++ b/drivers/scsi/scsi_debug.c
> @@ -5725,9 +5725,6 @@ static int resp_comp_write(struct scsi_cmnd *scp,
>  	    (cmd[1] & 0xe0) =3D=3D 0)
>  		sdev_printk(KERN_ERR, scp->device, "Unprotected WR "
>  			    "to DIF device\n");
> -	ret =3D check_device_access_params(scp, lba, num, false);
> -	if (ret)
> -		return ret;
>  	dnum =3D 2 * num;
>  	arr =3D kcalloc(lb_size, dnum, GFP_ATOMIC);
>  	if (NULL =3D=3D arr) {

[Severity: Low]
Does moving check_device_access_params() after kcalloc(), do_dout_fetch(),
and sdeb_meta_write_lock() regress overhead and error precedence on
rejected commands?

An out-of-range LBA or a request to a write-protected device now allocates
and zeroes up to 2 MiB with GFP_ATOMIC, copies the data-out scatterlist,
and takes the exclusive metadata write lock before failing.

It also changes error precedence: if kcalloc() fails or do_dout_fetch()
returns -1, resp_comp_write() returns INSUFFICIENT_RESOURCES or DID_ERROR
instead of the range or write-protect sense code.

Only check_zbc_access_params() requires sdeb_meta_write_lock(), so the
capacity and sdebug_wp checks could still run before allocating arr.

> @@ -5745,6 +5742,9 @@ static int resp_comp_write(struct scsi_cmnd *scp,
>  			    dnum * lb_size, ret);
> =20
>  	sdeb_meta_write_lock(sip);
> +	retval =3D check_device_access_params(scp, lba, num, true);
> +	if (retval)
> +		goto cleanup_meta_unlock;
>  	sdeb_data_write_lock(sip);
>  	if (!comp_write_worker(sip, lba, num, arr, false)) {
>  		mk_sense_buffer(scp, MISCOMPARE,

[Severity: Medium]
Can check_device_access_params(..., true) leave a ZBC sequential zone
implicitly open when comp_write_worker() fails with MISCOMPARE?

For a ZC1_EMPTY or ZC4_CLOSED sequential zone, check_zbc_access_params()
calls zbc_open_zone(devip, zsp, false) immediately, moving the zone to
ZC2_IMPLICIT_OPEN and possibly evicting another implicitly open zone to
ZC4_CLOSED when max_open is reached.

If comp_write_worker() then returns false on a data mismatch, no blocks
are written and the zone state change is never rolled back.  A later
zbc_finish_all() -> zbc_finish_zone(devip, zsp, false) will then mark the
unwritten empty zone ZC5_FULL instead of skipping it.

Splitting ZBC write validation from zbc_open_zone() so the zone is only
opened after the compare succeeds would avoid mutating zone state on
MISCOMPARE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207105742.2643=
076-1-lee@kernel.org?part=3D1
