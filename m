Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521940;
	b=H5j0Pdl5wG++m2vySmTDIvPzyvdK/hgrSwmO1mjtMZminmYtJH+6asP3zVRdjbEFYtvJ
	 7eplGR5V5JhqixeHM2XTEH6E5ucmGw1yXF1FyL/1V4s3ksmdvqOTflZlZsfKi1ePCkrkj
	 OqDg2CRqD4OoAm2AlZo8a2ofjFDwaKEPL/wzyZ67qrsB0tjoZ+OmrGB7UHXl3gkmoOsBi
	 5Uvhln+q3j3n2m96zFFH32TSp5YP5se1WI1sP2o758XsebJ/kwT6+fTd6UDxEjnCrxENj
	 cbsUuRWzQsbB8cQsx5SPanYhVMwzcmgb2TARtU8ZrqVgyn721oTZdt8NaqOEAgAynxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521940;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lYciJ0iA/N8072dyJ5MdAmupHHHXnFL3oZBUZ4wtRhc=;
	b=qfVCGrwXWmissvPazYzVfKXxTePpangNCoGdL0sJrCbFIjrjAM3dmqwNef3smqeiVPhg
	 F4/XL4TFoe8VQORaruueHIzmIlK1UrXJ+hftOANxbCHZIDXz8jdRVAYTI6dYGqXsLDWlt
	 hJPeBzgVfb2NKEGIfrepM/ES959vm38Q8WeTE0GEO6piG85Ysvk0rDTojvareQtqskANZ
	 Iz73FKuzAowb0jONskk+7Ge3Q7lYL/edia92Hl9hqrBBlTG+5vgMn0Wt9pU65jSUcS4aZ
	 PeJVNo6nMhPDn/8QX7hbri22ze5Te7W1UQ4bCbx+ayRyTCs676l/sZc04lBMfWFz8rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AddAa5oR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78894606A31F
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 05:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AddAa5oR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4128C1F000D9;
	Tue, 29 Dec 2026 05:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798521940;
	bh=lYciJ0iA/N8072dyJ5MdAmupHHHXnFL3oZBUZ4wtRhc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AddAa5oR459AVM7isHg13yVN569GFpNEaLhK7hfVOIaq1WN6YnNbUYsogXbNJSW8z
	 Llp9mNXPurCONGi5O9Tm8bU0Y9k0qK8MkWT2HKLb3RBnADtpLRbdaaYkfnynvFtqO/
	 SASfZ/lt5eYOTF0y+W4r41h5MjDHUdsHov8ja+cvdVcun6hXEwt5InYt0bLbC20edZ
	 FlSkRfgwNsMw0Yc96L4bBESqIlNuVRA/9wwCXS3aAHT2rFRz/z710ZYybZdi02fg+D
	 i02aUCgOsWQfPplOkPen3RWVS+AcQnZfW81sGmq3VvmdVA5huSIVHJFwZV/1IhKDH2
	 lWDQXCkPbdREA==
Message-ID: <sashiko-outbox-291175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] scsi: sd_zbc: ignore depop feature if modify
 zones is not supported
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damien Le Moal" <dlemoal@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261229051702.297405-6-dlemoal@kernel.org>
References: <20261229051702.297405-1-dlemoal@kernel.org>
 <20261229051702.297405-6-dlemoal@kernel.org>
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
Date: Tue, 29 Dec 2026 05:25:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: sd_zbc: runtime depop disable leaves
  disk->nr_storage_elements stale
--

commit 523889cf40f54f043e2ba4d10282eb55dfa6a835
Author: Damien Le Moal <dlemoal@kernel.org>

scsi: sd_zbc: ignore depop feature if modify zones is not supported

This commit updates sd_zbc_check_depop_supported() to require support for
SAI_REMOVE_ELEMENT_AND_MODIFY_ZONES in addition to
SAI_GET_PHYSICAL_ELEMENT_STATUS, clearing all depop flags if either is
unsupported.

> diff --git a/drivers/scsi/sd_zbc.c b/drivers/scsi/sd_zbc.c
> index a06b8708aceb4..2576dca1a04ee 100644
> --- a/drivers/scsi/sd_zbc.c
> +++ b/drivers/scsi/sd_zbc.c
> @@ -531,25 +531,46 @@ static int sd_zbc_check_capacity(struct scsi_disk *=
sdkp, unsigned char *buf,

[ ... ]

> +not_supported:
> +	if ((sdkp->first_scan || sdkp->zone_info.depop_report_supported) &&
> +	    sdkp->early_zone_info.depop_report_supported &&
> +	    !sdkp->early_zone_info.depop_modify_zones_supported) {
> +		sd_printk(KERN_NOTICE, sdkp,
> +			  "Remove and modify zones not supported\n");
> +		sd_printk(KERN_NOTICE, sdkp,
> +			  "Ignoring storage element management feature\n");
> +	}
> +
> +	sdkp->early_zone_info.depop_report_supported =3D false;
> +	sdkp->early_zone_info.depop_modify_zones_supported =3D false;
> +	sdkp->early_zone_info.depop_restore_supported =3D false;
>  }

[Severity: Medium]
Does clearing the depop flags here on a rescan leave
disk->nr_storage_elements stale?

sd_zbc_need_revalidate_zones() triggers blk_revalidate_disk_zones() when
the depop flags change, but disk_init_storage_element_mgmt() is only
called once during __add_disk().  Neither blk_revalidate_disk_zones() nor
disk_revalidate_zones() updates disk->nr_storage_elements.

If a disk loses SAI_REMOVE_ELEMENT_AND_MODIFY_ZONES on rescan,
disk->nr_storage_elements stays non-zero.  Zero-element BLKREPORTSTORELEMS
ioctls then return the stale count, and BLKREMOVESTORELEM still flushes
and freezes the queue before failing with -EOPNOTSUPP instead of -ENOTTY.

Conversely, if depop becomes supported after probe,
disk->nr_storage_elements stays 0 and the feature stays unreachable.
Refreshing disk->nr_storage_elements in disk_revalidate_zones() with
synchronization for blkdev_ioctl_report_storage_elements() would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229051702.2974=
05-2-dlemoal@kernel.org?part=3D5
