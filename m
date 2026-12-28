Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440459;
	b=4L0zOfGxLGJ+0DOjJmvFWcE/FeergD3dSzjPSlg1MJ+VglUZCHTDRFI65W077r6xmhm9
	 OBVOqmQu8tfCWC/YklKF2rYHJ7KKOxMqoAUJ5SI2xzTLL/kaV4e2fGpZrJvpFdLxW4DjN
	 27IRqGGnHSHEKhbRS+SZcRk7Ge2MCqH9J+pu5Hjiq5sHr6MI7o5F8JyX2Uv0wB+6okWcU
	 n5ZzpaBRAzvK2MPbsWE2Pw6jBjZHHH4Tl5rQizPccAL8LYgYFYJqsmAaW0Zs0elNgMGcg
	 hRkLG1iyJY/btZeS4lE0NZd8NZ5uMUusvBB7GW4Piz82bXMHUtQKtUB48e5Resjmkog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440459;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cChP6HGRrxr4JxZlWRE+x/PlW9PdQBTW9+Shhep0fvY=;
	b=wa2EaraF1mWPnkflLtL628rTZCSoowCPnLH5fDxYA6cRTZ++BvhkLwC8icJekkHRSrEH
	 yHGofpAbDupExFW2x2/ZVi99Q7lt45TqFuWtJh138c/8fk3+yRyycklYMYy5yAky05hDQ
	 KoAqHEueehrFY9VwQy65XGOVKsLc3EqXtp8/zRt6UzfLF2X6fXxhafZcKGR0ykI8yIG5c
	 MuNe2H4DpJ/JoMOhTm9zmynSAGcFGY4MH0/C+c/Af+L/280BaYJGRcYs9/Rmil14JEEIN
	 EYOO9Cv8Eym/frUdhG9z9qVneAjZ+XwshtNIsnBtxs7StqwrgXjggQ2pztU74TXPRPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DZTw/fpN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F258606A31F
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 06:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZTw/fpN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 013461F000D9;
	Mon, 28 Dec 2026 06:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798440459;
	bh=cChP6HGRrxr4JxZlWRE+x/PlW9PdQBTW9+Shhep0fvY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DZTw/fpNq9Ee3qfbeTiimJGAs9Y32F7LsZQgHFW+bl9UulUQ+gblKOanLbefdxYdA
	 iHvwddKBcviN6vp0BZB4e4sRCVOUE7qtgHIcUC4LrwsOpThlNNu+ETKEOVkKSqIP1u
	 ngnkWkkREUgCRs21YlkGBSvUZ6ozDtjJ3kT1BtvF9q8sbI9QajSkXkp4Zgb1OlC8/3
	 yG7/9P338i7TNDQZbTLxwLONriZTSbAcDuXIXa+aVv+W62LPwX2vnM2KOXJvBww+yk
	 2LwOK7uphGeIhd/nOF1nQVS+1K0Sze9daTaP/txzC0we8p2j/ZtfRBvfwdNirYprfO
	 mf2CFhw+mUzGA==
Message-ID: <sashiko-outbox-290071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] scsi: sd_zbc: always revalidate zones if depop
 support changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damien Le Moal" <dlemoal@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261228063608.168096-2-dlemoal@kernel.org>
References: <20261228063608.168096-1-dlemoal@kernel.org>
 <20261228063608.168096-2-dlemoal@kernel.org>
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
Date: Mon, 28 Dec 2026 06:47:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: sd_zbc: blk_revalidate_disk_zones() never updates
  nr_storage_elements
- [Medium] scsi: sd_zbc: unsynchronized zone_info access races with
  rescan and se_ops
--

commit 7828ed76e9de4b2d74e7d460dac14d4e8e119cba
Author: Damien Le Moal <dlemoal@kernel.org>

scsi: sd_zbc: always revalidate zones if depop support changes

This commit moves the depop support flags into struct zoned_disk_info and
updates sd_zbc_revalidate_zones() to also trigger blk_revalidate_disk_zones=
()
when storage element management support changes.

> diff --git a/drivers/scsi/sd_zbc.c b/drivers/scsi/sd_zbc.c
> index 42897cf4ffdbb..a06b8708aceb4 100644
> --- a/drivers/scsi/sd_zbc.c
> +++ b/drivers/scsi/sd_zbc.c

[ ... ]

> @@ -1039,6 +1038,47 @@ const struct blk_se_ops sd_zbc_se_ops =3D {
>  	.restore_elements	=3D sd_zbc_restore_storage_elements,
>  };
> =20
> +static bool sd_zbc_need_revalidate_zones(struct scsi_disk *sdkp,
> +					 bool *geometry_change)
> +{

[ ... ]

> +	/*
> +	 * If there was a change in the depop feature support, revalidate so
> +	 * that the block layer can adjust the support exposure.
> +	 */
> +	if (sdkp->zone_info.depop_report_supported !=3D
> +	    sdkp->early_zone_info.depop_report_supported ||
> +	    sdkp->zone_info.depop_modify_zones_supported !=3D
> +	    sdkp->early_zone_info.depop_modify_zones_supported ||
> +	    sdkp->zone_info.depop_restore_supported !=3D
> +	    sdkp->early_zone_info.depop_restore_supported)
> +		return true;

[Severity: Medium]
Does blk_revalidate_disk_zones() actually update disk->nr_storage_elements?

blk_revalidate_disk_zones() -> disk_revalidate_zones() only revalidates
capacity, zone write plug resources, and zone states; it never calls
disk_init_storage_element_mgmt() or touches disk->nr_storage_elements, which
is only initialized once during __add_disk().

Because blk_ioctl_zone_storage_elements() and the bdev_*_storage_element*()
helpers gate exposure on disk->nr_storage_elements, a disk that gains depop
support at runtime still fails with -ENOTTY or -EOPNOTSUPP.  Conversely, a
disk that loses support keeps reporting a stale element count on count-only
queries and runs flush, freeze, and zone revalidation before failing
remove/restore ioctls.

[ ... ]

> @@ -1047,38 +1087,22 @@ const struct blk_se_ops sd_zbc_se_ops =3D {
>  int sd_zbc_revalidate_zones(struct scsi_disk *sdkp)
>  {

[ ... ]

> -	if (sdkp->zone_info.zone_blocks =3D=3D zone_blocks &&
> -	    sdkp->zone_info.nr_zones =3D=3D nr_zones &&
> -	    disk->nr_zones =3D=3D nr_zones &&
> -	    !sdkp->depop_modify_zones_supported)
> +	if (!sd_zbc_need_revalidate_zones(sdkp, &print_zones))
>  		return 0;
> =20
> -	print_zones =3D
> -		sdkp->zone_info.zone_blocks !=3D zone_blocks ||
> -		sdkp->zone_info.nr_zones !=3D nr_zones ||
> -		disk->nr_zones !=3D nr_zones;
> -
> -	sdkp->zone_info.zone_blocks =3D zone_blocks;
> -	sdkp->zone_info.nr_zones =3D nr_zones;
> +	memcpy(&sdkp->zone_info, &sdkp->early_zone_info,
> +	       sizeof(sdkp->zone_info));
> =20
>  	flags =3D memalloc_noio_save();
>  	ret =3D blk_revalidate_disk_zones(disk);

[Severity: Medium]
Can concurrent sd_revalidate_disk() calls or storage element ioctls race on
sdkp->early_zone_info and sdkp->zone_info here?

Callers of sd_revalidate_disk() such as cache_type_store(), sd_open(), and
sd_rescan() share no common outer lock, and sd_revalidate_disk() drops
q->limits_lock in queue_limits_commit_update_frozen() before calling
sd_zbc_revalidate_zones().  Meanwhile, sd_zbc_check_depop_supported() updat=
es
early_zone_info.depop_* incrementally across sleeping scsi_report_opcode()
calls:

CPU0                            CPU1
sd_revalidate_disk()            sd_revalidate_disk()
  queue_limits_commit_update_frozen()
  sd_zbc_revalidate_zones()       sd_zbc_check_depop_supported()
                                    early_zone_info.depop_... =3D ...
                                    scsi_report_opcode() /* sleeps */
    memcpy(&sdkp->zone_info,
           &sdkp->early_zone_info,
           ...)  <-- torn snapshot

When two sd_zbc_revalidate_zones() calls overlap, the unlocked memcpy() lets
the second caller skip blk_revalidate_disk_zones() before the first finishe=
s,
and if the first fails its unlocked reset of sdkp->zone_info can wipe out a
valid zone_info from a concurrent successful revalidation.

There is also a data race with sd_zbc_se_ops callbacks:
sd_zbc_report_storage_elements() reads sdkp->zone_info.depop_report_support=
ed
without any lock, and sd_zbc_remove_storage_element() and
sd_zbc_restore_storage_elements() read their flags under
disk->zone_revalidate_mutex, while sd_zbc_revalidate_zones() modifies
sdkp->zone_info outside that mutex.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228063608.1680=
96-1-dlemoal@kernel.org?part=3D1
