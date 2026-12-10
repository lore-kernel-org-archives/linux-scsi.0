Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916843;
	b=d6znWOjXaqrSL1Ep9yHTphN1FxxkqddCGUO43mwTUiWmHvYuwvTimJBU13+VMDgRyeyS
	 J6iWju48ptC79GfEAjMKndM2YIrm7zQkOHdyvs822b2u39NZRCtBySKeknZvUzryMDhTC
	 ydy4ouYzTRrS9vcR/LDxGzKR8wmFd3zXp3WlwiGDY81FiXUzrDS9rdWTboUtkNf0sSplg
	 uRAOGCjYvjpemRVFUncgYwf7SuIbss6omIF1xlNtLvndhM/E5NNaQH6OOnxPsC1di5R6J
	 3XLm69Z9rxHQAff2LHEywkklBRhcALAulKIT1RqLDiTsCbT/NqcpVadjHEURHuCVqUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yv8sgQRM+TLG1hltjp1Vrg/RtOAUpz5AXmlau2Ukzjk=;
	b=uPaez3hm8+sEOfXvuDiV/c6Vszx/v4DMqkwDgQTssCh3Pb7+kepWRSPHcg5Z75Ptqvie
	 jMP+Dk0oVJR32Iw2w0kYeJlUhuP8YsYJlEIOlqDos7lBM3loqEq8UBxIwuM7kvLPgDEri
	 uvfJ80fO6lIgxlbUOVU/MRF0aYG24/JGiTxQoFOlhhQ9GYyk58GE5MNi3UL7dfUeFrrBb
	 K3IVOGEKeJfd2K1KofLDhRmFXc/QiEjSCyZ04p0G9fEQ3Fg3zEGT2hW09VfpA1XtE2nzO
	 +oGRMdPzJPm4a8p+DkxSilOLFbmwa7uL+oqRI+eBHPwLd1BnS4FwUukTCWL1a3/EfzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQw+V2bx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CEC606A32D
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQw+V2bx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DE331F00A07;
	Thu, 10 Dec 2026 15:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916843;
	bh=yv8sgQRM+TLG1hltjp1Vrg/RtOAUpz5AXmlau2Ukzjk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BQw+V2bxHIkFN97uvbarZ3M0MYtZSv9PO/8kDLZP4+787+vhCIwi/bf1d8RW7160W
	 yqv5tB2JXISOtFLfYTs+P9Z1VDHZ1qM1WRnRnkd8M903CpqH0UIn7YXLgZboztrJHC
	 ZNORhhJ/1MasbnQP3aQJdTyeFabc9v+I3PqmVIOgIR2pwRTNSz35soOfax70ikKdTF
	 Hy8MJOBpriIB6TDhWhCFVYk1+CxesfeLGMliJWV6xgsOUeStgP1xPpa/MlJJvWZw0+
	 oxstROBCDRxOC+/ngeC8TDU2tSDbg7lNrsWUry2/Zf/l2IYmCvaqh63zrC2N87pNyR
	 3xZlZLdVmyozA==
Message-ID: <sashiko-outbox-261472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: pm80xx: Fix potential resource leaks on CCB setup
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261210151720.428976-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210151720.428976-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Thu, 10 Dec 2026 15:34:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: pm8001: race with active ISR/tasklets in
  err_out_ha_free rollback
--

commit e15d6fc790b2382294573336cc99510e878f21bf
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

scsi: pm80xx: Fix potential resource leaks on CCB setup failure

This commit moves CCB and device array cleanup into pm8001_free() and
routes pm8001_init_ccb_tag() failures through err_out_ha_free, which now
disables interrupts, resets the chip, and tears down IRQs and tasklets.

> diff --git a/drivers/scsi/pm8001/pm8001_init.c b/drivers/scsi/pm8001/pm80=
01_init.c
> index 5af81c73a8f87..d709855e76656 100644
> --- a/drivers/scsi/pm8001/pm8001_init.c
> +++ b/drivers/scsi/pm8001/pm8001_init.c

[ ... ]

> @@ -1228,7 +1241,13 @@ static int pm8001_pci_probe(struct pci_dev *pdev,
>  err_out_shost:
>  	scsi_remove_host(pm8001_ha->shost);
>  err_out_ha_free:
> +	PM8001_CHIP_DISP->interrupt_disable(pm8001_ha, 0xFF);
> +	PM8001_CHIP_DISP->chip_soft_rst(pm8001_ha);
> +	pm8001_free_irq(pm8001_ha);
> +	pm8001_kill_tasklet(pm8001_ha);
>  	pm8001_free(pm8001_ha);

[Severity: Medium]
Can an in-flight ISR or tasklet race with chip_soft_rst() and re-enable
hardware interrupts here?

On a late probe failure such as sas_register_ha(), interrupts and tasklets
are already active when execution reaches err_out_ha_free.  Because
interrupt_disable() and chip_soft_rst() run before pm8001_free_irq() and
pm8001_kill_tasklet(), a racing handler can execute during the soft reset:

CPU0                                CPU1
pm8001_pci_probe()
  scsi_remove_host()
  interrupt_disable(..., 0xFF)
  chip_soft_rst()
                                    pm8001_tasklet()
                                      pm80xx_chip_isr()
                                        process_oq()
                                          pm80xx_fatal_error_uevent_emit()
                                          <-- GFP_KERNEL in atomic context
                                        pm80xx_chip_interrupt_enable()
                                          <-- re-enables hardware interrupts
  pm8001_free_irq()
  pm8001_kill_tasklet()

Both pm80xx_chip_isr() and pm8001_chip_isr() unconditionally re-enable
hardware interrupts on exit, so a tasklet completing after
interrupt_disable() or pm8001_free_irq() leaves controller interrupts
enabled on teardown.

On pm80xx controllers, process_oq() also sees MSGU_SCRATCH_PAD_1 cleared
by chip_soft_rst() and calls pm80xx_fatal_error_uevent_emit(), which
allocates with GFP_KERNEL and emits a uevent on the unregistered
shost_dev.kobj in atomic context, and queues IO_FATAL_ERROR work.

Tearing down IRQs and tasklets before chip_soft_rst(), and disabling
interrupts again afterward, would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151720.4289=
76-1-liguangshuo@mail.sdu.edu.cn?part=3D1
