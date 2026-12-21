Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882472;
	b=ug273NvQmYPbVZNdmvTC1Tk+jApKyfiDR13iA7+NrGCMykFGTQFteOM2t3UxLC+kZ7JU
	 vjOtS7L4brusKZ/9HSFOrQohdYwPUffsXopDvThUc9Krb9eSY/B6b4w/aNU+82CXFMD6s
	 aL6nqyfe0l/YS3fdfER94/IM83saX7BiPyg7/rRtoe2wXA/F8Il/2vAgOpYjU6v8byFkY
	 QUHZn3Bcmk/iEvEs+qj1Bf40qLBCvYV7lB1KvAt/ehb7VkkPrTQoasCodAuIdLTcTzYJu
	 SxsFMmZCW2/GJ1hMWXe0aKqE64iPizpWh66NOCsmL7+7scRtzsPK/lXTGuRyhqrldTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gwLWPR0eAjm9P8L8o+ZbSX72BtMgbgVk3ds+0XA/v7s=;
	b=W3we8dltQdmfdER34m6AA6KAHSjvzgn0PDek32ZC9nkJwDfIE5tJri6PemEc3hKxLcx5
	 6kp2kB3mE4YuNtaU9Tz/+P3XRGklzv2/b07531GjaLEyhhRUtcTl7vbPwfYW1geyfeREp
	 i3LJ58eVMTpHa9/uAt9t/QaStS4O72vpH6/hzh/iScJyRsdo5pAs8D+I7dgSfu/Jhtjb8
	 x30hf24qoCI/UqjJwDKoWsBRfGGOmTaFIfihp0VN5GY7DTrm9UbV9y+wI53nwhyZCLeqk
	 Ej1N+qO3Jz3zKxN/jNXIF1Y0NyR5l9LJfM4ZI5Jtn9gBEOfbCqAsGO6IjZwTKA1UnFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAlmWg5j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E56A606A330
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 19:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAlmWg5j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 847FC1F000D9;
	Mon, 21 Dec 2026 19:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882471;
	bh=gwLWPR0eAjm9P8L8o+ZbSX72BtMgbgVk3ds+0XA/v7s=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FAlmWg5j8sxYQjmo1hOCC1z4gW8KW0ApzSOw3wHmyiORxAISW8wzyMPjXEuzRJJF0
	 U000O6Tb7JXA+dc/y04Bd4lLjE7TVxJt0XbcCw7orMsGdxIn3TOjMezoemzqfpYVIG
	 GICZhGzDCexTGbiOWl8gh2nCcYXQ56/5BwHi/pK6a9vvuNkqlCVHCgQAeYNxFxhK6x
	 c8bKrhhmV4HfUQom+NLNIFX5v9+e5CXfCFTvUt3P72yO1L8BVhAmY+JDaRbXo4pdxC
	 Qif/nkinpa4GS/zph/EWbJybxKVdUgzY7DO70YjUQ9kRNscHpVyuIBKGTYurX5McZE
	 azHfVffeOUSkw==
Message-ID: <sashiko-outbox-283016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/12] scsi: megaraid_sas: fix DMA/memory resource leak
 on probe failure path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222013500.1464892-11-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
 <20261222013500.1464892-11-sweeti.vandure@broadcom.com>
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
Date: Mon, 21 Dec 2026 19:47:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: megaraid_sas: DMA UAF freeing buffers on
  megasas_probe_one() failure
--

commit 9153ddfdc3848f063f008ee105b215a47c8ecac5
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: fix DMA/memory resource leak on probe failure path

This commit moves the adapter DMA and driver memory cleanup from
megasas_detach_one() into a shared megasas_free_adapter_dma_resources()
helper, calls it on the megasas_probe_one() failure path, and clears PCI
driver data on probe failure.

> diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/meg=
araid/megaraid_sas_base.c
> index f604a1cface7b..86402296ec400 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_base.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_base.c

[ ... ]

> @@ -7665,7 +7744,11 @@ static int megasas_probe_one(struct pci_dev *pdev,
> =20
>  	if (instance->adapter_type !=3D MFI_SERIES)
>  		megasas_fusion_stop_watchdog(instance);
> +
> +	megasas_free_adapter_dma_resources(instance, pdev, false);
> +
>  fail_init_mfi:
> +	pci_set_drvdata(pdev, NULL);
>  	scsi_host_put(host);
>  fail_alloc_instance:
>  	pci_disable_device(pdev);

[Severity: High]
Can this cause a DMA use-after-free on the coherent buffers handed to
firmware during megasas_init_fw()?

If megasas_io_attach() or megasas_start_aen() fails, firmware still
holds active DMA addresses for pended DCMDs and shared buffers such as
fusion->ld_map[], fusion->pd_seq_sync[], and instance->hb_host_mem.

Unlike megasas_detach_one(), this error path never calls
megasas_shutdown_controller() to abort pended commands and quiesce the
firmware, and pci_disable_device() does not clear bus mastering until
after scsi_host_put().

Disabling host interrupts does not stop firmware DMA writes, so freeing
these buffers here risks IOMMU faults or silent corruption of pages
returned to the allocator.

Aligning the megasas_probe_one() unwind with megasas_detach_one()
(stopping the watchdog, shutting down the controller, freeing IRQs, and
then releasing BAR/command and DMA resources) would close this window
and remove the need for the release_bar_cmds parameter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222013500.1464=
892-1-sweeti.vandure@broadcom.com?part=3D10
