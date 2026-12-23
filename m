Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014478;
	b=JjWqpnbPW0EqS3uYsC0IRFaEGthuzcnpV+yoRPgHN81LSGJfvpINvygu4BXBGn12trOQ
	 HrSlF8V+P7udd5YVsO60QOOC7Gwvmb7D0hR8V8Zq4zxJ6IdOaFP5f7yApvRj8QMDd6fkR
	 /0MUaT+XZd3mgl6dMc85PlJB9D4NyQ/ji+8B3UuEA4/UUaW72KV4vZFLAU8BgKzf5A/P4
	 pOcKGmLH2JBAaG4AU3y07D0Kq1+6FnfKg+SPw2u5QU7w81qDoWu4itNCWCKfnBn8uIPOf
	 Wlks8RuPMVZ4sEz7QVj6qYOgk+6lJCh4ah52uQFvQ8TqdWZf480GTfQb4IaPfccrauA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014478;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Grqaj99RbZUg/BlK4xSmASpimO+dXFRCWIxfW9HgtgA=;
	b=NMN4cCzkfbVsiBf0MDo9vF5W0wSgcqpoPXDiEG+efCHqhLjwi/x1ZH7Ug9nAzp+1Bfsx
	 0yg6i1p0MDYUEtNmtxLxGK7TjY5pC42u3Nbrn0y87dbbyAAt2OmiqFO4m6nu0dcJQci7G
	 OlVyC5mkQLDrhykFpjGFngxl8xFmD7J8gUuto9AD5JGwmuPIGgDwOqgAl32btQu2aJmIr
	 7cZqILma8zZxGA0M1XLWUwCmzFHPbHOfLANLGNRk6EtZXRNM/dAToC10IG0uYcQ070wFi
	 DeEc3hQjrXdeVBMR7GaRDewwuboupHEkuUIaf78mXvJPq+xs12Rl28+JQyT+T1K2hOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m3/MG8cq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01793606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 08:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3/MG8cq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD6201F000D9;
	Wed, 23 Dec 2026 08:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014477;
	bh=Grqaj99RbZUg/BlK4xSmASpimO+dXFRCWIxfW9HgtgA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m3/MG8cqbOAyr4SW+mSnHmDktrjoc/BEUILbc2hRF7DK9wtLlCQKFSQV9NigNZ4Gz
	 0s4OOTXEg79vb2DPwG0PoDLELSTn3yrMVTtoSYuYYlcha778Cd4Lt241Vyxuqky/zp
	 cUn13H66v1TY8G+kIP0QSDp/SJa9vb4rLO6rGhqsQ19kRd8IqJe6OMJsH4YNrAM55H
	 Ep0dMSK+dnBWwyATgVVHhMdISlJCMmOn3OXB3AI5LVzHOx/c1Xbd480aoE8feC+7yX
	 jU7l6X0SBkw3j4kfLBlbljyJ3M0GvoTvs9PoZYmn+olz1C/XIE89u8SmhJ+0jTJtxr
	 pBtXCQOAebCRg==
Message-ID: <sashiko-outbox-285804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: smartpqi: Free OFA host memory in
 pqi_remove_ctrl()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <179801378753.3163454.197872259873600351@gmail.com>
References: <179801378753.3163454.197872259873600351@gmail.com>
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
Date: Wed, 23 Dec 2026 08:27:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] scsi: smartpqi: premature DMA free of ofa_memory in
  pqi_remove_ctrl()
- [Medium] scsi: smartpqi: unsynchronized ofa_memory free races with OFA
  workers
--

commit 0531f363e6f53f9803f1f285fb99d51ec1aa4573
Author: Alex Guo <alexguo1023@gmail.com>

scsi: smartpqi: Free OFA host memory in pqi_remove_ctrl()

This commit adds a pqi_host_free_buffer() call for ctrl_info->ofa_memory
in pqi_remove_ctrl() to avoid leaking Online Firmware Activation coherent
DMA buffers on controller removal.

> diff --git a/drivers/scsi/smartpqi/smartpqi_init.c b/drivers/scsi/smartpq=
i/smartpqi_init.c
> index 9401d93474044..2a39b286c3c75 100644
> --- a/drivers/scsi/smartpqi/smartpqi_init.c
> +++ b/drivers/scsi/smartpqi/smartpqi_init.c
> @@ -9131,6 +9131,7 @@ static void pqi_remove_ctrl(struct pqi_ctrl_info *c=
trl_info)
>  		ctrl_info->pqi_mode_enabled =3D false;
>  	}
>  	pqi_host_free_buffer(ctrl_info, &ctrl_info->ctrl_log_memory);
> +	pqi_host_free_buffer(ctrl_info, &ctrl_info->ofa_memory);
>  	pqi_unregister_scsi(ctrl_info);
>  	if (ctrl_info->pqi_mode_enabled)
>  		pqi_revert_to_sis_mode(ctrl_info);

[Severity: High]
Can freeing ctrl_info->ofa_memory here cause a DMA use-after-free while the
controller is still running in PQI mode?

During an OFA, pqi_ofa_memory_alloc_worker() passes the coherent DMA
addresses in ctrl_info->ofa_memory to firmware via pqi_host_memory_update().
On graceful removal, pqi_remove_ctrl() frees this buffer before
pqi_unregister_scsi() and pqi_revert_to_sis_mode() reset the controller.

Until pqi_reset() runs, firmware can still DMA into the freed memory, causi=
ng
IOMMU faults or memory corruption.  Moving this free into
pqi_free_ctrl_resources() after controller reset and interrupt teardown,
alongside the other coherent buffers, would avoid freeing active DMA memory.

[Severity: Medium]
Does this unlocked pqi_host_free_buffer() call race with the OFA work items?

Unlike pqi_shutdown(), which calls pqi_wait_until_ofa_finished(),
pqi_remove_ctrl() runs with interrupts still enabled and without cancelling
event_work, ofa_memory_alloc_work, or ofa_quiesce_work.  Because
pqi_host_free_buffer() only clears host_memory after freeing everything:

CPU0                                  CPU1 (kworker)
pqi_remove_ctrl()                     pqi_ofa_process_event()
  pqi_host_free_buffer()                pqi_host_free_buffer()
    hm =3D desc->host_memory
                                          hm =3D desc->host_memory
    dma_free_coherent(..., hm)
    desc->host_memory =3D NULL
                                          dma_free_coherent(..., hm)
                                            <-- double free / use-after-free

Both CPUs observe the same host_memory pointer and double free the coherent
chunks, host_chunk_virt_address, and host_memory; pqi_process_soft_reset() =
in
ofa_quiesce_work has the same race.

It can also race with pqi_ofa_memory_alloc_worker(): pqi_host_setup_buffer()
publishes host_memory before pqi_host_alloc_buffer() sets bytes_allocated, =
so
pqi_host_free_buffer() can free host_memory out from under
pqi_host_alloc_mem() or pqi_host_memory_update() while leaking chunks.

Finally, if ofa_memory_alloc_work runs after pqi_remove_ctrl() observes
host_memory =3D=3D NULL, the newly allocated ofa_memory is still leaked.
Cancelling the event and OFA work items after disabling interrupts, before
freeing ofa_memory, would close these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179801378753.316345=
4.197872259873600351@gmail.com?part=3D1
