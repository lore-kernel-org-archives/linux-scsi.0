Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022072;
	b=S2skJTlkg6yiWxdhu5EItOXQ4qbV7aAa5xoFrpjw9zP0CXYq0lGSRbgpxiwQ5Ugp6lgy
	 2aqqD1PhQzCPhC65YH7+xjZd4dhOCvt4SwN1n+eR81WPY6pTQmkgQDwgKxdEpE4T4KgNi
	 RU817VBlnk3jlEB0y6VZqSON+7ay5qeTIBWpLnLva1HEdZIqkJ7+qhfZI85FnU0dJgYcx
	 nv8kWan5WtDlaCWos+St7QDMg0nkZCZ3eHpCUAsdGdVBdarA50QVxNyaMZA62LMbJplOF
	 YPX9PiZzBUGHhkDPTrPXU9BinaTkwa/KIw8p6V3Veqpnj2e30Skbg41mEwPxlj6/Mrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022072;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XRqASqS08VnRUqDD4VfrL/s6Y+UAhU5pCVb81DsCbFA=;
	b=kNLq26f880p8OXP8C26xLg09F/sF3UNersg0XKjkIrv+q8m7XJm/V7lYMSwerBJ0QCKg
	 utBnI9qQPVAKPKVievnlWI/5Xi0HgzGFCCZilS+8zCCNiVmOV4zUlPJU8AzoWxsqWqOk7
	 ISEDgFpa/8afXxq/z88HnZb772BM8BunS6an2eB576QxpEqNZSgWMaAdiL+v+PSPBUFlR
	 mXEFjBSVDjexZUcRa9zg2dbWWEmbkSoL7XLppTnSBfam6D1Kqn/ZpoashBDOi0kKlPBUS
	 uLo7C5Cj42jChsWg/wOkGQteTXGQhEht9rW+aX36tHnAU2FO72FYRb4eNKDKKVBCNng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XA9IK39n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A44C606A684
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XA9IK39n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15A0F1F000DD;
	Wed, 23 Dec 2026 10:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022072;
	bh=XRqASqS08VnRUqDD4VfrL/s6Y+UAhU5pCVb81DsCbFA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XA9IK39ntfhN9/zCUWti+D6b1P62m2ajLSFUIozvgHTqtLjYQXz6gJIkJN5zZ5SFv
	 4cx1iJ6Bj5nJbu6vh7jZ3VaRsXpIitDik9KjFzls9ipKt5l1OffzQJxOzbpQkEXJGW
	 kF9MkfBhh7uwTWaflx/owwo30Yy4XTn7nEl33dGKe5HEc3A3zHgjUQC87YW1OOl5wL
	 M+UZcW+b1fvfWoz+eWQwpHUHd/bJuWNiTyt0Ie3jRb57B9BLKW4soEsbpjMzv7eL/v
	 n+JriE0OyuLNkZMTJdOX7vuGhiz08RziIAUzEO7XXO7gjzmS+Iu+9a0PF4zJEKSRuQ
	 FCImSf74ucJVQ==
Message-ID: <sashiko-outbox-285925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/12] scsi: megaraid_sas: fix DMA/memory resource
 leak on probe failure path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261223182216.16251-11-sweeti.vandure@broadcom.com>
References: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
 <20261223182216.16251-11-sweeti.vandure@broadcom.com>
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
Date: Wed, 23 Dec 2026 10:34:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] scsi: megaraid_sas: missing tasklet_kill() in
  megasas_probe_one() error path
- [Medium] scsi: megaraid_sas: DMA buffers freed before clearing PCI bus
  mastering
- [Medium] scsi: megaraid_sas: probe failure can stall 720s on
  unresponsive firmware
- [Low] scsi: megaraid_sas: BAR released before pci_free_irq_vectors()
  in probe
--

commit a7c3cfd8278421583bd7385c457b7b3af4b9294c
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: fix DMA/memory resource leak on probe failure path

This commit extracts a shared megasas_free_adapter_dma_resources() helper
and calls it on the megasas_probe_one() error path after stopping the
watchdog and shutting down the controller, and clears PCI driver data on
probe failure.

> diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/meg=
araid/megaraid_sas_base.c
> index 0c82a2753f56a..246974e8d040d 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_base.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_base.c

[ ... ]

> @@ -7494,6 +7498,85 @@ static inline void megasas_init_ctrl_params(struct=
 megasas_instance *instance)

[ ... ]

> +static void megasas_free_adapter_dma_resources(struct megasas_instance *=
instance,
> +					       struct pci_dev *pdev,
> +						 bool release_bar_cmds)

[Severity: Low]
Is the release_bar_cmds parameter needed if megasas_probe_one() calls
pci_free_irq_vectors() before releasing the BAR, matching
megasas_detach_one()?

In megasas_probe_one(), megasas_release_fusion() or megasas_release_mfi()
currently unmaps instance->reg_set and releases the PCI BAR before
pci_free_irq_vectors() -> pci_msix_shutdown() masks the MSI-X table entries
via MMIO.  Moving pci_free_irq_vectors() and megasas_free_host_crash_buffer=
()
before the release step fixes that ordering and avoids duplicating the
adapter_type !=3D MFI_SERIES release branch.

The pdev parameter is also redundant since the helper already uses
instance->pdev for the ld_map and pd_seq_sync frees.

[ ... ]

> @@ -7652,6 +7735,19 @@ static int megasas_probe_one(struct pci_dev *pdev,
>  	if (instance->requestorId && !instance->skip_heartbeat_timer_del)
>  		timer_delete_sync(&instance->sriov_heartbeat_timer);
> =20
> +	if (instance->adapter_type !=3D MFI_SERIES)
> +		megasas_fusion_stop_watchdog(instance);
> +
> +	/*
> +	 * Firmware may still own the DMA buffers and pended DCMDs set up
> +	 * by megasas_init_fw(). Quiesce it, as megasas_detach_one() does,
> +	 * before the buffers are freed below.
> +	 */
> +	if (!megasas_wait_for_adapter_operational(instance)) {
> +		megasas_flush_cache(instance);
> +		megasas_shutdown_controller(instance, MR_DCMD_CTRL_SHUTDOWN);
> +	}
> +
>  	instance->instancet->disable_intr(instance);
>  	megasas_destroy_irqs(instance);

[Severity: Medium]
Can this shutdown sequence stall PCI probe for up to 720 seconds when
megasas_start_aen() fails on unresponsive firmware?

If megasas_get_seq_num() times out after 180 seconds (MFI_IO_TIMEOUT_SECS),
instance->adprecovery stays MEGASAS_HBA_OPERATIONAL.  Because the fusion
fault watchdog is stopped right above, nothing transitions adprecovery to
MEGASAS_HW_CRITICAL_ERROR, so megasas_wait_for_adapter_operational() returns
0 immediately.

megasas_flush_cache() then blocks for 180 seconds and returns void on
timeout, and megasas_shutdown_controller() serially waits up to 180 seconds
each for map_update_cmd abort, jbod_seq_cmd abort, and
MR_DCMD_CTRL_SHUTDOWN, stalling boot or driver load for 12 more minutes.

[Severity: Medium]
Does this path need tasklet_kill(&instance->isr_tasklet) after
megasas_destroy_irqs() to prevent a use-after-free on MFI_SERIES adapters?

On MFI_SERIES adapters, the newly added megasas_flush_cache() and
megasas_shutdown_controller() DCMDs complete via megasas_isr() ->
megasas_deplete_reply_queue() -> tasklet_schedule(&instance->isr_tasklet).
megasas_destroy_irqs() only synchronizes hardirqs, so the tasklet can still
run while probe unwind frees reply_queue, producer, consumer, and instance:

CPU0                              CPU1 (<softirq>)
megasas_probe_one()
  megasas_shutdown_controller()
                                  megasas_complete_cmd_dpc()
                                    megasas_complete_cmd()
                                      wake_up(&instance->int_cmd_wait_q)
  disable_intr()
  megasas_destroy_irqs()
  megasas_release_mfi()
  megasas_free_adapter_dma_resources()
    megasas_free_ctrl_mem()
  scsi_host_put(host)
                                    *instance->consumer =3D ...
                                      <-- use-after-free

Calling tasklet_kill(&instance->isr_tasklet) after megasas_destroy_irqs(),
similar to megasas_detach_one(), ensures the tasklet finishes before those
buffers and instance are freed.

[ ... ]

> @@ -7667,9 +7763,10 @@ static int megasas_probe_one(struct pci_dev *pdev,
>  	if (instance->fw_crash_state !=3D UNAVAILABLE)
>  		megasas_free_host_crash_buffer(instance);
> =20
> -	if (instance->adapter_type !=3D MFI_SERIES)
> -		megasas_fusion_stop_watchdog(instance);
> +	megasas_free_adapter_dma_resources(instance, pdev, false);
> +
>  fail_init_mfi:
> +	pci_set_drvdata(pdev, NULL);
>  	scsi_host_put(host);
>  fail_alloc_instance:
>  	pci_disable_device(pdev);

[Severity: Medium]
Can firmware still DMA into the buffers freed by
megasas_free_adapter_dma_resources() before pci_disable_device() clears
PCI_COMMAND_MASTER?

If megasas_wait_for_adapter_operational() returns non-zero, controller
shutdown is skipped, and megasas_shutdown_controller() returns void without
reporting DCMD failures or timeouts.  Ongoing firmware DMA writes such as
SR-IOV heartbeat updates to hb_host_mem can then corrupt freed memory or
trigger IOMMU faults until pci_disable_device() runs.

Calling pci_clear_master(pdev) after disabling interrupts and before freeing
DMA buffers would prevent live DMA against freed pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223182216.1625=
1-1-sweeti.vandure@broadcom.com?part=3D10
