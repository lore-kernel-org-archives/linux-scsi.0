Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440904;
	b=usY7JbQknS5sJ0/B/Cw2oZkIGGO/LBJS8jVZwEqIgyMNttTGctOU33dD9QdyHPp8Nb8O
	 azTXCwl9tq2bFbIed7TBT4Ql/BhZsaavA219Fkhx+5lrExdVJhZNECfpLLJnHY/3bL5dC
	 CF2aDXWfTJ+LipHODRJPSxIQuoNfIo+/UsmAbceKp+Urlld4bCV+vL+Sq6Zy/XKWZfMcD
	 RIzBpvkQIzURTjlfQ52GfWrRxp/B/+5a1xUpV2sZJNpzAn1mVkWhS/vcqYcXL4mZaU3DQ
	 K3+QYlCem1wmxLz+lU9RTTjvl3U3Kcr64IHMQO8T2fSY/wM6t8/3PNrEB1gHZmywIag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S+/CbcHtPx/QnoPxgumb9IqprlFYCJ/p7lszybdLKy0=;
	b=aSgidd8RBna3sZjJuKhDs2MctodN7rXMy8+F6QX99RnyFq2rKjTZOmOADP6f93rfpD2K
	 66HSC8OvLzCHDpVwpkRQqlvVvYVCjgr16qoQCClbhYVNzljNoqVA7Boc2cp9j/jX9d6Wf
	 CXIIfC83JTP4enXTm0smVnCvSiJKFgEAJc+VCWy+YGgzAg9sjaepY6k3bgwd3dGnpk+HE
	 Cf8OJV96maQ0IEF3d4XUy8dka80qreyjoVjrqYQi3XTTHqtZWeWFWIgHV1yCeaoEe1lkp
	 M6ePd4BFU7w9EIXmnz00p/LTlyzf7bXuhjIPlKwJUatg/g2NNz9ol5sv9MyIWuDGlsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRhrKPGr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067F8606A31F
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 06:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRhrKPGr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C0DE1F000D9;
	Mon, 28 Dec 2026 06:55:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798440903;
	bh=S+/CbcHtPx/QnoPxgumb9IqprlFYCJ/p7lszybdLKy0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aRhrKPGrTp9oypLEG49O5i/TBUaTQHXwVjd1honk0Yi9pEgQk4H/tw1+NE7SlEqFC
	 EH2vAnCGWMgz7IdH1XqeKEumHszp5ty4xi6uvr1sgS/Ug7MqdhQvZH0V8Mv+x1bJ+3
	 FczC/iUd5s5s5JUlT3kqyxiwdhM+Q8jmqN9KoRa95a2dsXKvOrGtvmFHVsG8n+l77L
	 CB0XLfvvAdHoS+N8zJVIAFMaS78k9ZXdpaeqz1wYwXnt1LNRXyBvUPP9JW/xza2hn6
	 h7ngTukTdlhQcLNWfVFmSatfrIAPiVp/PHJYbhKhHzl5ZxDXexKsCAcNwovGooEafM
	 zvTMkxnXikHlA==
Message-ID: <sashiko-outbox-290080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] scsi: sd_zbc: ignore depop feature if modify zones
 is not supported
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damien Le Moal" <dlemoal@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261228063608.168096-3-dlemoal@kernel.org>
References: <20261228063608.168096-1-dlemoal@kernel.org>
 <20261228063608.168096-3-dlemoal@kernel.org>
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
Date: Mon, 28 Dec 2026 06:55:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: sd_zbc: race on early_zone_info/zone_info during
  sd_revalidate_disk()
--

commit 15bf6d3292f0c7f6794198a3f913317f02a0146f
Author: Damien Le Moal <dlemoal@kernel.org>

scsi: sd_zbc: ignore depop feature if modify zones is not supported

This commit changes sd_zbc_check_depop_supported() to require support for
both reporting storage elements and removing elements with modify zones,
clearing all depop flags when either command is unsupported.

> diff --git a/drivers/scsi/sd_zbc.c b/drivers/scsi/sd_zbc.c
> index a06b8708aceb4..2576dca1a04ee 100644
> --- a/drivers/scsi/sd_zbc.c
> +++ b/drivers/scsi/sd_zbc.c
> @@ -531,25 +531,46 @@ static int sd_zbc_check_capacity(struct scsi_disk *=
sdkp, unsigned char *buf,
>  static void sd_zbc_check_depop_supported(struct scsi_disk *sdkp,
>  					 unsigned char *buf)
>  {
> +	/*
> +	 * Reporting storage elements without the ability to remove any element
> +	 * is not useful. So mandate support for both reporting and removing
> +	 * storage elements. A user can still access a disk storage elements
> +	 * health using a passthrough command if remove and modify zones is not
> +	 * supported.
> +	 */
>  	sdkp->early_zone_info.depop_report_supported =3D
>  		scsi_report_opcode(sdkp->device, buf, SD_BUF_SIZE,
>  				   SERVICE_ACTION_IN_16,
>  				   SAI_GET_PHYSICAL_ELEMENT_STATUS) =3D=3D 1;
> -	if (!sdkp->early_zone_info.depop_report_supported) {
> -		sdkp->early_zone_info.depop_modify_zones_supported =3D false;
> -		sdkp->early_zone_info.depop_restore_supported =3D false;
> -		return;
> -	}
> +	if (!sdkp->early_zone_info.depop_report_supported)
> +		goto not_supported;
> =20
>  	sdkp->early_zone_info.depop_modify_zones_supported =3D
>  		scsi_report_opcode(sdkp->device, buf, SD_BUF_SIZE,
>  				   SERVICE_ACTION_IN_16,
>  				   SAI_REMOVE_ELEMENT_AND_MODIFY_ZONES) =3D=3D 1;
> +	if (!sdkp->early_zone_info.depop_modify_zones_supported)
> +		goto not_supported;
> =20
>  	sdkp->early_zone_info.depop_restore_supported =3D
>  		scsi_report_opcode(sdkp->device, buf, SD_BUF_SIZE,
>  				   SERVICE_ACTION_IN_16,
>  				   SAI_RESTORE_ELEMENTS_AND_REBUILD) =3D=3D 1;
> +	return;
> +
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
Can concurrent sd_revalidate_disk() calls publish an invalid depop state
from sdkp->early_zone_info into sdkp->zone_info?

sd_revalidate_disk() has callers without a shared outer lock, such as
sd_probe_async() and cache_type_store().  It releases q->limits_lock in
queue_limits_commit_update_frozen() before calling sd_zbc_revalidate_zones(=
),
which copies sdkp->early_zone_info to sdkp->zone_info unlocked.

Because sd_zbc_check_depop_supported() sets
sdkp->early_zone_info.depop_report_supported to true before sleeping in
scsi_report_opcode() for SAI_REMOVE_ELEMENT_AND_MODIFY_ZONES, a concurrent
revalidation can observe that transient state:

CPU0                                 CPU1
sd_probe_async()                     cache_type_store()
  sd_revalidate_disk()                 sd_revalidate_disk()
    queue_limits_commit_update_frozen()
    ...                                  queue_limits_start_update()
                                         sd_zbc_check_depop_supported()
                                           early_zone_info
                                             .depop_report_supported =3D tr=
ue
                                           scsi_report_opcode(...) [sleeps]
    sd_zbc_revalidate_zones()
      memcpy(&zone_info,
             &early_zone_info, ...)  <-- publishes invalid depop state

On a disk that supports reporting elements but not modifying zones, CPU0
runs an unnecessary blk_revalidate_disk_zones() and sees
depop_report_supported as true; during probe before device_add_disk(),
this can leave disk->nr_storage_elements non-zero for the disk's lifetime.

The read of sdkp->zone_info.depop_report_supported under not_supported
also races with sd_zbc_revalidate_zones() updating sdkp->zone_info without
q->limits_lock.

Computing the depop flags in local variables before updating
sdkp->early_zone_info and synchronizing early_zone_info/zone_info access
would avoid both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228063608.1680=
96-1-dlemoal@kernel.org?part=3D2
