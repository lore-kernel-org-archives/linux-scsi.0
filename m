Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597426;
	b=cQyw/qbJibsD9bskCjTv0Y2sZ52PQJu9p9pFd0A6L+wqc/F1j7p5UYNfjZ2vBzBAxqG1
	 9qp2SZVTFpE04vvXrDkTqrb+lwVa/K86GG5CZfAYCztUYbvp2jeZ2Q9iUaBeRP6IiZR3a
	 NhqkO6r1CQ2hrh4fZGFb1ar4xBD460cFzFUk9lWpkKgmybu6oUWsyK9gvg51yDQUOm/R2
	 +lU5rh8uAqavqnv2rQRZgqct0noYvSc3UFCm4TyJQmjk3KF1DxT+WS2/ZGsMrFJMQD4ca
	 5b2xdjMmsPoVGaSpO7Bsmw0IbtHYMVpPoPXD+L2K86O6uOVpBdrt2eoNmloqnaKRckQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cbimo7cUhKqtOlsAr3mT+E5ScVHwCMLsTgr/NyzLlr0=;
	b=2SzrDef9eRITnWVNRikIrWkoTDZH8bm1GvrwQV4M3rskmujRSjrxyFN4wvf57fb+1paz
	 6aUfQMr0y6oR9hCm29oI1DVp745ZUQ5TFOZ/jyonRyCww0pxj1kG6PmKh3zmsMNCpFfJN
	 j6vbjxxsz9simEd6PmOnL8helakUx1fOhzRUh8l1xRbBiJUz3/RksirE1xTLpEwgS5dEB
	 7M/Fu0ZClOFM0UAHsUNp7Fdr1X6lO9YFnUiNfGbsdtsNfh5nNMIWGQ7ID5EVnqqac5TAs
	 pak7ERVl27eHFtVaRoeN4QsiZfbn5gSDhPVwcNUK+wIZQqBwSUo3Y6OBEVE50JwsSfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DO+WGmKu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B958606A31F
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DO+WGmKu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1321F000D9;
	Wed, 30 Dec 2026 02:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798597425;
	bh=Cbimo7cUhKqtOlsAr3mT+E5ScVHwCMLsTgr/NyzLlr0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DO+WGmKu/NccoPniDyUY/vvxuoNoNj3vqboZClbUUL2svnnavOMTi71g4vUtnOY/+
	 p19VP1DU/T5Vf19Z0eMfBOpE50+j9OtvkdpI62d7fZt6NYk6ZVnxg+Mch3HHsqqrAY
	 aukeB+Q+Q5KnVvDu69/PO3UTpSqSOZUQEKc03ywkkyDGqLgLlG5fkEEGnFDJfOVs0D
	 4B/WLThdyowyO9ItLDa3C8LTvGJ6e6R1+qDAl2sD7DCP0cen7EgMkpU+EzQCU7+Roo
	 VeDX8DpxvD0SidOjZBzbsvxLQLPKKJmM9j66kT1UVM0fRl5acyBoXBXXKEBjQJv3Jw
	 54mRZrXFcxigw==
Message-ID: <sashiko-outbox-292254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] scsi: sd_zbc: always revalidate zones if depop
 support changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damien Le Moal" <dlemoal@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261230021359.617093-5-dlemoal@kernel.org>
References: <20261230021359.617093-1-dlemoal@kernel.org>
 <20261230021359.617093-5-dlemoal@kernel.org>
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
Date: Wed, 30 Dec 2026 02:23:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: sd_zbc: blk_revalidate_disk_zones() does not update
  nr_storage_elements
- [Medium] scsi: sd_zbc: unsynchronized memcpy() of sdkp->zone_info
  races with readers
--

commit 6264d04bed3f31ca2bab8a28dd669823abffa080
Author: Damien Le Moal <dlemoal@kernel.org>

scsi: sd_zbc: always revalidate zones if depop support changes

This commit moves the depop support flags from struct scsi_disk into
struct zoned_disk_info and refactors sd_zbc_revalidate_zones() to trigger
blk_revalidate_disk_zones() whenever storage element management support
changes.

> diff --git a/drivers/scsi/sd_zbc.c b/drivers/scsi/sd_zbc.c
> index 42897cf4ffdbb..3ee4bf8ab1543 100644
> --- a/drivers/scsi/sd_zbc.c
> +++ b/drivers/scsi/sd_zbc.c

[ ... ]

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
Does blk_revalidate_disk_zones() actually update the block layer's storage
element support exposure?

disk_revalidate_zones() never calls disk_init_storage_element_mgmt() or
updates disk->nr_storage_elements; disk_init_storage_element_mgmt() is
only invoked once during initial disk registration in __add_disk().

If depop support is enabled at runtime (for example after a firmware
update), disk->nr_storage_elements remains 0 and
blk_ioctl_zone_storage_elements() continues returning -ENOTTY.  If support
is disabled at runtime, disk->nr_storage_elements stays stale and
non-zero, so report queries with elements =3D=3D NULL return the stale count
and remove/restore ioctls still flush, truncate cached data, and drop zone
write plugs before failing in se_ops with -EOPNOTSUPP.

[ ... ]

>  int sd_zbc_revalidate_zones(struct scsi_disk *sdkp)
>  {
[ ... ]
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
Can this memcpy() into sdkp->zone_info race with concurrent readers?

sd_zbc_revalidate_zones() holds only sdkp->revalidate_lock with the queue
unfrozen, and overwrites sdkp->zone_info before
blk_revalidate_disk_zones() acquires disk->zone_revalidate_mutex:

CPU0                              CPU1
bdev_remove_storage_element()
  lock(zone_revalidate_mutex)
  sd_zbc_remove_storage_element()
    ...
                                  sd_revalidate_disk()
                                    lock(revalidate_lock)
                                    sd_zbc_read_zones() fails
                                      memset(&early_zone_info, 0, ...)
                                    sd_zbc_revalidate_zones()
                                      memcpy(&zone_info,
                                             &early_zone_info, ...)
    sd_zbc_parse_storage_element()
      sd_zbc_zone_sectors()       <-- data race, sees zone_blocks =3D=3D 0
                                      blk_revalidate_disk_zones()
                                        lock(zone_revalidate_mutex)

With the new memset() of early_zone_info on error in sd_zbc_read_zones(),
a failing revalidation during an in-progress removal or restoration
immediately zeroes sdkp->zone_info before blocking on
disk->zone_revalidate_mutex.  Concurrent sd_zbc_parse_storage_element()
calls then see zone_sectors =3D=3D 0 and report element->nr_zones =3D 0, wh=
ile
lockless readers in sd_zbc_cmnd_checks() fail zone management commands
with BLK_STS_IOERR.

Even on non-error revalidations, the unsynchronized memcpy() races with
lockless readers in sd_zbc_report_storage_elements() and
sd_zbc_cmnd_checks(), and exposes unvalidated depop flags if
blk_revalidate_disk_zones() subsequently fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230021359.6170=
93-1-dlemoal@kernel.org?part=3D4
