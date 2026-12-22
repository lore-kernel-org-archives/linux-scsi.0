Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943586;
	b=ayXV+LtcPZ/tIuZQdJYtqYjTIT+DTAuiy8ySOlbxgYggNO6570wpLEa0hyfyA4rOKgm3
	 Yj0TjVgrp3k9ctO8oVoVKs/khD/bIxa5I17ZNrBjYkKZp0PaDF2gtxqJvcsiv1RNJ4cpf
	 OFcSOs3khL8SX3XcHa5cGrVEzygYRrGFpy+shcVdr4JL2mU3AwstrwilvvsrMnpUQePtl
	 dogIRWVTi4sfwSczjbXj8vgCVWnR+XJdrdusNXpxzSrJ5iEqmQIczhtTkE4VTicRz1AZ9
	 k4sZFldnDOlrZkk1oPKer2WZw/22tWWyjmH7xmzuqaWBZZvuw5Fe7jnp9rI/cANb8mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kkyIQQWzhC/AtYUGz4wI6zwAiu9snFZ2gXObrSwfPv0=;
	b=0STEwWIiTcejBIy4voENTG8eMIoUO2XSRm7sBnSpjCnbS1QlDeTo19cteNtkiK8UmQnO
	 15GvRUC8Qs4TTS5yofRdMuQlIr7JyfxQ/Hrs3hN0Ue9CQe4lQ6L9i5XgA8yQPakLHgYDZ
	 fcNx2lgu2iBZ7gE07aw44bIqvxz4D8Fjv6zfyWJvsJYeL4csRisHCCawtGRQvq3JWDxTR
	 b2+dq+Jfq62e9ecWrfS9Mtvj5nPbGHEd2jpAdkVgmzdnUn7HvAXh6INqjdLgb9csU5Blc
	 Joqwkg7g/+x7y6XEYe1CnR0XiYoqJRBvy5PsG9UV0TwWTSTQtYb5gJ5CILjVyEhoi+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIu6R1iJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D099606A31A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIu6R1iJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9EBA1F000D9;
	Tue, 22 Dec 2026 12:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943585;
	bh=kkyIQQWzhC/AtYUGz4wI6zwAiu9snFZ2gXObrSwfPv0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KIu6R1iJdHPSzLXwU66tvO2vUQGRzHXAhbp5iz2E87RyBwnyebMVtx9PmZAQ+53RB
	 +btMM7OBDcx+4aN7yfwJfmdOkvnx042/4D3Bh7ZL4be/TmTBfLAB+WxajC2KIrY267
	 XVpzibN6KhnPTTIX7nqpjgCiCJpxqiUeyLOFR+oEUqlwk/OAsSv5b2apBu8bjQP10J
	 E+WyoZwiK+3V2QU54EkcbTE2Q2kbu9t8qNqneFfJ/P9Ybp6eX8d83ELkGETFjNkQCG
	 MCRFbRt4aokiB5A+4woq688aMefapJSTFwCJPRn0WIrVc3fC6Ako5UiwQEhMLGiSk/
	 glb/t97Pkp2Pw==
Message-ID: <sashiko-outbox-284299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] scsi: ufs: core: Activate suspended devices in
 PM error recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Po-Wen Kao" <powenkao@google.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222122110.689729-9-powenkao@google.com>
References: <20261222122110.689729-1-powenkao@google.com>
 <20261222122110.689729-9-powenkao@google.com>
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
Date: Tue, 22 Dec 2026 12:46:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: pm_runtime_set_active(hba->dev) bypasses genpd and
  variant resume
--

commit dae4f038cab46a8acc661dda12a1c6f3eb3d665a
Author: Brian Kao <powenkao@google.com>

scsi: ufs: core: Activate suspended devices in PM error recovery

This commit updates ufshcd_recover_pm_error() to activate hba->dev and
wlun_dev when they are suspended even if power.runtime_error is zero,
and transitions the HBA to UFSHCD_STATE_ERROR if PM recovery fails.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index aa920939e1dfb..4df28d819ed1e 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c

[ ... ]

> @@ -6964,44 +6964,65 @@ static void ufshcd_recover_pm_error(struct ufs_hb=
a *hba)
>  	struct scsi_device *sdev;
>  	struct request_queue *q;
>  	bool resume_sdev_queues =3D false;
> -
> -	hba->is_sys_suspended =3D false;
> +	int ret;
> =20
>  	/*
> -	 * Ensure the parent's error status is cleared before proceeding
> -	 * to the child, as the parent must be active to activate the child.
> +	 * Ensure the parent's error or suspended status is cleared before
> +	 * proceeding to the child, as the parent must be active to activate
> +	 * the child. A failed runtime resume leaves RPM_SUSPENDED with
> +	 * runtime_error =3D=3D 0.
>  	 */
> -	if (hba->dev->power.runtime_error) {
> -		/* hba->dev has no functional parent thus simplily set RPM_ACTIVE */
> -		pm_runtime_set_active(hba->dev);
> +	if (hba->dev->power.runtime_error || !pm_runtime_active(hba->dev)) {
> +		struct device *parent =3D hba->dev->parent;
> +
> +		if (parent)
> +			pm_runtime_get_sync(parent);
> +		__pm_runtime_disable(hba->dev, false);
> +		ret =3D pm_runtime_set_active(hba->dev);
> +		pm_runtime_enable(hba->dev);
> +		if (parent)
> +			pm_runtime_put_sync(parent);
> +		if (ret)
> +			return ret;
> +
>  		resume_sdev_queues =3D true;
>  	}

[Severity: Medium]
Can calling pm_runtime_set_active(hba->dev) on a suspended HBA leave its
genpd and host-variant runtime PM state out of sync?

When a runtime resume fails (such as in ufshcd_err_handling_prepare()),
genpd_runtime_resume() rolls back with genpd_stop_dev(),
genpd_power_off(), and genpd_drop_performance_state(), leaving
performance_state at 0.

Because pm_runtime_set_active() does not invoke genpd_runtime_resume(),
forcing hba->dev to RPM_ACTIVE after ufshcd_reset_and_restore() leaves
the controller running without genpd_start_dev() or its required-opps
performance-state vote.

On the next genpd_runtime_suspend(), genpd_stop_dev() runs a second time
without an intervening start, and genpd_drop_performance_state()
overwrites gpd_data->rpm_pstate with 0 permanently.

This also bypasses custom host-variant runtime_resume callbacks such as
ufs_rockchip_runtime_resume(), leaving resources like host->ref_out_clk
disabled and causing an unbalanced clk_disable_unprepare() on the next
runtime suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222122110.6897=
29-1-powenkao@google.com?part=3D8
