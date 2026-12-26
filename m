Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274202;
	b=wnDE08rAZqZVZ57883cVyXOYMuU0Nj/LmDcKeLqDye17b708QPoAwFFEK5hhaI/KGbPv
	 4F8SJkFjWdTPLTEWGxKAWyw1zrh9h1VZxZ0FDvrXUi9N86Uf15hBeGGRm/sldEk6ihkZd
	 mnZ4nzEuWwC05ciKuLJCGCCNNwe/CLQT4SJ5kBg0VF5xVMgLvtJ2s/GOfWH6nJVeypArR
	 knXhSGK9xXlTT4D0jy+hcO87QH6ZhpjsiHboEzZI/y3cDUHjLcCwE6oI5egaZh6E9xNAg
	 nxkaCqvbOIMUTVR8k+9QFEaOp5++iYcOVN0pxR649edurljSr5f+FGZvAAS612b7bcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274202;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x7ntNP68hqcRyYWwxGbivShMv6YMpjdkznFocmAKdM0=;
	b=ZC9FEZPA80Hgt26nTJNctRQdJuMsVnfDPK+RqZqYzfwPNGMTeOINAUttp5t6ueZo1WK2
	 06r4io4A13r5gpDj52c+06R2RJzmB3PF7+lPql3Wa1nUla96pNAufqyQhIgwuDb0i9FDt
	 mFfUtRNBLgUcw8DKrhj314nqTeiWCRil/Wi/5MlG1YdC+2aLeADDeL2puKscKCHijEzl7
	 p8c6SZtSzJRK/q0OaRLYMElapnzJ0WWBowO33WlnApQmQvwZDCI5mUd2v5Prwk3g96ppg
	 +PKYY9TPi5xa1rBpEHs4s32q45TKHi1aqXhLvL9trzZnDUFEg3i9shp+uft8KKS2rNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUULDUd1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3E7606A31A;
	Sat, 26 Dec 2026 08:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUULDUd1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E33F1F000D9;
	Sat, 26 Dec 2026 08:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274202;
	bh=x7ntNP68hqcRyYWwxGbivShMv6YMpjdkznFocmAKdM0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WUULDUd1aYyQ6plGijWjJPsRpCRfGW0oQnSP00sfANToVEgtmt36fXwdS/3ibiTvH
	 U9kqarVKY8EuturFV/NAVMtMNxSQAdPVumBo4vGMI6XyJ7qB23z+Dks1KWXqbcBzGk
	 laLHS2+dRQBTAytjVCw6fpihdVIEyRkSMSz6CA9ql5OrKh+ShOggcJll2MndcnO5jp
	 i7jLXD9yy4GLGHrL3WaYL4E4P/ePlJS2Ftd7SBM9lUBr6qoSYz/fp8SdKs99s8N8oT
	 mNKzyscejp1QUT+bxkiXbpnIJt9nha2ngz3BcC4g9wBocQjUkTcU+VCHcznAFGbH/S
	 sjvx8AMkc5STQ==
Message-ID: <sashiko-outbox-288759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/15] scsi: ufs: dwc-google: enable per-queue MCQ IRQs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-blazer-ufs-v1-14-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-14-b40144510d55@linaro.org>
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
Date: Sat, 26 Dec 2026 08:36:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: dwc-google: CQ IRQ affinity lost after suspend or
  CPU hotplug
--

commit 2ffff4b01914a0680d11f881347d87f6b4f38232
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

scsi: ufs: dwc-google: enable per-queue MCQ IRQs

This commit adds per-queue MCQ completion interrupt support for Tensor G5,
mapping each non-poll completion queue to its own interrupt aggregation
group and steering each IRQ to the CPUs mapped by blk-mq.

> diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc=
-google.c
> index f43fb779b6c08..f706427fa373c 100644
> --- a/drivers/ufs/host/ufs-dwc-google.c
> +++ b/drivers/ufs/host/ufs-dwc-google.c

[ ... ]

> @@ -485,6 +685,90 @@ static int ufs_dwc_google_op_runtime_config(struct u=
fs_hba *hba)

[ ... ]

> +static void ufs_dwc_google_set_cq_irq_affinity(struct ufs_hba *hba)
> +{

[ ... ]

> +		cpumask_and(mask, mask, cpu_online_mask);
> +		if (cpumask_empty(mask))
> +			continue;
> +
> +		ret =3D irq_set_affinity(host->cq_irqs[i].irq, mask);
> +		if (ret)
> +			dev_warn(hba->dev, "failed to set CQ%u IRQ affinity (%d)\n",
> +				 i, ret);
> +	}
> +
> +	free_cpumask_var(mask);
> +}
> +
> +static int ufs_dwc_google_config_esi(struct ufs_hba *hba)
> +{

[ ... ]

> +	/* The blk-mq queue map is known now. This also runs after host reset. =
*/
> +	if (!host->cq_irqs_affinity_set) {
> +		ufs_dwc_google_set_cq_irq_affinity(hba);
> +		host->cq_irqs_affinity_set =3D true;
> +	}

[Severity: Medium]
Can per-queue CQ IRQ affinity be permanently lost after system suspend or C=
PU
hotplug?

Because ufs_dwc_google_request_cq_irqs() requests unmanaged IRQs and
disable_irq() leaves them started, offlining secondary CPUs during system
suspend (pm_sleep_disable_secondary_cpus()) causes migrate_one_irq() to
break their affinity to cpu_online_mask and route them to CPU 0.

When secondary CPUs return online, irq_restore_affinity_of_irq() skips
unmanaged IRQs, and host->cq_irqs_affinity_set prevents
ufs_dwc_google_config_esi() from reapplying affinity.  All completion IRQs
then stay on CPU 0, serializing completions and causing remote IPIs.

Queues mapped to CPUs that are offline during probe are also skipped
permanently.  Reading cpu_online_mask without cpus_read_lock() can also race
with concurrent CPU offlining, causing irq_set_affinity() to fail with -EIN=
VAL
while cq_irqs_affinity_set is still latched.

Configuring managed affinity via irq_update_affinity_desc() before enabling
the IRQs, or restoring affinity on CPU online under cpus_read_lock(), would
preserve the per-CPU steering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-blazer-ufs=
-v1-0-b40144510d55@linaro.org?part=3D14
