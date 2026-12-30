Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628325;
	b=A3ABV6DLulT+YalNUzix+zSCjHpspTozYMzJF6quNYNEnUdDGz/M4q9IryiKyTaxsD5G
	 rE99MfFPJFr7OWg3PHX3HvJm9vmlBKkmkqbzg4ZoXSAqX/MSG/yCNshy36p6UKzp6TpW2
	 T/u/6NzEG6XdWB+6nWR6BsyOZyBmOS3FGRNB3DzsLcJkowcBdRQUgKBc9tL54IcaSekgL
	 k+iNVBqGAe4K0du5rH5TAMChX1p9C4+0XbmyXSgs6Um6+lOKWNhrKiYsvZ19SSBzHuvuC
	 zygzsy93pJh9QA7nzbCA7bPlzN1Vcr+dITj+Hb8HMRTgeTsqwH2EAuvA2O72G4pR9iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=36e6DmIuWWZAex1EXCIjw4hHK3zazzoxnnq3oCff7Qc=;
	b=FWpUaUk3yNCcCGS19DaCKxHQJZzwDgIG9AFku56rYblgGF8YO6iOWz4+oy8XNd6PAi7g
	 OGYeAon8Q59QrkTJHIqwfvqutvYfeKqSH3FXRIVzihC/GqTYlaG6G/j5ohsXYowC4PE8L
	 /0VZcZOVgzZBEbHwexE/lo5FJ/6q6onWSQuVJ0q/Z/sksuKmPZCdNR+xABZG8NMBa1AVw
	 hWKD6evZZfvY3e00+JFuggN8wAfMXS7bbrA+2H1oAOYgUYeTZibNfVsLjPPZzumcBl+fv
	 zZ1UV816CnGjWp3knrXgctGC52butfmWZ/GSNahvd5zuVtSAPzmuHK2zeuaBJFSGHcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mKcm4li/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D496C606A31F;
	Wed, 30 Dec 2026 10:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKcm4li/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F4FF1F000D9;
	Wed, 30 Dec 2026 10:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628325;
	bh=36e6DmIuWWZAex1EXCIjw4hHK3zazzoxnnq3oCff7Qc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mKcm4li/QY0yA7+V60g5w/68/RqWaeLsciTXYQcUpzc9+Q6cJk8c7Hzpl6/iiwRYT
	 21urJXs4WYgGl7JPOFh6/fkAq+I/tImVnImPAtrNzvnsKqFKP6L/BtS4rjiaHcXyQ8
	 UNcShqQYbbzxdjGmzahTELgqcg45HT1tx0WLEhzCudBKUwvxtu4haKQwcP5xROGdVS
	 L1qUv698o6Bu/dKWx/OEKheRjK/0UmId2lp2UvYYaZm0vfTnDA1J+Tf9QXziqvrAsd
	 Uq9PokJaDar6MqurwWHDpHm/8WQL/UlYuxcyLCL3dDPGt2rweWHmwq2zxp0qt1BiTw
	 SC8SPis/ezE0w==
Message-ID: <sashiko-outbox-292732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/15] scsi: ufs: dwc-google: enable runtime PM
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-blazer-ufs-v2-13-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
 <20261230-blazer-ufs-v2-13-e7a333deffb9@linaro.org>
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
Date: Wed, 30 Dec 2026 10:58:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: dwc-google: shared IRQ enabled before aux clock on
  resume failure
--

commit 245c030023f8b3278042c156753b9588ab9a9e1d
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

scsi: ufs: dwc-google: enable runtime PM

This commit enables runtime and system PM for the Tensor G5 UFS glue
driver, gating the aux clock when the link is not active and asserting
the reset GPIO on link-off suspend.

> diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc=
-google.c
> index 04c4cd6242364..0bca8346eb406 100644
> --- a/drivers/ufs/host/ufs-dwc-google.c
> +++ b/drivers/ufs/host/ufs-dwc-google.c

[ ... ]

> +static int ufs_dwc_google_pm_resume(struct device *dev,
> +				    int (*resume_fn)(struct device *dev))
> +{
> +	struct ufs_hba *hba =3D dev_get_drvdata(dev);
> +	struct ufs_dwc_google_host *host;
> +	int ret;
> +
> +	host =3D ufshcd_get_variant(hba);
> +
> +	ret =3D ufs_dwc_google_enable_aux(host);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * Leave aux enabled if resume fails so error recovery cannot enable
> +	 * the shared hba->irq while aux is gated. host->aux_enabled keeps
> +	 * subsequent enable and disable calls idempotent.
> +	 */
> +	return resume_fn(dev);
> +}

[Severity: Medium]
Can error recovery still enable the shared hba->irq while host->aux is
gated if ufs_dwc_google_enable_aux() itself fails here?

If clk_prepare_enable(host->aux) fails on runtime resume, this returns
early with host->aux still gated and sets runtime_error on hba->dev.
In ufshcd_err_handling_prepare(), pm_runtime_get_sync(hba->dev) then
fails without invoking ufs_dwc_google_runtime_resume().

Because host->aux is not in hba->clk_list_head, ufshcd_setup_clocks()
returns 0 and ufshcd_err_handling_prepare() unmasks the IRQ before
ufshcd_vops_resume() tries to re-enable host->aux:

drivers/ufs/core/ufshcd.c:ufshcd_err_handling_prepare() {
    ...
	if (!ufshcd_is_clkgating_allowed(hba))
		err =3D ufshcd_setup_clocks(hba, true);
	if (!err)
		ufshcd_enable_irq(hba);
	pm_op =3D hba->is_sys_suspended ? UFS_SYSTEM_PM : UFS_RUNTIME_PM;
	ufshcd_vops_resume(hba, pm_op);
    ...
}

Any shared interrupt arriving before ufshcd_vops_resume() enables
host->aux (or after a second enable failure, whose error is ignored) runs
ufshcd_intr() and reads REG_INTERRUPT_STATUS while host->aux is gated,
risking a bus timeout or SError.

Driver unbind via ufshcd_pltfrm_remove() has a similar gap after a
runtime-resume aux failure: it ignores the failed pm_runtime_get_sync()
and runs ufshcd_remove(), accessing controller MMIO and calling
ufshcd_enable_irq() in ufshcd_hba_stop() while host->aux is still gated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-blazer-ufs=
-v2-0-e7a333deffb9@linaro.org?part=3D13
