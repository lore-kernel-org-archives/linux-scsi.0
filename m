Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945939;
	b=vM088JAhgg7E8R1Lcgo1NIiGgIf/tdWRZFf9GhHim9O9Lm1EZfr3s1JrUIiXifizOlTs
	 RU5IyN6YPy8lUi9qyQTE4NAjaSE4cTUjvFE+Ijn9ADyRuuIGPJAVTOtVScbY3Xb50eXkb
	 LIHINBy9Zh+iuJSswyOXBkRFVVQcTwD85oolL7IGLFOY8ft1xslLLV290B8jFAjRfzHNP
	 azGXnXpnVzZQSjRSilCqWiG45e1QQyh4drHmkwSg3vWz6BCxvq9ZwHiLpane2zrx9xgbs
	 AGwcgsxpn/XxSh7X/7csp2QwQtjDmZqc63UJO7ZaCcB4b4aDAHO97WtiBCi6rhONR/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B5Ze8dsLXCmhD5VTYdSDPrkiJq8Ga+MCOcYWfVY2Ygw=;
	b=HBSokzYBGQio0/WQHneVLrFKWZoiD2/zBSTDbFE7OBRdD8utTzibs7LdiOupwgKDVq1f
	 IqvOV/W9HwDiqD0LtRQDYNTKJF6ew8DVm6peD1Y58RMsm8ANfNqHM38Ib4hqjtApEeHSl
	 VpTMAiEIVyAW/RIrFbkCtpZEgPk0fh1f+mg2OQmZQNnyfloppyBN9JuwwuY3Hl21QeIub
	 w5mvO+V0PhDW4JMqE2gtJHNLk3a/NZPPXO0Bs2QVA/knem1o/PbBHLjrGDzcENbxj3lD9
	 HlJizRMu0wkhEVkBU+SyOVlU5rgCGgqZR68HMuz8ext+S5kZV5RflQuaNSnfZtIPnlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7fb9G5X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCF5606A333
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 13:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7fb9G5X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 913691F000DE;
	Tue, 22 Dec 2026 13:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945938;
	bh=B5Ze8dsLXCmhD5VTYdSDPrkiJq8Ga+MCOcYWfVY2Ygw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y7fb9G5XpgBeRQh5rQCX0jbpxtpijignmaqr41IZSK8CPgCbp7LTbSe6V7ZxMKoh5
	 pJIIcIIgAFMRiaqWWjfMuv4lzMkOzUcFBIlFKNYYmeuf9v9rLgSllUBjx5dmUxYGkF
	 T/770tQw+QrzUZW4uU3DicNq+F/fPcfLwTH7tTYzYGnoznWL1lsqpvI/L3muil5umk
	 T8eqJ4NJOYHH+cg3ioVnUxmZ84i4PwOrLtEmtpO+LI0SOywROcTQCNw5e/yATS3Zw4
	 vFrgtubJX+1G4F8+HW9D9SzdiQ9SIDqkOLAnNFHorZAfJdsN5rg0jNQHaeOrfc12rd
	 8KAX3rFYsAeGw==
Message-ID: <sashiko-outbox-284385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: megaraid_sas: Do not release host resources when
 resume fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yige Jiang" <yigejiang86@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <rc-900-20261212-vc-371-8a80dea2ddbc@gmail.com>
References: <rc-900-20261212-vc-371-8a80dea2ddbc@gmail.com>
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
Date: Tue, 22 Dec 2026 13:25:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] scsi: megaraid_sas: megasas_resume() revives dead HBA without
  stopping it
- [Medium] scsi: megaraid_sas: kill_hba on resume failure causes SR-IOV
  VF DMA UAF
- [Medium] scsi: megaraid_sas: fail_start_watchdog races kill_hba with
  work_init OCR
- [Medium] scsi: megaraid_sas: fail_start_watchdog risks INTx storm with
  unmasked IRQs
--

commit bc437eba8bb36286f0e9384ddcbac861a0e736c7
Author: Yige Jiang <yigejiang86@gmail.com>

scsi: megaraid_sas: Do not release host resources when resume fails

This commit stops megasas_resume() from freeing controller memory,
command pools, and the Scsi_Host reference on re-initialization failure.
Instead it marks the adapter dead with megaraid_sas_kill_hba() and leaves
resource cleanup to megasas_detach_one().

> diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/meg=
araid/megaraid_sas_base.c
> index 5e1aeec96a4d1..094849573664e 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_base.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_base.c

[ ... ]

> @@ -7930,9 +7924,11 @@ megasas_resume(struct device *dev)
>  	if (instance->requestorId && !instance->skip_heartbeat_timer_del)
>  		timer_delete_sync(&instance->sriov_heartbeat_timer);
>  fail_init_mfi:
> -	megasas_free_ctrl_dma_buffers(instance);
> -	megasas_free_ctrl_mem(instance);
> -	scsi_host_put(host);
> +	/*
> +	 * A failed resume leaves the device bound. Defer cleanup to detach.
> +	 * Stop non-VF controllers here since detach will skip shutdown.
> +	 */
> +	megaraid_sas_kill_hba(instance);
> =20
>  fail_reenable_msix:
>  fail_set_dma_mask:

[Severity: Medium]
Can a second suspend/resume cycle revive a dead Fusion controller without
stopping it?

After a prior resume failure sets adprecovery to MEGASAS_HW_CRITICAL_ERROR,
megasas_resume() does not check adprecovery on entry.  On Fusion adapters,
megasas_ioc_init_fusion() brings firmware back online with host DMA queue
addresses before megasas_get_ctrl_info() fails and jumps to fail_init_mfi.

At fail_init_mfi, megaraid_sas_kill_hba() sees MEGASAS_HW_CRITICAL_ERROR and
returns early without writing MFI_STOP_ADP.  megasas_detach_one() later
skips shutdown and frees the coherent DMA buffers while firmware still holds
them, causing DMA use-after-free or IOMMU faults.

If the dead adapter previously had valid IRQs, this second resume also fails
before megasas_setup_irq_poll(), so detach hangs in irq_poll_disable().
Should megasas_resume() bail out early when adprecovery is already
MEGASAS_HW_CRITICAL_ERROR?

[Severity: Medium]
Does calling megaraid_sas_kill_hba() here leave SR-IOV VF firmware active
across detach and cause DMA use-after-free?

When an SR-IOV VF resume fails after megasas_ioc_init_fusion() (for example
at megasas_fusion_start_watchdog()), megaraid_sas_kill_hba() sets
adprecovery to MEGASAS_HW_CRITICAL_ERROR but skips MFI_STOP_ADP because
instance->requestorId is non-zero.

Later, megasas_detach_one() sees MEGASAS_HW_CRITICAL_ERROR in
megasas_wait_for_adapter_operational() and skips
megasas_shutdown_controller(), which is the only path that aborts pended
DCMDs and shuts down the VF session.

Detach then frees the coherent DMA buffers while VF firmware still holds
their addresses and can DMA-write heartbeat updates or completions into
freed memory.

[Severity: Medium]
Can fail_start_watchdog race megaraid_sas_kill_hba() with an OCR work item
queued by the SR-IOV heartbeat timer?

On an SR-IOV VF, megasas_resume() starts sriov_heartbeat_timer before
megasas_setup_jbod_map() and megasas_start_aen(), which can sleep.  If the
timer fires before timer_delete_sync(), megasas_sriov_heartbeat_handler()
queues instance->work_init, and fail_start_watchdog neither cancels
work_init nor holds instance->reset_mutex around megaraid_sas_kill_hba():

CPU0                                CPU1
megasas_resume()
  megasas_start_timer()
                                    megasas_sriov_heartbeat_handler()
                                      schedule_work(&instance->work_init)
                                    megasas_reset_fusion()
                                      mutex_lock(&instance->reset_mutex)
                                      read adprecovery (not dead)
  fail_start_watchdog:
    timer_delete_sync(...)
    megaraid_sas_kill_hba()
      set adprecovery dead
                                      megasas_start_timer()
                                      set adprecovery operational <-- races

megasas_reset_fusion() then resets adprecovery back to
MEGASAS_HBA_OPERATIONAL and re-arms sriov_heartbeat_timer.  If it instead
takes its kill_hba path, both threads can pass the non-atomic adprecovery
check and call megasas_complete_outstanding_ioctls() concurrently.

Because neither fail_start_watchdog nor megasas_detach_one() cancels
instance->work_init, megasas_fusion_ocr_wq() can also use-after-free
instance after detach puts the host.  Canceling instance->work_init after
timer_delete_sync() and holding reset_mutex around megaraid_sas_kill_hba()
would close this race.

[Severity: Medium]
Can fail_start_watchdog trigger a legacy INTx interrupt storm when
megaraid_sas_kill_hba() runs with interrupts still unmasked?

megasas_resume() unmasks interrupts with enable_intr() before
megasas_fusion_start_watchdog(), and fail_start_watchdog never calls
disable_intr().  megaraid_sas_kill_hba() sets MEGASAS_HW_CRITICAL_ERROR and
sleeps 1000 ms before writing MFI_STOP_ADP (and skips it on SR-IOV VFs).

On a Fusion adapter using legacy INTx, if firmware posts a reply interrupt
in that window, megasas_clear_intr_fusion() leaves bit 3 of
outbound_intr_status set for complete_cmd_fusion() to clear by updating
reply_post_host_index.

Because complete_cmd_fusion() returns IRQ_HANDLED immediately on
MEGASAS_HW_CRITICAL_ERROR, the level-triggered INTx line stays asserted,
causing an interrupt storm until detach disables IRQs.

Should fail_start_watchdog call disable_intr() before
megaraid_sas_kill_hba()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/rc-900-20261212-vc-=
371-8a80dea2ddbc@gmail.com?part=3D1
