Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254222;
	b=DIYlFWELc3sYYYEnc/VpPa5sWErfCsx8OwpwNZmQVWMthuGgCj0odQ41yKvLh9uxPLqJ
	 sDTiovwYvJrMICWKm1lXlfG16L7e+8zat15hDR3tvqCOVXhVVeds6dwOuhjlazV56hbSn
	 dI7zoYVKJdrgTyk/blLPNcmaF06gg7e4WzusnEiSkcl7zyLRThSHFUC44pQ6VsVg9mPXI
	 ikN+c+xkTs6RcvrKwZvqi5ssNfFS4QY/IB/Slo4Mdcr5QFWDK7bFfqjs1ApnXtVwmn4oX
	 unU3y+9kO4VOEa42thYNOl3qAQmBIL6HC9MDPIUHQS/UeRCtqfaSH+GOV0IH0SQB3ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2nva7++oXLStZKJyJqPD2kbqMfbTPXfL8w9T40FM8g8=;
	b=YIfr7fmXbfvdWv8SzXnggZID6/6osLCgjmBRowSv2QfT8DzYtnRTGzGWOiNKMtSG+/Af
	 VMS8SESezYEoE/GJxlHLrgLXBumjbHATnvgeSvL/zNZre3VzRoQtKOxuh/pNRmA1rnVm8
	 SE2m4KOIcVryKE2a1NfShHBOUGEij8LZY+Yf5v8JS54pAZ/zPshCvEZyUO10c1PruPFW7
	 lVt6JZurZRnbJr7gkfyEG2eP5ooXQxRt2LX3Q8ggWzWI+3Y6Ige0nygHNCHvoVY9qUn5F
	 2RwBfbonT7iYeFIQVVTrwX+s8PQdJKtkT/CtfOi+sCRkU6Wec3KKykVMCmNrUCwg3nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qd3lnFxn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F8D606A32D
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 13:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qd3lnFxn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCE0B1F01563;
	Mon, 14 Dec 2026 13:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254222;
	bh=2nva7++oXLStZKJyJqPD2kbqMfbTPXfL8w9T40FM8g8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qd3lnFxnPidSbsNbDHG+DWwvB3yjbIF9K7Y9j4vaxJTgizkPVdxgxh8GdD1x+DKeO
	 tMKQNzc0KComk42DQi6e7GDQUe87WBIzvcniueoREcrSF5asqHOE6tJBNQEoydQX4Z
	 hj/Dtvc0fU2FbQKcWGgVj4uLLKXsxViEZ28rolJFid6su0+bsCjLb30C1giRv3q/PW
	 ZVvGVG8ZDQ0q5DQEcWyazAS1fpSdsChqyg9hluArGPSynxIwnpt9erjUwCQMGh+K12
	 8yM/3TeAJoqXw3M/7aataK9h+CHuI/+Ip5BEXdCA+WrPuq1togRsXNS3I/DfjNn6im
	 +lyF0oPXpXyAw==
Message-ID: <sashiko-outbox-268569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] scsi: ufs: exynos: Fix Auto v9 PCS lane programming
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chanho Park" <parkch98@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261214-exynosautov9-ufs-host-v1-6-e191348a384b@gmail.com>
References: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
 <20261214-exynosautov9-ufs-host-v1-6-e191348a384b@gmail.com>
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
Date: Mon, 14 Dec 2026 13:17:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: ufs: exynos: pre_link() errors from Auto v9 PCS setup
  are discarded
- [Low] scsi: ufs: exynos: exynosauto_ufs_config_pcs() mixes
  guard(mutex) with goto
--

commit 0c37edbc9211375c3c89318ea7090ced802d73f5
Author: Chanho Park <parkch98@gmail.com>

scsi: ufs: exynos: Fix Auto v9 PCS lane programming

This commit drops EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX for ExynosAuto v9,
updates the PCS clock period and line-reset arithmetic, and extracts
exynosauto_ufs_config_pcs() to hold phy_lock and handle DME errors.

> diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
> index 0424edede80d0..030457e6365c4 100644
> --- a/drivers/ufs/host/ufs-exynos.c
> +++ b/drivers/ufs/host/ufs-exynos.c
> @@ -295,58 +295,103 @@ static int exynos_ufs_get_available_lanes(struct e=
xynos_ufs *ufs)
>  	return 0;
>  }
> =20
> -static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
> +static int exynosauto_ufs_config_pcs(struct exynos_ufs *ufs)
>  {

[ ... ]

> +	/* Keep another link startup from closing the override mid-sequence. */
> +	guard(mutex)(&ufs->phy_lock);
> +	ret =3D ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x40);
> +	if (ret)
> +		goto disable_override;

[ ... ]

> -	ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x0);
> +disable_override:
> +	err =3D ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x0);
> +	return ret ? ret : err;
> +}

[Severity: Low]
This isn't a bug, but exynosauto_ufs_config_pcs() mixes guard(mutex)
with goto-based error handling (disable_override).  Could this either
use explicit mutex_lock()/mutex_unlock() or move the lane programming
into a helper called under guard(mutex)?

> +static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
> +{
> +	struct ufs_hba *hba =3D ufs->hba;
> +	int ret;
> +
> +	ret =3D exynos_ufs_get_available_lanes(ufs);
> +	if (ret)
> +		return ret;
> +
> +	unipro_writel(ufs, get_mclk_period_unipro_18(ufs), COMP_CLK_PERIOD);
> +	ret =3D exynosauto_ufs_config_pcs(ufs);
> +	if (ret)
> +		return ret;
> =20
>  	ufshcd_dme_set(hba, UIC_ARG_MIB(PA_LOCAL_TX_LCC_ENABLE), 0x0);

[Severity: Medium]
Does returning an error from exynosauto_ufs_pre_link() actually stop
link startup when a PCS DME_SET fails?

exynos_ufs_pre_link() ignores the return value of
ufs->drv_data->pre_link(ufs) and unconditionally returns 0.
ufshcd_link_startup() also ignores the return value of
ufshcd_vops_link_startup_notify(hba, PRE_CHANGE).

On a DME error, exynosauto_ufs_pre_link() returns early without setting
PA_LOCAL_TX_LCC_ENABLE or 0xa011, yet exynos_ufs_phy_init() and
ufshcd_dme_link_startup() still proceed with partially programmed PCS
lanes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-exynosauto=
v9-ufs-host-v1-0-e191348a384b@gmail.com?part=3D6
