Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531394;
	b=gbGbXKyVM8gCT+ST7vusP0RZ0T0GElv0rI0Dx4wWNgN6GHjzdypNruig1LcLJCcNVAhH
	 s/uG0QqfEvlfJHv1My1DV7FKn5p+tMpzyEywqyE25YTZoP29PLbD/mvwpTVbd0aYplVyj
	 LbcJx6LhB9xOYpl20XtcVlNwtDN5VhefJBLiN7izych4sm5bPdcRhlSNOfbtU/5xYx2T3
	 G+PWNv4WYNnMUMEIz5ZjnE4qqMR6m66OPzIuRacS/MPWSiBN3G42ceO1r0whp0w1/WNVx
	 HJOaFa0Acdbwydr2nfuGCK7f4XAWX/T69w+RT6O/ojDJHKrDzH57uoywwu+YbrLHt1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+1PyYRoDQZALi6NVvG8avQiiM5nxYCQrvdyiGbk5EkU=;
	b=x7+4BVpCH9vzdNZ77qPUhY2YX1kaA8ilwSg5+aRAYFi1qhogWZYSFHs2nbLR91kkCZ8G
	 PY/FczDCHgiQB+cngD8WygjyzIGuFhIhQfKkKrFz+gpDZs+7c7m/80DxZJtOmQTr+djyW
	 OmAkOOO6y3REIbJqTUloNMqKXqQ+Qc0hknnhvns0rrQYO9ZD/VX+p/J4IHIgd1kE1hCjl
	 rLAWcDBW6YZ1CkpXSIK9AFk2AF1Q2feGR/MIoPLrlc/vILN4Twq+XUUFLH0tnwQQufS8e
	 xhtiH1AQy+s2zZtSp9ptgfu4YC57xlqeVTEgLNKSaoOhUOiugxWrhIbcj5VGcbhvLKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkNvWrCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35756606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 18:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkNvWrCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F901F000DC;
	Thu, 17 Dec 2026 18:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531393;
	bh=+1PyYRoDQZALi6NVvG8avQiiM5nxYCQrvdyiGbk5EkU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mkNvWrCVoXGSFpVk6JrBh89bCSsH+UxUay/1y6U9ZXBiP5V1xCUA1WuyTWB2k2DRT
	 3T8aJ39qJUEMOteShqpM71hnZzHTLxReKXnhMBby+ldEIhZJJ0px9NAaeA5Nh9COlc
	 2zfw1nojgoDPopyKe2dFYYQG2vYkek240C5YOUp0yujFy6Kuck19crLxZKHvIoS3Ez
	 soI8WbjXaFZyBuNrcklNuI3S7LBi1R8Cq/Mn7w4L3trUCjvaB4tTWAqZMCEh/WJ1KP
	 +kUKFsLiojGMh8wUQFRKdZfOQT/8LfAruQUYctTkvmTY3UlcOCxzLcTLTWP3Lw1LGU
	 V9hgtigBhCaRw==
Message-ID: <sashiko-outbox-275888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/12] scsi: scsi_debug: Bound LBA in map_state() to
 backing store size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261217180314.3449707-5-lee@kernel.org>
References: <20261217180314.3449707-1-lee@kernel.org>
 <20261217180314.3449707-5-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 18:16:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] scsi: scsi_debug: resp_get_lba_status() emits 0-block descriptor
  on shrink
- [Low] scsi: scsi_debug: READ_ONCE(sdebug_capacity) in map_state()
  races and tears
--

commit 665fb0be811a02724bdabf2b15fd7c68efc09d18
Author: Lee Jones <lee@kernel.org>

scsi: scsi_debug: Bound LBA in map_state() to backing store size

This commit adds a bounds check in map_state() for LBAs at or beyond
sdebug_store_sectors, reporting them as unmapped and clamping the
returned block count to the remaining virtual capacity.

> diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
> index 305a04bba7a47..015c236768e78 100644
> --- a/drivers/scsi/scsi_debug.c
> +++ b/drivers/scsi/scsi_debug.c
> @@ -4969,6 +4969,14 @@ static unsigned int map_state(struct sdeb_store_in=
fo *sip, sector_t lba,
>  	unsigned long index;
>  	unsigned long next;
> =20
> +	if (lba >=3D sdebug_store_sectors) {
> +		sector_t capacity =3D READ_ONCE(sdebug_capacity);

[Severity: Low]
Can this READ_ONCE(sdebug_capacity) trigger a KCSAN data race or observe
a torn 64-bit value on 32-bit architectures?

Runtime writers such as virtual_gb_store() update sdebug_capacity with
plain 64-bit assignments without locking or WRITE_ONCE().  Because
sector_t is always 64-bit u64, a concurrent virtual_gb update crossing
the 2^32-sector boundary on 32-bit architectures can tear, producing an
erroneous block count (either 0 or an inflated value) in GET LBA STATUS.

> +
> +		*num =3D (capacity > lba) ?
> +			min_t(sector_t, capacity - lba, U32_MAX) : 0;
> +		return 0;
> +	}

[Severity: Low]
Can setting *num to 0 here cause resp_get_lba_status() to return a
0-block descriptor with good status when virtual_gb shrinks concurrently?

CPU0                                CPU1
resp_get_lba_status()
  check_device_access_params()
                                    virtual_gb_store()
                                      sdebug_capacity =3D ...
  map_state()
    *num =3D 0;                       <-- capacity <=3D lba
  put_unaligned_be32(num, arr + 16) <-- 0-block descriptor

resp_get_lba_status() does not check for num =3D=3D 0 after map_state()
returns, so it serializes a 0-block descriptor with good status instead
of returning a check condition with LOGICAL_BLOCK_ADDRESS_OUT_OF_RANGE.
That violates SBC semantics and can stall extent-walking callers that
advance by lba +=3D num.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217180314.3449=
707-1-lee@kernel.org?part=3D4
