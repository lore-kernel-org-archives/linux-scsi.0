Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254160;
	b=LPU7xRcmiGTPd6eAsVmsBNEkdYKsmBVZ6LrEpJiqKNryCWUMaMUs9eckZXodT+ZHoais
	 CRpvIuxkzPmqAd6Lgl0lF5LZXera4/f8T4x/UGvaiRAMhfRQP3XcWzLw2sxfAzb/MxSvY
	 7D61FGx2k40dzB345gnxASFQ2GeQq2GCfR76smagVoQcOY96OX8dMLRInCVO9EotqZTQT
	 OrBb+6flSFnr+ozbrh9cMFLviClo9+7uSgbhN3CutIvgFjqNpdp8RyhE3VSnuEjEVnyZF
	 blUFOWk+sxSEM11tjAexLmAlD0meQhMajWRufXSfKRWQd7+5s5ioiq7PbFe8xcP7h3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254160;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jqvKDOxrr7VMP0jGyluwTlcJ9G4RImQcz3yVTxwZOV0=;
	b=OWDCkFTNRRCY14AojpzmriZ6EAx0IXv8u3awB/cLwU/jW9DzYj2yjhG8ZaFCo9kNTjlm
	 y6JRP02fSHHtSMZRMYyPp+1O0n7Jm6V16RbCmw6j7ZQMXqUmwLt9crb6zO09/Iubqxcd4
	 8m3pnGVs0TdtyLB2jQVjACVBHb9HoVFxcjwbrQqtConHiMgaWL8at/pMJ7RI0AJx15sqX
	 zPuDrWfj0RvQ+NI5BhuOcMagIj6HUNyjlJWkn2dO2VmcsjikrTJ/FJN7zL8gVjmhnMDb2
	 LJmTC0OO+8gE73WODHrEyvmClBrjbnrFIlUCWLVvKnNFb9gQiuAfa1JTbnSfZ1neTtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIwz25zt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41934606A31D
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 13:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIwz25zt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C64E1F00936;
	Mon, 14 Dec 2026 13:15:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254159;
	bh=jqvKDOxrr7VMP0jGyluwTlcJ9G4RImQcz3yVTxwZOV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gIwz25ztfMVZNOdA+79+nsUZcd35f1pnRE9ZzNEtkErV0DUFCLlhudA7E4b3TNJxf
	 ZY9d+tNxlrGCfd/QuqxomHZUyhPncDPZ4XRghpdSHP2aeJc9RtNU5ifgJ7b7gSx+eg
	 VOPpba9X5VELWVlx2H9D5fWUgfPibqojBPdWOBQ+AzDkezU67tF3DBNSYCsc8GQId3
	 Bwmt7mxWEYLklFLJcs9IkIRP8VpXf/bQwg9lNMwkrVzlC2bLc8VmIpgoQoEiWlvUyl
	 k+HK8I1647QMLRze5c6DydTKKzvQ47WEyMGGPzh0P7LFat+iiO4OlUOw7PLFscREoX
	 yc2uv2tsFI00A==
Message-ID: <sashiko-outbox-268568@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] scsi: ufs: exynos: Gate Auto v9 HCI clocks while
 the core clock runs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chanho Park" <parkch98@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261214-exynosautov9-ufs-host-v1-4-e191348a384b@gmail.com>
References: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
 <20261214-exynosautov9-ufs-host-v1-4-e191348a384b@gmail.com>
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
Date: Mon, 14 Dec 2026 13:15:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: exynos: quirk in exynos_ufs_setup_clocks() skips
  Exynos7 and FSD
--

commit 688d80ce897cfa9da939fd469b1a0e0b265a9f33
Author: Chanho Park <parkch98@gmail.com>

scsi: ufs: exynos: Gate Auto v9 HCI clocks while the core clock runs

This commit splits internal clock gating out of exynos_ufs_setup_clocks()
into exynos_ufs_control_clocks() and adds EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK
for ExynosAuto v9 so its internal clocks are gated on PRE_CHANGE and ungated
on POST_CHANGE.

> diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
> index 7aaabc5183c0a..9467077aa6311 100644
> --- a/drivers/ufs/host/ufs-exynos.c
> +++ b/drivers/ufs/host/ufs-exynos.c
> @@ -1142,23 +1142,36 @@ static void exynos_ufs_config_intr(struct exynos_=
ufs *ufs, u32 errs, u8 index)

[ ... ]

> +static int exynos_ufs_setup_clocks(struct ufs_hba *hba, bool on,
> +				   enum ufs_notify_change_status status)
> +{
> +	struct exynos_ufs *ufs =3D ufshcd_get_variant(hba);
> +	enum ufs_notify_change_status phase;
> +
> +	if (!ufs)
> +		return 0;
> +
> +	/* On Auto v9, the vendor HCI registers require a running core clock. */
> +	if (ufs->opts & EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK)
> +		phase =3D on ? POST_CHANGE : PRE_CHANGE;
> +	else
> +		phase =3D on ? PRE_CHANGE : POST_CHANGE;
> +
> +	if (status =3D=3D phase)
> +		exynos_ufs_control_clocks(ufs, on);
> =20
>  	return 0;
>  }

[Severity: Medium]
Should the POST_CHANGE / PRE_CHANGE ordering apply to all Exynos variants
rather than being gated on EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK?

Exynos7 and Tesla FSD also bind core_clk to hardware gates
(ACLK_UFS20_LINK and UFS0_TOP0_HCLK_BUS) that clk_disable_unprepare()
turns off.  On shutdown, the else branch still accesses HCI_CLKSTOP_CTRL
and HCI_MISC with core_clk off, risking the same stalls or dropped writes.

No other Exynos variant relies on the old ordering, so dropping
EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK and using POST_CHANGE on enable and
PRE_CHANGE on disable unconditionally would fix Exynos7 and FSD as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-exynosauto=
v9-ufs-host-v1-0-e191348a384b@gmail.com?part=3D4
