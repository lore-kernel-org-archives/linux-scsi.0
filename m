Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522138;
	b=aaZoT/sddF1NVxV4OhABKFz0GBTt3qBnI4UScJUqwbAwuLwVVrVR3SCfDZ08n7LNH07k
	 VnzUJhobTZhCClDA9+IAIIlzbAVqzrLv5w1MF1FHRmZhwtvh6E03cb+D8kJ5MY+FgtuOH
	 W6z6d4XVR5M7R1M+1FI7AFx7KvN+OxN49sOGURyx7pq/+MHldLgFk2sdohTWLtoph5SBY
	 og6GRyf9OaIUEwYPCOtcLFR7Al+U/Dja8D1mZIb8C/mBR7IyrPKomAIDdQQIp6W7aNBtT
	 Qg9BQ+N3otfT4g6WKEhKiA1FMBqpQhi6Ne3ZsbOkq8IKrAcS3Jy4OKUbZFWneRDQhhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522138;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p7hhfAK+NQmKRXi/Ul2Qgun7uu9c4FCtBoxz1vs5uMU=;
	b=CI3riWBbV3dr7ODC5zkCBssnw7RywyINKR5tYAZ+VBWgW/foC2iEy/OUs6tKzHBZcCVF
	 7m/TO5zgD+CLytzDzsRxSsPqTtBcBvD37QhSOCYcdZXMACJ0/qkq1hCw1JNeY1CNB9yFT
	 5LIxYzn/YKBPlUXwgYAo/uoz6D7BtmEwBcNQ5FOi/w79Y1p+IUywSq7GeK/rPs7CDuh57
	 Wdr5b6SEjchfnmetk/xZz5e+WYSlHUS2I93TWPZtRX87gSZECzgU+iQ8FaM2l/jHHHFKE
	 PjlAw34Lq6KFtm5EflMCunj/FVysCUTe0mILSqgs/ScPCMhr/7d/3auaAY61c8ddvOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4BpsPb1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B745606A330
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 05:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4BpsPb1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C30681F000DA;
	Tue, 29 Dec 2026 05:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798522137;
	bh=p7hhfAK+NQmKRXi/Ul2Qgun7uu9c4FCtBoxz1vs5uMU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=M4BpsPb1c2mC9yTLQIpdxvx6n6Sc2G6lXGMj0wsQ82+QCpNxKfqOiTFhdUosmVDg1
	 EJbP9oFazTJIik0wWTPEtT0Ksj96eAUVImqkkMjBPkxQvrQPE0qHXzpE60ffOFAXNK
	 p+fQVHGX+Xu81ed3NPKYG64w8V/XiJ8cPJMPA3VN2SjWgBVKqy1uoDuLU+5uIRVMdO
	 btFKhWfAZHQ6HiQzMlByPev4iqOr9SgagKudsQLHlDLb8YpvX3rV1zAdHO2RFJF5Gy
	 hX6tIYC68rJg/vbnLFuVHWSfsHQyT15FZF4PWoOh+qnMSGFhPnRcwM35EPlNHkulzp
	 werY9UOyZAv7w==
Message-ID: <sashiko-outbox-291179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] scsi: sd_zbc: always revalidate zones if depop
 support changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damien Le Moal" <dlemoal@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261229051702.297405-5-dlemoal@kernel.org>
References: <20261229051702.297405-1-dlemoal@kernel.org>
 <20261229051702.297405-5-dlemoal@kernel.org>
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
Date: Tue, 29 Dec 2026 05:28:57 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] scsi: sd_zbc: blk_revalidate_disk_zones() never updates
  nr_storage_elements
- [Medium] scsi: sd_zbc: sd_zbc_read_zones() error path leaves
  early_zone_info dirty
- [Medium] scsi: sd_zbc: unsynchronized writes to sdkp->zone_info race
  with readers
--

commit 02a24e820fb23aec322f7c219a53b15efc1da4c5
Author: Damien Le Moal <dlemoal@kernel.org>

scsi: sd_zbc: always revalidate zones if depop support changes

This commit moves the depop support flags from struct scsi_disk into
struct zoned_disk_info and adds sd_zbc_need_revalidate_zones() so that
sd_zbc_revalidate_zones() triggers blk_revalidate_disk_zones() when
storage element management support changes.

> diff --git a/drivers/scsi/sd_zbc.c b/drivers/scsi/sd_zbc.c
> index 42897cf4ffdbb..a06b8708aceb4 100644
> --- a/drivers/scsi/sd_zbc.c
> +++ b/drivers/scsi/sd_zbc.c
> @@ -531,23 +531,22 @@ static int sd_zbc_check_capacity(struct scsi_disk *=
sdkp, unsigned char *buf,
>  static void sd_zbc_check_depop_supported(struct scsi_disk *sdkp,
>  					 unsigned char *buf)
>  {
> -	/* Mandate support for reporting storage elements health. */
> -	sdkp->depop_report_supported =3D
> +	sdkp->early_zone_info.depop_report_supported =3D
>  		scsi_report_opcode(sdkp->device, buf, SD_BUF_SIZE,
>  				   SERVICE_ACTION_IN_16,
>  				   SAI_GET_PHYSICAL_ELEMENT_STATUS) =3D=3D 1;

[Severity: Medium]
Can the error path in sd_zbc_read_zones() leave sdkp->early_zone_info
dirty after sd_zbc_check_depop_supported() populates it?

sd_zbc_read_zones() calls sd_zbc_check_depop_supported() before
sd_zbc_check_zoned_characteristics() and sd_zbc_check_capacity(), and its
err: path resets sdkp->capacity to 0 without clearing early_zone_info.

Because sd_revalidate_disk() ignores the error and calls
sd_zbc_revalidate_zones(), a failed initial probe with depop flags set
runs blk_revalidate_disk_zones() on a zero-capacity disk.  Its failure
path zeroes zone_info but not early_zone_info, repeating the failure.

On an already-probed disk without depop_modify_zones_supported, the same
stale early_zone_info makes sd_zbc_need_revalidate_zones() return false,
skipping blk_revalidate_disk_zones() and leaving zone write plugs stale on
a zero-capacity disk.

Clearing sdkp->early_zone_info in the error paths of sd_zbc_read_zones()
and sd_zbc_revalidate_zones() would prevent both mismatches.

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
Does blk_revalidate_disk_zones() actually update the block layer's view of
storage element management support?

In block/blk-zoned.c, storage element support is tracked through
disk->nr_storage_elements, which is only written by
disk_init_storage_element_mgmt().  Its only caller is __add_disk(), and
disk_revalidate_zones() never calls it or updates
disk->nr_storage_elements.

As a result, enabling depop support at runtime leaves storage element
ioctls failing with -ENOTTY.  Disabling it leaves
disk->nr_storage_elements non-zero, so bdev_report_storage_elements() with
a NULL buffer keeps reporting the stale count.

[ ... ]

> @@ -1047,38 +1087,22 @@ const struct blk_se_ops sd_zbc_se_ops =3D {
>  int sd_zbc_revalidate_zones(struct scsi_disk *sdkp)
>  {
>  	struct gendisk *disk =3D sdkp->disk;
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
Can this memcpy() into sdkp->zone_info race with concurrent storage element
operations and I/O dispatch?

sd_zbc_revalidate_zones() holds only sdkp->revalidate_lock, without
disk->zone_revalidate_mutex or a queue freeze.  On depop-capable disks,
every revalidation executes this full-struct memcpy(), and a failed
blk_revalidate_disk_zones() zeroes the entire struct.

CPU0                          CPU1
sd_revalidate_disk()
  lock(&sdkp->revalidate_lock)
  sd_zbc_revalidate_zones()
    memcpy(&sdkp->zone_info,
           ...)
                              bdev_report_storage_elements()
                                sd_zbc_report_storage_elements()
                                  sdkp->zone_info.depop_report_supported
                                    <-- data race

sd_zbc_remove_storage_element() and sd_zbc_restore_storage_elements() hold
only disk->zone_revalidate_mutex, and sd_zbc_cmnd_checks() reads
zone_blocks in blk-mq dispatch.  Concurrent readers can hit a data race or
see zeroed depop flags and fail with spurious -EOPNOTSUPP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229051702.2974=
05-2-dlemoal@kernel.org?part=3D4
