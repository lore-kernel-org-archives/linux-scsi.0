Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627421;
	b=DPUzNRIPFfKkfhk7C3imAoZ84UCjQuD6dXKcVd8GzhzUgASl9AmkYU7gyI1pnkm8ZEvA
	 ZmpYItaDoXgUdn7mOeLfHMsapb51kb5mmrE/kRn5z4swKecX6hSEv83D0A5OAroTWUOuo
	 SuNd9zqRXW/EBLBKVbpDyaJ7gsjT0Ho8f//zK1g9fXFx+tfehUb1z0/DbnvdeQ4CZlUNz
	 6AxlyY38jgwj4iN1N6FWU3v1IzWFKG8ZVuMD22sLPkYZWAou2hoJU96AmfYfausoYj8XM
	 8q54FysCBX5WMn/t8lXBX/2DEiasqJze5dyVNYZntYWSkuTZ6itS+kGNBGdq51Nw6zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627421;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kqMahoCsXb7g8W9uC/AxnIWkEuo3sqde5qa9gl1fZrY=;
	b=ecKLO0h9CjPLWbS1nIvX7yrFYeNBDqtYSZl/2JOfh0bpZGIlzDeP4bndOTg8BRs9Cmii
	 PddYYu/65oeVRo81cyfxbJCOoG47g3SrI3hFJeNeMyfKYukI9+1OSTRun9QGoUEKMkLLX
	 IoBeN6AL2YCm/OydQilyUlSQqrSYYu3bX9c5GKc3XqFr2cSax/Umt+gtj0zZ7LmgyBB4z
	 Jz28xk/ikJep3x69+mCbeda5mrJY86X2+XxOoQBSq6xkW/At52S5HBXBUyCaaEC9JGmZR
	 WWLuYzsAyn7P/RhTAhmPjo+K4BGj7qg57aY1YRC9ZtsAJLYVgHx/S+az4eZN2CsfwFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjcfB9hY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2171D606A31F
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjcfB9hY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13161F000E7;
	Wed, 30 Dec 2026 10:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627420;
	bh=kqMahoCsXb7g8W9uC/AxnIWkEuo3sqde5qa9gl1fZrY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GjcfB9hYSfMb6nHprIl6w8aTw/cgliHUMiaKdqzxi8+5EyboodRSnbXDqMGiEq7ir
	 kNyt7j5f2E5VGHel39YB5aDLmc/H3bYhjxddom0bZzOtQg0+olMZVONWt+azJihulJ
	 zjFxHcCWy0mci78ABMrErgNMUgFZq1VHzMtX41hjBv50eJ4HcR2IEAFTBlrxINPJha
	 3b9FFtptTcU7eAP1u/ivS9ola5+06lW9OZPfcabpZcxWlpCYvRoStReGT/Dc0tUiZp
	 Bcu9/gB000hEqZst8rmuWZY24tDYFWNqUVzwb4Ok+FqvhuB2Jy6kYdVzR6SlypeK6H
	 GnFoqgfpIRpyg==
Message-ID: <sashiko-outbox-292706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] scsi: ufs: core: enable clocks before IRQ in EH
 prepare
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261230-b4-ufs-core-fixes-v2-4-7be11f7743e8@linaro.org>
References: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
 <20261230-b4-ufs-core-fixes-v2-4-7be11f7743e8@linaro.org>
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
Date: Wed, 30 Dec 2026 10:43:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: EH prepare skips IRQ on clock failure but still
  proceeds into EH
--

commit c1779bf407a0eeeea5913ddc93b27ef7a996fa71
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

scsi: ufs: core: enable clocks before IRQ in EH prepare

This commit moves ufshcd_enable_irq() after ufshcd_setup_clocks() in
ufshcd_err_handling_prepare() and skips enabling the IRQ if clock setup
fails.

> diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
> index 98fdf072d76f9..24a2b8f14ccf3 100644
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -6870,6 +6870,7 @@ static void ufshcd_err_handling_prepare(struct ufs_=
hba *hba)
>  	if (pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev) ||
>  	    hba->is_sys_suspended) {
>  		enum ufs_pm_op pm_op;
> +		int err =3D 0;
> =20
>  		/*
>  		 * Don't assume anything of resume, if
> @@ -6877,13 +6878,14 @@ static void ufshcd_err_handling_prepare(struct uf=
s_hba *hba)
>  		 * can be OFF or in LPM.
>  		 */
>  		ufshcd_setup_hba_vreg(hba, true);
> -		ufshcd_enable_irq(hba);
>  		ufshcd_setup_vreg(hba, true);
>  		ufshcd_config_vreg_hpm(hba, hba->vreg_info.vccq);
>  		ufshcd_config_vreg_hpm(hba, hba->vreg_info.vccq2);
>  		ufshcd_hold(hba);
>  		if (!ufshcd_is_clkgating_allowed(hba))
> -			ufshcd_setup_clocks(hba, true);
> +			err =3D ufshcd_setup_clocks(hba, true);
> +		if (!err)
> +			ufshcd_enable_irq(hba);
>  		pm_op =3D hba->is_sys_suspended ? UFS_SYSTEM_PM : UFS_RUNTIME_PM;
>  		ufshcd_vops_resume(hba, pm_op);
>  	} else {

[Severity: Medium]
If ufshcd_setup_clocks(hba, true) fails here, should
ufshcd_err_handling_prepare() bail out and propagate the error instead of
continuing?

Skipping ufshcd_enable_irq() still lets ufshcd_err_handling_prepare() call
ufshcd_vops_resume() and return to ufshcd_err_handler(), which immediately
performs unclocked MMIO reads via ufshcd_complete_requests() ->
ufshcd_tmc_handler().

If recovery then takes the reset path, ufshcd_hba_stop() writes
REG_CONTROLLER_ENABLE with clocks off and unconditionally calls
ufshcd_enable_irq(), defeating the if (!err) guard.  If recovery instead
skips reset, ufshcd_err_handler() sets hba->ufshcd_state back to
UFSHCD_STATE_OPERATIONAL while hba->is_irq_enabled remains false, stalling
future I/O.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-b4-ufs-cor=
e-fixes-v2-0-7be11f7743e8@linaro.org?part=3D4
