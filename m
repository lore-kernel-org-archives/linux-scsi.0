Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707213;
	b=d0yz1WcJ9tfCqI5HgRXo7g7lC+21W2GY7tZk857tTskK6hjGRXp90axKUTB1yrdgjBO+
	 AalMNIbM7WneC2uI9L2+lH42U7WU89K4MgLPuHgZAe1w5QbcjyFapxACtx7qEuBIJfsDW
	 NAPZsLHgt6oR0+vc056ingiA3ut2X4XvIAredLL0lh0ElnnGr7cEcdxXMbvkRFhubBi9u
	 5zDV9jgsbpSNo34qPBMqnMEAqiPp9wIAJ5NCao0WRVJxnPlQwE09OCdUS3tZR1sioNVu/
	 tOhzLwbUM5SYlzaeNMDXbYu7p4Z/qXziDrSHEDqhoW4QvSJT4Td+pv/kIUMtkUvg7gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XYa+mEZqLhASLh1C0rcDdc1fW4oN+NwAm0NqnL2Q5iQ=;
	b=fKrai/KB0MKu/zIErS2QqrdT0O/VQ79Tba0xQdTQVlY0YZN1mSgB+sO9XdaZ69HaCpaT
	 wc7Zoyu1ho+QlhVFyB6DtHulMaAtjEkpJVAHj3wQ15FcrowE/EbcY/SAFgsbWu8VI2h9z
	 cLfdUk/Wg89HTH2gQozJPTk6Lx/vHmSl1wJpCD12W7GsKbiRkIKsvfW6mDQuEyJO8k1oe
	 uPQa3y/W3t4rYCffDYCzILhJjFRRp6ehiTFjIURalVsFu1Uk4no4YffGDg2E4rrgA/QxK
	 jtUD6PnBw5nqKnzcfAW/nMsiajyhqYKWAifWbZQ06KJ1LUQhuh30qwp03PHEfKKQdbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDOn39bf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E52606A31F
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 08:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDOn39bf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279E01F000DA;
	Thu, 31 Dec 2026 08:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798707213;
	bh=XYa+mEZqLhASLh1C0rcDdc1fW4oN+NwAm0NqnL2Q5iQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cDOn39bfDpv+5JAug3QzMwd9FcjB9GO1C83qk3558YEtHjqLls9akIvYPv15Y/Taz
	 nDZg4DFc+RRBEnCFsryUGeIo1d0kFJWOnz7k8HfMZUkdEHNyJ5RGiVTAIHH72TSHj7
	 e/HPEnxL6Fz2p0QehNVqT9JZOQinpMrKxpxBSR+9k+l8XvuyAze12/WRlZLbJyVysI
	 P4w4NxL2WVXcWioq/pLeItf4jS53/0i2lCs00XtAxKaYXs09lbhTD+0IemUifDyx42
	 5SUKWZgh/t5rLG8nyqx9XaSU3YXwbqoIHsW1YgdkB8fdM9/yc/rMf5QpPfTtU0qWE0
	 ZH70FB5Auw5wg==
Message-ID: <sashiko-outbox-293760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] scsi: mvumi: Drain event works before freeing HBA
 on detach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261231084138.633091-3-congnt264@gmail.com>
References: <20261231084138.633091-1-congnt264@gmail.com>
 <20261231084138.633091-3-congnt264@gmail.com>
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
Date: Thu, 31 Dec 2026 08:53:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: mvumi: draining event_wq after free_irq() stalls and
  frees live DMA
--

commit 6f6b9a14d2631c2ed1f6f311cc8592865f6f6cf0
Author: Cong Nguyen <congnt264@gmail.com>

scsi: mvumi: Drain event works before freeing HBA on detach

This patch allocates a per-HBA workqueue for event works and drains or
destroys it after disabling interrupts and freeing the IRQ in
mvumi_detach_one() and on the mvumi_probe_one() error path.

> diff --git a/drivers/scsi/mvumi.c b/drivers/scsi/mvumi.c
> index 13edd3dfed32c..feadc1cc27b31 100644
> --- a/drivers/scsi/mvumi.c
> +++ b/drivers/scsi/mvumi.c

[ ... ]

> @@ -2518,8 +2524,11 @@ static int mvumi_probe_one(struct pci_dev *pdev, c=
onst struct pci_device_id *id)
>  fail_io_attach:
>  	mhba->instancet->disable_intr(mhba);
>  	free_irq(mhba->pdev->irq, mhba);
> +	flush_workqueue(mhba->event_wq);
>  fail_init_irq:
>  	mvumi_release_fw(mhba);
> +fail_destroy_wq:
> +	destroy_workqueue(mhba->event_wq);
>  fail_init_fw:
>  	scsi_host_put(host);
> =20
> @@ -2548,6 +2557,7 @@ static void mvumi_detach_one(struct pci_dev *pdev)
> =20
>  	mhba->instancet->disable_intr(mhba);
>  	free_irq(mhba->pdev->irq, mhba);
> +	destroy_workqueue(mhba->event_wq);
>  	mvumi_release_fw(mhba);
>  	scsi_host_put(host);
>  	pci_disable_device(pdev);

[Severity: High]
Can draining mhba->event_wq after disable_intr() and free_irq() stall
teardown and free live DMA buffers?

A queued or in-flight mvumi_scan_events() work calls mvumi_get_event() ->
mvumi_issue_blocked_cmd(), which submits a firmware command via fire_cmd()
and sleeps on mhba->int_cmd_wait_q for MVUMI_INTERNAL_CMD_WAIT_TIME * HZ
(45 seconds).

The only wakeup for mhba->int_cmd_wait_q is mvumi_complete_internal_cmd(),
reached from mvumi_isr_handler() -> mvumi_handle_clob().  After
disable_intr() and free_irq(), no completion can arrive, so both
mvumi_detach_one() and fail_io_attach stall for 45 seconds per event batch.

On timeout, mvumi_issue_blocked_cmd() releases only software tag state
without quiescing firmware.  mvumi_delete_internal_cmd() then frees
cmd->data_buf and cmd->frame via dma_free_coherent(), and mvumi_release_fw()
frees the HBA rings while hardware may still DMA into those buffers.

Marking the HBA as shutting down so mvumi_scan_events() exits without
issuing commands, or draining mhba->event_wq before disabling interrupts
while suppressing new event queueing, would avoid both the stall and the
DMA use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231084138.6330=
91-1-congnt264@gmail.com?part=3D2
