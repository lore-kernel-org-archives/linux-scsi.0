Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028864;
	b=glhJudksQgLjJLPoh2SLNsc1EBsO2Sg6VpjVQS7uRMhxx2hTHR9iMhf3Zq44JzLLp9JI
	 xQCMRr6mWNqLXKzAU+MT8jVHeg72vFPqcOI39hP/cVJTKzG/Ur4GBznon99H80GpwL/em
	 NsBk/13znigs+fytCKdpnYREG9ZBeXZ+ygrLlcoSixzcml3HZ6e7z05UFRnz4w8FeHblY
	 gc+YJq2LchN8yjW3S9ZqmfDtUNhz76khbET4ZvVdlNMasEJpfX+j6zSmkLxwGtAN+Hz8z
	 UiZwIDto2Bhhly4Z1bbUcr8ixDoSqcBO90Q0aDtVD8tN76rp8WzSGYMX/DoMDTMeCfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zFyNsFcM70Nacqjp0RXu1oG8q+UjB7GR44D0f2F1sCA=;
	b=l89eIioM2wgkSi63r4jrv+TBCPzqHuW6cVNInYG2dRG7nSbPmlia9Kckm7Ak2elKC2tN
	 Ab1bJDaiKWpgsxdm8vs97yn+34hvV133bHVwjZTsRroT9+5DqirwAPQ5z0riHLsSWm5G8
	 7DvsOw+WLmWdfuJ6Ve4jhMByaPwk+QKIyoyEE7Q3snOFs58VOVYHv6Oyv+kspPGf5ORmO
	 auAEPtrdJgEZIOH3spc/gHY7I+yyMz6LXPImNjhv6TtdEKVjVEnru8s3c8HVxm4eGuzy+
	 mRo5hgBjN5gXwbRFGZCaKK6YXWCiT+sljLKSt7cO1/H8TXTc0/FmF+kWhlgEtjmqfYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7fyVgbz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCDF606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 12:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7fyVgbz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66AA91F000D9;
	Wed, 23 Dec 2026 12:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028864;
	bh=zFyNsFcM70Nacqjp0RXu1oG8q+UjB7GR44D0f2F1sCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F7fyVgbz91f+OmQ45oBdHtyOViqmvMojQYhIKelMpyFZfR2ZtOsZQvvApZIaC9+4q
	 S5Xs0/0MSjMJMAfoHhLXdEayFhyuuWNMoigji8hzssrRsdVLJtu9kgrcGi2rITj6qe
	 yfAb9a9l/ezO8RIELcPY3oBBQKDUVVvoOY78fQS2HwW2EX6dH7W5s7bsY6mGjJds3k
	 jSU/Lb+gJaXTGWCBYuDA07B4o1jQB4+K3vmPX8ZBVlAd61boFSLq03yA/76LD3zTdt
	 +8wmKu4GC+q4oNQz3iQge7wCsQVkFsyXnp8sW7DBXbXYYc/JqWdE9bDSpYBps5QLt2
	 spTuKUDx0JTzQ==
Message-ID: <sashiko-outbox-286085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] scsi: smartpqi: Free OFA host memory when the
 controller is removed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <179802815707.3367695.6445661894987334915@gmail.com>
References: <179802815707.3367695.6445661894987334915@gmail.com>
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
Date: Wed, 23 Dec 2026 12:27:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: smartpqi: unsynchronized ofa_memory free races with OFA
  workers
- [Medium] scsi: smartpqi: DMA-after-free of ofa_memory if reset skipped
  or fails
--

commit 6118f349d985fd7561393afa7155583af6dc38a1
Author: Alex Guo <alexguo1023@gmail.com>

scsi: smartpqi: Free OFA host memory when the controller is removed

This commit calls pqi_host_free_buffer() on ctrl_info->ofa_memory in
pqi_free_ctrl_resources() so Online Firmware Activation host buffers are
released when a controller is removed.

> diff --git a/drivers/scsi/smartpqi/smartpqi_init.c b/drivers/scsi/smartpq=
i/smartpqi_init.c
> index 9401d93474044..4ebeca62ef43f 100644
> --- a/drivers/scsi/smartpqi/smartpqi_init.c
> +++ b/drivers/scsi/smartpqi/smartpqi_init.c
> @@ -9098,6 +9098,7 @@ static void pqi_free_interrupts(struct pqi_ctrl_inf=
o *ctrl_info)
>  static void pqi_free_ctrl_resources(struct pqi_ctrl_info *ctrl_info)
>  {
>  	pqi_free_interrupts(ctrl_info);
> +	pqi_host_free_buffer(ctrl_info, &ctrl_info->ofa_memory);

[Severity: Medium]
Can this unsynchronized call to pqi_host_free_buffer() race with the OFA
workers and double free ctrl_info->ofa_memory?

pqi_remove_ctrl() cancels only rescan_work and update_time_work; it does
not wait for OFA completion or cancel event_work, ofa_memory_alloc_work,
or ofa_quiesce_work.  pqi_host_free_buffer() has no internal locking and
clears host_memory only after freeing all chunks and the descriptor block:

CPU0 (remove)                     CPU1 (ofa_quiesce_work)
pqi_free_ctrl_resources()         pqi_process_soft_reset()
  pqi_host_free_buffer()            pqi_host_free_buffer()
    load host_memory                  load host_memory (same ptr)
    dma_free_coherent(...)            dma_free_coherent(...) <-- double free
    kfree(host_chunk_virt_address)    kfree(...)             <-- double free
    dma_free_coherent(host_memory)    dma_free_coherent(...) <-- double free
    host_memory =3D NULL

If pqi_ofa_memory_alloc_worker() runs concurrently, pqi_host_setup_buffer()
publishes host_memory before setting bytes_allocated, so this call can
free host_memory out from under chunk allocation and leak the chunks (or
still leak the whole buffer if the worker runs after teardown).

[Severity: Medium]
Can pqi_host_free_buffer() free ctrl_info->ofa_memory while the controller
firmware is still DMAing to it?

The commit message assumes pqi_revert_to_sis_mode() has already reset the
controller, but during an OFA soft reset pqi_process_soft_reset() clears
ctrl_info->pqi_mode_enabled before calling pqi_ofa_ctrl_restart().
pqi_remove_ctrl() then skips pqi_revert_to_sis_mode() while rebooting
firmware is actively using ofa_memory.

Even when pqi_mode_enabled is set, pqi_remove_ctrl() ignores errors from
pqi_revert_to_sis_mode(), and pqi_reset() returns early without writing
device_reset if sis_pqi_reset_quiesce() fails.

Because pqi_host_free_buffer() also runs before pqi_cleanup_pci_init()
disables PCI bus mastering via pci_disable_device(), the controller can
continue DMAing into freed coherent memory, risking host memory corruption
or IOMMU faults.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179802815707.336769=
5.6445661894987334915@gmail.com?part=3D1
