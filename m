Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628642;
	b=wd57IQxM/ehj4udPly2G9A8cj+X0rQJgz/tr9Uee3pSff/WAKKHGoGsBIoJ6oscoRonx
	 ofjowA2NOsguWmf1ic4mFHk2ZVqvNvB45H1GU9/cd4hTT5xCnO4vzbq04/gN0Hs/pyhu2
	 HNXJFJo4lQZI64xK+hNTVS2qhbhQ1t51uWSeWSNJmaCG3I6vyaLPmfTpFUQeCXT6qa7f5
	 Wyde9qRo+iVhlQ2lWTWkPNtAVSWQtHOfs91qv+a0KJ8ROEgvj9qjIcgoe2zYNm40B2fOb
	 kOFn/mQPNF2POrYX5Y+ryBi0TSAZB7m7zEP667xeiTgqrkiAbnaj2dKE71jFIZwZyTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628642;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f0c+ALYK+zs/L0fMRUFw2MgmD1trvffbPuo7lZsJpIM=;
	b=hVRyVC24Sk1xWSBO8JdofyPKX5cIoTl6VV/5SxWZvrR9DhBRly6Lha2bwLfA5HS4CF5I
	 vycd2UkPpVtM+4svK2EZH0IjKQWsk8Uk5XLARxVIuM7lqyZnza8H9RxdRrUun2DBVcmF8
	 aOSEuzCpKo8zTpztQJyOCEpS1B+dIHSa673mFVLJORhPS7zbJWfeo99CGtgeX70zwd3PW
	 ZEurQHQTJqp9GlGXiuBtYfLcnAbepKx0rzEVsE0Nn/Tad+kHmVTpCAGd+wbf+3v4oG+sJ
	 M0FMRCYHGNzS+B4o2N6ZJM0wmUqq61xxtHR5xJDUxfPzis9/XkxKhAiKbMAo53ooHVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CP1ZNCSl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F68606A31F;
	Wed, 30 Dec 2026 11:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CP1ZNCSl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E965B1F000D9;
	Wed, 30 Dec 2026 11:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628642;
	bh=f0c+ALYK+zs/L0fMRUFw2MgmD1trvffbPuo7lZsJpIM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CP1ZNCSlUF9EB2eC5tvmMy0tdttzINs88csEsi2+YhTc6cs8PsGl7Hp0BTC5nsrrK
	 VojfUPdj7Obd/tCuD8JUc7Nu02ElTinDIL/+S6CSPyfcjM/9hrhdmalT7wt847E4ae
	 6qyfQ12tcR2vUvSVWpPzZbiHeGzwIn58TWBC7xcYJFENUGyMhdP0ibafmAHwG/jIQK
	 GVXZjBZg32d6aQ5eiffMMgaKvrxBQp8lqZyEmFQONYzrODuw9OZK3TSec82wayK6Ng
	 zynUVDjbWopapW0FjRFbhUoEtt2DBZEQQgY5gf/RErUwhXuZ8cDYNLKHG9dqA/kfDb
	 Gjq2Nb5JlU40g==
Message-ID: <sashiko-outbox-292741@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/15] scsi: ufs: dwc-google: enable per-queue MCQ
 IRQs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-blazer-ufs-v2-14-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
 <20261230-blazer-ufs-v2-14-e7a333deffb9@linaro.org>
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
Date: Wed, 30 Dec 2026 11:04:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: dwc-google: cpuhp cleanup skipped after
  ufshcd_wl_shutdown()
--

commit 57c13f7470b729e2bef087fb7beb6a192ebf5311
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

scsi: ufs: dwc-google: enable per-queue MCQ IRQs

This commit adds per-queue MCQ completion interrupt support for Tensor G5,
requesting one interrupt per non-poll hardware queue and using a CPU
hotplug callback to maintain per-queue IRQ affinity.

> diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc=
-google.c
> index 0bca8346eb406..bba31304ff62b 100644
> --- a/drivers/ufs/host/ufs-dwc-google.c
> +++ b/drivers/ufs/host/ufs-dwc-google.c

[ ... ]

> @@ -241,7 +330,17 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
>  static void ufs_dwc_google_exit(struct ufs_hba *hba)
>  {
>  	struct ufs_dwc_google_host *host =3D ufshcd_get_variant(hba);
> +	unsigned int i;
> +
> +	if (host->cpuhp_registered) {
> +		cpuhp_state_remove_instance_nocalls(ufs_dwc_google_cpuhp_state,
> +						    &host->cpuhp_node);
> +		host->cpuhp_registered =3D false;
> +		for (i =3D 0; i < host->nr_cq_irqs; i++)
> +			free_cpumask_var(host->cq_irqs[i].affinity);
> +	}
> =20
> +	ufs_dwc_google_enable_cq_irqs(host, false);
>  	gpiod_set_value_cansleep(host->reset, 1);
>  }

[Severity: Medium]
Can host->cpuhp_node remain on the global CPU hotplug list after devres
frees host?

During system shutdown or reboot, device_shutdown() runs
ufshcd_wl_shutdown() on the child SCSI WLUN, which clears hba->is_powered.
If the platform device is then unbound or the module is unloaded before
the system halts, ufshcd_hba_exit() skips ufshcd_vops_exit():

CPU0 (shutdown)               CPU1 (unbind / rmmod)
device_shutdown()
  ufshcd_wl_shutdown()
    hba->is_powered =3D false
  device_unlock(...)
                              __device_release_driver()
                                ufshcd_remove() -> ufshcd_hba_exit()
                                  /* !hba->is_powered: skips vops->exit */
                                devres_release_all()
                                  kfree(host)  <-- cpuhp_node still linked

A subsequent CPU online transition hits a use-after-free on host and
host->cq_irqs in ufs_dwc_google_cpu_online(), module unload triggers
WARN(!hlist_empty(&sp->list)) in __cpuhp_remove_state_cpuslocked(), and
the affinity cpumasks leak under CONFIG_CPUMASK_OFFSTACK=3Dy.

Registering a devm_add_action_or_reset() callback in
ufs_dwc_google_init_cq_irq_affinity() to remove host->cpuhp_node and free
the affinity cpumasks would ensure teardown runs before devres frees host
regardless of hba->is_powered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-blazer-ufs=
-v2-0-e7a333deffb9@linaro.org?part=3D14
