Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238037;
	b=0R8oIfEl2k2lqMjJ0gea5hST40OCCOCz45LDiFQZcn8KmxqKehNW8Iz03JXzTonBL+u+
	 wgSgXl2WRILey38KzX39RIxM5hRbtrU4YOIZ7Mb4enSClDFgVTRBQANpR6b3f4g2NDZ4X
	 sEnxzKnMLA/D2odXJ7QglcuYczQ2d/NKHAD6uZXxmcz27UwrCaznZtzbEF+Nkjg3o4ZmS
	 nhRUEVvs5KHU+FGk/FR+6tVhpg7kcAkTYpArMPlc4G/eVku+lh/zojb1n7B6M0UCbSgRI
	 Qxq7D86+OECpNx33hhspAhOQqkbK1Hji54OoOFbf75ObKk0IF9PPblqQEgMrmmllEzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RYbZBM/dz245UsWGs72T+mUkDafHpeFFo9U/9KBMup4=;
	b=D/NL3AOr5B/NxHp/Ypa+dohtZOWBSJ2wJk7OjjEbsZPX0zgEYvpggd0TgXkt4xpp3HsJ
	 /MP0Leg3jEK3iy+beh32jyF73GHcriCMOfxt8BfpOzIPKkMXYq0BtrzYzkbT14t0PKVZP
	 R2vPoMN0RZdbQv5SQbvJraOGq52q2VnVSwvgZGWAIHZ6IwyJOSQC0XnwDIc/s/Sq7D52V
	 tjOM5xD5w6FE8Aq4ARyYdigiczMnf825I/yQ7cgN1fzijWAyZVRG5QOEVsfrUyKSkrNy2
	 YMYsDKKKPLeOHgtiVY3ffENFnNeFSo71K3jqpjH1Pl4S0LfUmtnX3ecbD5C23hPjd0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQiomDAK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146D3606A31D
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 08:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQiomDAK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A270F1F00936;
	Mon, 14 Dec 2026 08:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238036;
	bh=RYbZBM/dz245UsWGs72T+mUkDafHpeFFo9U/9KBMup4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EQiomDAKTqvD+ybb3veZHdWlAE5xk0hDbAk9rnfqiGP8GmnsRMYzfjuTAS0EVWBMX
	 lzQMLLqYrCEQZ/C2Om92NoI94TeUPzYC13Dn72BQgWAOoBc6E860YdNI2rEI78gvsa
	 01j7KV250OgzYxMSApIFyDUtjV2odpVXFcT/5x+ohSfomPXsbymTnEBJ6vuwyLvY/9
	 EgW0ePuZ7n0rth5lrUDBwQtDU9fjcNT8jl+MzUaxL442GwxaLycwjWNSn43+BbIRFU
	 +WUfmAaOvIvYqDVIxHP1ApGDvBH4Ncv/oL040Dnsqk5qrgU+ZMqUnS9bwUEGTdO0BQ
	 JEKUbBe3wsSlg==
Message-ID: <sashiko-outbox-268152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: pm8001: register IRQs after the CCB table is
 allocated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-scsi@vger.kernel.org
In-Reply-To: <20261214082929.2497433-1-yuanfuxie@stu.pku.edu.cn>
References: <20261214082929.2497433-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Mon, 14 Dec 2026 08:47:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: pm8001: leak and DMA/tasklet UAF on
  pm8001_register_irq() failure
--

commit 94e6d4b9a3ff108b20320adf37ea73914e7a27c0
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

scsi: pm8001: register IRQs after the CCB table is allocated

This commit splits MSI-X vector setup from interrupt handler registration
so that pm8001_alloc() only sets up the vectors while pm8001_pci_probe()
registers the IRQ handlers after chip_init() and pm8001_init_ccb_tag()
complete.

> diff --git a/drivers/scsi/pm8001/pm8001_init.c b/drivers/scsi/pm8001/pm80=
01_init.c
> index b1788788b7ed9..38a176245f01e 100644
> --- a/drivers/scsi/pm8001/pm8001_init.c
> +++ b/drivers/scsi/pm8001/pm8001_init.c

[ ... ]

> @@ -1182,6 +1214,9 @@ static int pm8001_pci_probe(struct pci_dev *pdev,
>  	if (rc)
>  		goto err_out_enable;
> =20
> +	rc =3D pm8001_register_irq(pm8001_ha);
> +	if (rc)
> +		goto err_out_ha_free;
> =20
>  	PM8001_CHIP_DISP->chip_post_init(pm8001_ha);

[Severity: Medium]
Can jumping to err_out_ha_free here free active controller DMA memory and
leak the CCB allocations when pm8001_register_irq() fails?

By this point chip_init() has already programmed the memoryMap DMA
addresses into the controller, and pm8001_free() calls dma_free_coherent()
on them without first calling chip_soft_rst() to halt the HBA.

The err_out_ha_free path also never frees pm8001_ha->ccb_info, its
per-CCB buf_prd coherent DMA buffers from pm8001_init_ccb_tag(),
pm8001_ha->devices, sha->sas_phy, or sha->sas_port.

In addition, if pm8001_request_msix() fails partway through registering
vectors, an interrupt on an earlier vector can schedule
pm8001_ha->tasklet[j].  Because err_out_ha_free does not call
pm8001_kill_tasklet() before unmapping BARs and freeing pm8001_ha, that
scheduled tasklet can run as a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082929.2497=
433-1-yuanfuxie@stu.pku.edu.cn?part=3D1
