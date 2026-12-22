Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940305;
	b=ABoLQnsnLswb9wEt39EQZkPPo7IL2mudJbDyBIDOYpLx/OlsbMCv41KYkRztLV8UCgK8
	 dzcz5VeqlCcLYuAruqAURcncuoRMCXQ419iH0NyWNN4YTFkV+4G4GZljOjlrRRobVFMf2
	 wTWEFO9YX1bscfm3Ft8aoMoU3oMxq5M9RhJiHUFa50oxfzHa4MFv+37KKeyFsZomuN6Zc
	 IBSJj0YqNsMDnb830s+jHyqUwcYBtQbNrwqOWVxXVApKg8vSF4+mKFMNGSx8YIMf1pNoJ
	 mF0VrABZc908kAQu59BUnhYP+pkk/b+S0NS9piuvB10M1rN7BuY5Kk4YZOy6C7acGdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k8UclxVuVk9RXauE4FO9cBYK0bmQnQJYRAEsvrnhMhc=;
	b=Gha7vOkW7HU/RzEk9BHEnkz5zlacsA/xcnQ5P7frVt7OOz0t8zkLm3KPH4hhp/aASPOR
	 tBF4x5JOEfaf+Joga4i4a7msNeQDlK+Oxxt3pPLrndU6Or65EQAvO7MAF30zzyeqxn3NQ
	 wsrdDl2Ri5Wfh6N5TpO2vXPT/DEzmWnTSvBDDNTNZA3SiJSjbvPOPsu24EsTRu7S7brLo
	 Yqx5YgyZZU78fKQ2p9+mY2i6wXxL4Jf88ZV+1LvVdrOeJI2e679/os8fPG26SJ26fhqZY
	 QMq2xZE22Y73i/F35Rx4eQ1D5MPWzin+tEtBZcKswZbOa53fcLbFpbVh7d17BgFBbTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck0ILdd2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1113F606A683;
	Tue, 22 Dec 2026 11:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck0ILdd2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A3321F000DA;
	Tue, 22 Dec 2026 11:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797940304;
	bh=k8UclxVuVk9RXauE4FO9cBYK0bmQnQJYRAEsvrnhMhc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ck0ILdd2ChfrhjFJxCfJuom0bBDB1OpqZBcoAOeUFYRoH4ZabEiMxjzGV7Pto2dEd
	 gcHZWBZB0piAcCXSoYm+hU5FYxsmBsXjXhpkUyDC8Zd8zBnyc0xQ4c5BefLVa4iyI+
	 2Z7qza88EekruGAWVm3JwEW1AjL7wbgzarutuMZ+M3F0Zz0T8VXl85rX731q83ue90
	 z28/ObK8FXpGC+97cLY2zKelB9HDp6m6t/bxVHctG6qPLo7WDXrKmMSqmTAtO/0MSw
	 vSVmcXzXoXOIbO8lBOzf6s3VWRCpNJUJ8LX9YYkX03rte2YJ8sMD9pqc1oUcC0rfrj
	 k69dBsKbmCnBQ==
Message-ID: <sashiko-outbox-284224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host
 controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Larisa Grigore" <larisa.grigore@oss.nxp.com>
Cc: linux-scsi@vger.kernel.org, linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
 <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>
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
Date: Tue, 22 Dec 2026 11:51:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ufs: s32n7: missing SCM_STATUS readback before reset_config DME
  writes
- [Low] ufs: dwc: Missing linux/bits.h include in ufshci-dwc.h
--

commit 32585d0afcb3729f9d891eea48b53a7e1933970e
Author: Larisa Grigore <larisa.grigore@oss.nxp.com>

ufs: s32n7: Add NXP S32N79 UFS host controller driver

This commit adds a platform driver for the Synopsys DWC-based UFS host
controller on the NXP S32N79 SoC, along with the required DWC RMMI, M-PHY,
and BUSTHRTL register definitions.

> diff --git a/drivers/ufs/host/ufs-nxp-s32n7.c b/drivers/ufs/host/ufs-nxp-=
s32n7.c
> new file mode 100644
> index 0000000000000..a1d4b2348e7b0
> --- /dev/null
> +++ b/drivers/ufs/host/ufs-nxp-s32n7.c

[ ... ]

> +static int ufs_s32n7_link_startup_pre_change(struct ufs_hba *hba)
> +{

[ ... ]

> +	/*
> +	 * Each MPHY start-up sequence must begin with the PHY held in reset.
> +	 * The PHY may still be running here (host reset / error recovery), so
> +	 * first restore the register to its reset value (PHY_RESET =3D 1) befo=
re
> +	 * changing the SRAM configuration. No delay or readback is required
> +	 * between the two writes.
> +	 */
> +	writel(SCM_STATUS_PHY_RESET(1), ufs->reg_scm + SCM_STATUS);
> +
> +	/*
> +	 * The M-PHY firmware runs from the internal ROM:
> +	 *  SCM_STATUS.SRAM_BYPASS =3D 1
> +	 *  SCM_STATUS.SRAM_EXT_LD_DONE =3D 0
> +	 */
> +	writel(SCM_STATUS_PHY_RESET(1) | SCM_STATUS_SRAM_BYPASS(1),
> +	       ufs->reg_scm + SCM_STATUS);
> +
> +	/* MPHY reset configuration: vendor attributes set while PHY in reset. =
*/
> +	ret =3D ufshcd_dwc_dme_set_attrs(hba, ufs->soc_data->reset_config,
> +				       ufs->soc_data->reset_config_count);

[Severity: Low]
Does this need a readback of SCM_STATUS before calling
ufshcd_dwc_dme_set_attrs()?

ufshc and scm are separate MMIO blocks, and arm64 ioremap() uses posted
Device-nGnRE writes that are not ordered across peripherals. During host
reset or error recovery when the M-PHY is still running, the reset_config
DME writes could reach UFSHC before PHY_RESET lands in SCM.

A readl(ufs->reg_scm + SCM_STATUS) after the second write would flush the
posted write before issuing the UIC commands.

[ ... ]

> diff --git a/drivers/ufs/host/ufshci-dwc.h b/drivers/ufs/host/ufshci-dwc.h
> index 6c290e2721065..a62fa56355e95 100644
> --- a/drivers/ufs/host/ufshci-dwc.h
> +++ b/drivers/ufs/host/ufshci-dwc.h
> @@ -12,9 +12,17 @@
> =20
>  /* DWC HC UFSHCI specific Registers */
>  enum dwc_specific_registers {
> +	DWC_UFS_REG_BUSTHRTL	=3D 0xC0,
>  	DWC_UFS_REG_HCLKDIV	=3D 0xFC,
>  };
> =20
> +/* Clock Gating Enable: core generates the ufs_idle_ind signal. */
> +#define DWC_UFS_BUSTHRTL_CGE		BIT(12)
> +/* Low-Power Power Gating Enable. */
> +#define DWC_UFS_BUSTHRTL_LP_PGE		BIT(16)
> +/* Low Power - AH8 Power Gating Enable. */
> +#define DWC_UFS_BUSTHRTL_LP_AH8_PGE	BIT(17)

[Severity: Low]
Should ufshci-dwc.h include linux/bits.h for BIT()? The header currently
has no includes, so adding BIT() macros makes it no longer self-contained
and will break builds if included before linux/bits.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ufs-s32=
n7-v14-0-3de35659645a@oss.nxp.com?part=3D14
