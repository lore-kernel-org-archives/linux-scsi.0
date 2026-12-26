Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274239;
	b=Vm8fIXHQfEyhu313DArLFuYnCfV6ynZrjMPixL83gYwsGIZReWto/LNFchUNQaLdiqdS
	 dHDgCYin0d8S/RuOEWn+lR9M/4hLWPqiDXLCZ8D26vK4d20oBuRgjaOYwVKKbHY4cr1Xx
	 +kmfAf2x868TAhPU1b5VuUG7BvfxxeQ/c70xA7w2/a1XCyqV2At90dEweM1J2MuUFG6ls
	 i6UlBEwTUeJXj4YeRC+jCJfhTrdV022YuvBeC0RAYbzZGzsY6Zmd9ePzgdNZiz9/MAj70
	 Vow5ijMamoPaj2akVXBpDMCRfYf9lxjuJO94v6bFvg+iaLocgzoQ1Gtb+hOxcE1leTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KWA0WCCxcMeaeW1jounaz0GuFCDKMFL6fm9wA03PX9k=;
	b=BN9aOCKBsShxR0ZOL1XlHIEOqGPuh7UxWF/lbcPr/ohUNDbm0F79vejOGVVtowsb9FEU
	 9wsHnzy57mrqdekcrXZdkLvu733CaItOWHuaoy1NxhP/c38h7znxACnyem8+WlUfI4wrL
	 Qe6Ur/OcZI9YS4GXeoBP/5uTjeXjx9tR7PI0PkcFREJn1JzC2hzLGnrNTF2aintpaPKzt
	 gw9H61yWHvsNiikYCqLKMOiAl0AmEGEhpVm2u3cbTrBf6tJP7LkQYTh64EoX7DCfAYkJ4
	 3+zqDdNWonjjHy50VIu0pTP5rUMuf5AHSpQ0mcTRhpC6REj7ApRsAkrSgvI9i3LyGeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJ5yZriH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876D0606A31A;
	Sat, 26 Dec 2026 08:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJ5yZriH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4F21F000D9;
	Sat, 26 Dec 2026 08:37:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274239;
	bh=KWA0WCCxcMeaeW1jounaz0GuFCDKMFL6fm9wA03PX9k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gJ5yZriHQvHxfyDCxUen+CPlQjBwhmghQ6WlHj6IhYss9AOTROTYLeBs64TXxoG1Y
	 YyiAz1ASQ4FPz0d7XMQrjYdufKEIPRauMtQKiJpwpbbHOthwf2RcZS+ucIpxuod8iF
	 3I9NKP6JwWWgEy6b0Qw68tzZiKBUdfbO6kAWg+DM0WVzKXCACLN2lic6R4+kQBnyJ4
	 ZAtKcA8Y+BSh3E5ceiN1+zsZcC1h7lOtFkXG6maNEt2yJR6PPFnHBawZLOKZfz5LpE
	 goeJ3RxEa7WVnS09n+hr7wq5q3l80BDME0NeZZlN+7BHibTUTNSiFbnLGL3xgC+P8j
	 yEpphWk7nFEoQ==
Message-ID: <sashiko-outbox-288761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/15] scsi: ufs: dwc-google: enable runtime PM
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-blazer-ufs-v1-13-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-13-b40144510d55@linaro.org>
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
Date: Sat, 26 Dec 2026 08:37:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: dwc-google: shared IRQ enabled before aux clock in
  error recovery
--

commit 11f24546b1453b6b0d198e25d59d24571d4fbf25
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

scsi: ufs: dwc-google: enable runtime PM

This commit enables runtime PM, system PM, and shutdown handling for the
Tensor G5 UFS glue driver, gating the aux clock when the link is inactive
and asserting the device reset GPIO when suspending to link-off.

> diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc=
-google.c
> index e6d184c32574b..f43fb779b6c08 100644
> --- a/drivers/ufs/host/ufs-dwc-google.c
> +++ b/drivers/ufs/host/ufs-dwc-google.c

[ ... ]

>  static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_=
op)
>  {
> +	struct ufs_dwc_google_host *host =3D ufshcd_get_variant(hba);
> +	int ret;
> +
> +	ret =3D ufs_dwc_google_enable_aux(host);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can error recovery enable the shared hba->irq while host->aux is still
gated?

If a runtime resume fails in ufs_dwc_google_pm_resume() before the link
becomes active, host->aux is disabled again and the PM core records
power.runtime_error.  When ufshcd_err_handler() later runs
ufshcd_err_handling_prepare(), pm_runtime_get_sync(hba->dev) fails without
invoking ufs_dwc_google_runtime_resume(), leaving host->aux off.

ufshcd_err_handling_prepare() in drivers/ufs/core/ufshcd.c then enables
hba->irq across sleeping regulator calls before reaching
ufshcd_vops_resume():

ufshcd_err_handling_prepare()
  pm_runtime_get_sync(hba->dev)     /* runtime_error set; host->aux off */
  ufshcd_enable_irq(hba)
  ufshcd_setup_vreg(hba, true)      /* may sleep */
  <hardirq>
    ufshcd_intr()
      ufshcd_readl(hba, REG_INTERRUPT_STATUS)  <-- aux clock gated
  ufshcd_vops_resume(hba, pm_op)    /* enables aux; return value ignored */

Because hba->irq is registered with IRQF_SHARED on a shared multicast
aggregator line on Tensor G5, a shared interrupt in that window runs
ufshcd_intr() and reads REG_INTERRUPT_STATUS with host->aux gated, risking
bus timeouts or an SError.

In addition, ufshcd_err_handling_prepare() ignores the return value of
ufshcd_vops_resume(), so if ufs_dwc_google_enable_aux() fails there,
hba->irq remains enabled and error recovery continues with host->aux still
disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-blazer-ufs=
-v1-0-b40144510d55@linaro.org?part=3D13
