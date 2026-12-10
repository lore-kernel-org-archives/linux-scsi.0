Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909450;
	b=JikmEj/aMA8kUbr6VWlbn5WCJvyJPTxsilAkFRHF0QRf3D/a/0EqYTjqRbfvnzxoTzNv
	 MHmW0BRxtqnyh9B/DMoYP1G6d02fUwu1HLYqypc0fXoQYHEQdAlPlIKQdIxwY+FjV1mlf
	 EaLOS5PhEM+6oK1X9qNZO2pWDxG1iZcri/aiH5OhMDFxDWm0eeycQeJkWr78oIXSIJKkg
	 JKhpEkLjhwewZtowjIYvzbSGzKpoOsETS6rvR3v/cV1oMhyxizDUoTnS+R5CixG5ZXLJu
	 XFUHclRc9u8fA7uIzZY3WKimC7MC6pHgbgmqwOCuCmVhywDQpQLEfUDo8aIC7tRzp5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q/ZG9qWIwuViPKwQcllYGclGOxyZn5FRzQYnLiVY4oE=;
	b=Zp30H37IddTWV31r8l3AFeMtoGqbitLIfTfpjuZbl1VrexMBUKaxv5BwR3yqK5Qjj3L1
	 MhrJzgvchztJIt/dWvQpE32XhHr3GRfvU+3OT+nK/GjbWr0K/nsIM7iOFRMAsJzlILJ5C
	 NoSOZg9QjkVrJqiAsWv35l9s8lp/0S7pxsvdnRyPMjkacJito+dJw1k0OtcLA1vHptWF3
	 R3D1cfShYN0wyggywJ9XmbJy2AUSDEpDNxCMiSFkOKleNy4K7P1a1prZE0yIxFE3N1yjo
	 wTzBoiqESwRDtpjml+WChANbTSOZt/G9ohNffGweXCOlVQCPnLbOqUlzqsJlIqXCCKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKoylf2f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C47D606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 13:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKoylf2f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06A8F1F00936;
	Thu, 10 Dec 2026 13:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909450;
	bh=Q/ZG9qWIwuViPKwQcllYGclGOxyZn5FRzQYnLiVY4oE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LKoylf2fe0iegrt54sdiaGBovD5lwu/5JOEmBL1+gSTczBfDtJDfMqIj9Gs1TuaD/
	 ChPUhlaCZxzHRMd6Ps0bMC5NnNSibH2l0wqNcjOHbevg5/FPvHbOWnXtYRxcGYrOu/
	 UotZT9wWpqRYy0QrwgVPYs4GAhZdv0iXkFCEoAPojRDnBF0SliJIlYKB0njUEFfQYS
	 YYdQ/bbtKVABVugdb9plTnQEBsg9Zm79w+KWqluDNIwfTgC80ilMdg+pQ7HujP2xDY
	 I6Wf/kggPvFd46wjncYkn5yYRNimXbZX9GtnMBhrE0p2x9S6WWy/23wVZWUjp/BdIQ
	 0PR11oYxYmeLw==
Message-ID: <sashiko-outbox-261161@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/12] scsi: scsi_debug: Mark COMPARE AND WRITE as a
 write access
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261210131226.2354828-2-lee@kernel.org>
References: <20261210131226.2354828-1-lee@kernel.org>
 <20261210131226.2354828-2-lee@kernel.org>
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
Date: Thu, 10 Dec 2026 13:30:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: scsi_debug: resp_comp_write() allocates and locks
  before CDB checks
- [Medium] scsi: scsi_debug: resp_comp_write() opens ZBC zone before
  compare check
--

commit b36008d2f9ccfa5a505e5a44c6dac1cc68e856a2
Author: Lee Jones <lee@kernel.org>

scsi: scsi_debug: Mark COMPARE AND WRITE as a write access

This commit moves check_device_access_params() under sdeb_meta_write_lock()
in resp_comp_write() with write set to true, and advances the ZBC write
pointer with zbc_inc_wp() after a successful write.

> diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
> index 8fe37cc0be4ed..7920de867b0ab 100644
> --- a/drivers/scsi/scsi_debug.c
> +++ b/drivers/scsi/scsi_debug.c
> @@ -5759,9 +5759,6 @@ static int resp_comp_write(struct scsi_cmnd *scp,
>  	    (cmd[1] & 0xe0) =3D=3D 0)
>  		sdev_printk(KERN_ERR, scp->device, "Unprotected WR "
>  			    "to DIF device\n");
> -	ret =3D check_device_access_params(scp, lba, num, false);
> -	if (ret)
> -		return ret;
>  	dnum =3D 2 * num;
>  	arr =3D kcalloc(lb_size, dnum, GFP_ATOMIC);
>  	if (NULL =3D=3D arr) {

[Severity: Medium]
Should the capacity and write-protect checks still run before kcalloc() and
do_dout_fetch()?

With check_device_access_params() moved below the allocation and under
sdeb_meta_write_lock(), an out-of-range or write-protected command allocates
and zeroes up to 2 MiB with GFP_ATOMIC, copies the scatter-gather buffer,
and takes the store-wide metadata write lock before failing.

This also changes error precedence: an allocation failure or a
do_dout_fetch() error now returns INSUFFICIENT_RESOURCES or DID_ERROR
instead of LOGICAL_BLOCK_ADDRESS_OUT_OF_RANGE or LU_SOFTWARE_WRITE_PROTECTE=
D.
Keeping the lockless capacity and sdebug_wp checks before kcalloc() avoids
both the wasted work and the changed error codes.

> @@ -5779,6 +5776,9 @@ static int resp_comp_write(struct scsi_cmnd *scp,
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
Can calling check_device_access_params() before comp_write_worker() leave a
ZBC zone implicitly open on miscompare?

On a zoned device, check_device_access_params() -> check_zbc_access_params()
calls zbc_open_zone() for a ZC1_EMPTY or ZC4_CLOSED sequential zone, which
can also evict another implicitly open zone when max_open is reached.

If comp_write_worker() then fails with MISCOMPARE, no blocks are written but
the zone stays in ZC2_IMPLICIT_OPEN.  A later finish-zone command with ALL=
=3D1
then matches ZC2_IMPLICIT_OPEN in zbc_finish_zone() and marks the empty zone
as ZC5_FULL instead of skipping it.

Validating the ZBC parameters before the compare while deferring
zbc_open_zone() until the compare succeeds would avoid mutating zone state
on miscompare.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210131226.2354=
828-1-lee@kernel.org?part=3D1
