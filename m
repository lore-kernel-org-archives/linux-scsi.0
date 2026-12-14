Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254024;
	b=3UqX+Ay/gJxTCM6XIb+ym8M9N6Ap/1Rc02K50km0MmcRiFtZxW5zc3WqwN1+iY/IzM2O
	 llyIfPUFrN0elCzmZGrJuXgnLZwQUBeQa0cXLu7JMWd7fyZ3D3BY04nQaXuMpyzUJvwGP
	 mk/pZ7gZaF1IKe1o2IUge3NMd8Mv37R7I7rjdlv2ewUVSjlXPp0qrBUsCqNnCHcfYYPqX
	 XMG3+G7sjLu2PvaSajHiW0gXJw57VvGJPLO+9mlklrCZO/8kIwgyldHby5HY/jvJQB2t+
	 TKg+1p1UkDZyljYddLChs0Jg4kaHwKqHx6W8zB/1ro1Bw6YbZcmE+GCTLM93TPfghLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NzMPt7Iqm6V1SszNq7Pb4BTin/+7IjcCs+lEut0L9fY=;
	b=YCrZPbhLQok5ibQIETo+z8/YHTY35/xeB378PhMRroinKq2uOKlZHZfn0cNZ1TwlC5BZ
	 aR114tj5LPp9R2+ar1casQFd8T4oc9gD2glo+2gy7gTTZ8e8usMU7Wy9jd+gQWhQuVKFx
	 PboNoPYmpSzbcwmEcJA5YHW54usgr+crPCQHypZMcry5xR+IuVW8brxfijpOEsFTT9S8t
	 EdeqOL4wA0/DVGGRiphUrKYLFwz0yCHXLkHZrhu8eSvER2dxZvPqLNYMH1U1whHmUSGHo
	 NY/qTNS4lZBtG5lZUbZNM2uOwLdEsjG7yiSSvc0r+Y0GnBPeP8YuFwj0awGlCua+WQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NS4GA/3U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264F6606A31D
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 13:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NS4GA/3U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF96D1F00936;
	Mon, 14 Dec 2026 13:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254023;
	bh=NzMPt7Iqm6V1SszNq7Pb4BTin/+7IjcCs+lEut0L9fY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NS4GA/3UTk9VFpv9v3q1mV1O1cQ1dCIWoOi1+EFlASPso7vu/LHb6YJqrN17SnE3Y
	 gqRvEp5ELg7xwHh9Q98P+14Evmhf9FFk68D365ib9zmClzHZwJvzgrWwIBmw3RkpiS
	 OXEOQxXhMhHHxnel7n/rOIyLdZR8Ye8XkAnvjpNSsPwNi2iXiC1YIuywAdZozP2ukO
	 N/vX8l8cNZf+PgPto80IiyEnoSLYbIOvOEmJSnFtriOp7kVVDgnMI85pIvwH9ovpYZ
	 SEWHIXMqnt4DqXePbYIhMrEatXsnhd1N0h3JtlrzsqsCJXel+3/BTfS66heD92b1gn
	 faPFrzsJ2xwhw==
Message-ID: <sashiko-outbox-268563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] scsi: ufs: exynos: Read lane counts before Auto v9
 PCS setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chanho Park" <parkch98@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261214-exynosautov9-ufs-host-v1-2-e191348a384b@gmail.com>
References: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
 <20261214-exynosautov9-ufs-host-v1-2-e191348a384b@gmail.com>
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
Date: Mon, 14 Dec 2026 13:13:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: exynos: exynos_ufs_pre_link() drops pre_link and
  PHY errors
--

commit 1407962a5de5428dbd41083861c6fb168c9d8db4
Author: Chanho Park <parkch98@gmail.com>

scsi: ufs: exynos: Read lane counts before Auto v9 PCS setup

This commit adds exynos_ufs_get_available_lanes() to read and validate the
available RX and TX data lanes before the ExynosAuto v9 pre-link lane
loops and reuses it during PHY initialization.

> diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
> index 3c2ed9b67e80b..8883dab17a7a5 100644
> --- a/drivers/ufs/host/ufs-exynos.c
> +++ b/drivers/ufs/host/ufs-exynos.c

[ ... ]

>  static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
>  {
>  	struct ufs_hba *hba =3D ufs->hba;
> -	int i;
> +	int i, ret;
>  	u32 tx_line_reset_period, rx_line_reset_period;
> =20
> +	ret =3D exynos_ufs_get_available_lanes(ufs);
> +	if (ret)
> +		return ret;

[ ... ]

> @@ -1035,17 +1067,11 @@ static int exynos_ufs_phy_init(struct exynos_ufs =
*ufs)
>  {
>  	struct ufs_hba *hba =3D ufs->hba;
>  	struct phy *generic_phy =3D ufs->phy;
> -	int ret =3D 0;
> +	int ret;
> =20
> -	if (ufs->avail_ln_rx =3D=3D 0 || ufs->avail_ln_tx =3D=3D 0) {
> -		ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILRXDATALANES),
> -			&ufs->avail_ln_rx);
> -		ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILTXDATALANES),
> -			&ufs->avail_ln_tx);
> -		WARN(ufs->avail_ln_rx !=3D ufs->avail_ln_tx,
> -			"available data lane is not equal(rx:%d, tx:%d)\n",
> -			ufs->avail_ln_rx, ufs->avail_ln_tx);
> -	}
> +	ret =3D exynos_ufs_get_available_lanes(ufs);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does exynos_ufs_pre_link() discard the new error returns from both
exynosauto_ufs_pre_link() and exynos_ufs_phy_init()?

drivers/ufs/host/ufs-exynos.c:exynos_ufs_pre_link() {
    ...
	if (ufs->drv_data->pre_link)
		ufs->drv_data->pre_link(ufs);

	/* m-phy */
	exynos_ufs_phy_init(ufs);
	if (!(ufs->opts & EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR)) {
		exynos_ufs_config_phy_time_attr(ufs);
		exynos_ufs_config_phy_cap_attr(ufs);
	}

	return 0;
}

When exynos_ufs_get_available_lanes() fails due to a DME error or an
out-of-range lane count, exynosauto_ufs_pre_link() skips PCS setup and
exynos_ufs_phy_init() returns before calling phy_init() and
phy_power_on(), leaving the M-PHY isolated and unpowered.

Because exynos_ufs_pre_link() ignores both return values, variants without
EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR (such as Exynos7) still program PHY
attributes against an unpowered PHY and return 0.  ufshcd_link_startup()
also ignores the PRE_CHANGE return value, so link startup still proceeds.

exynos_ufs_pre_link() should check and propagate the error returns from
ufs->drv_data->pre_link() and exynos_ufs_phy_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-exynosauto=
v9-ufs-host-v1-0-e191348a384b@gmail.com?part=3D2
