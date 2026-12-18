Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586057;
	b=5RxR+TxdcHltbedotMXLTaZgqFDt9pnVxEmDpRWBLXBQo8+RMiY5/cNhD2EFQDpIkvIr
	 qGNZJSPspp/Lg8t6Qph4e8HTIspablX6nZY1wD9fR/QvlP/ivgP++1SA+Y4m26g0gHBIu
	 /8HoGJxl2seJs/9bvchagyINYNW0D2wk/8mKzTBfzzQ79hT/UMmuQr0oindtF2/sg3AxS
	 SMSqgg36cF8O3mGCN+wvyK1pN3ILoBqPmrTZ1j1YpS0ppWodH2zrxeX+hDnLp424MmNDQ
	 1chp3cLyYXTfYk51Whx7e5Whm44HQ0Vo42e1AhQ3hSFxGwiyXdLJCew8xBVmnDPH/vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IEE5oFR1/g4IrBr6ga43Y1fT5l3/6AbmB6XCDrky3cs=;
	b=U8FjAuBvVCiOQeHFuj+TQVmPL1clOTQDyrNz0KZXtU3uW/VO9P0F+RpgMhitg7zei+rY
	 O7+7S9fW5SfNMwcGm8upysJc40bClQDURujWdjcJDpTve95wO1HSNuu+hcVv5C+9zyW0e
	 qfnaWKTpS4j34IYV7i5jjd1+e08FR/dV0mJ3mVklpG9CSEpNkApgmUwWXs/DJR23FacB9
	 3Uun56/RAbJllRIgsPVa2Jct3dBi84aD/fbo5oMj4XVSikkvywxEw4O+DDPYVcwmp2gOg
	 NKcwXtf6cCU6azoFug1uKuASauansHrgcKMji84itvRwFKrTQhQhfXN2GVC0l4MAoOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRHoNqPt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8545A606A32D;
	Fri, 18 Dec 2026 09:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRHoNqPt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57771F000D9;
	Fri, 18 Dec 2026 09:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586057;
	bh=IEE5oFR1/g4IrBr6ga43Y1fT5l3/6AbmB6XCDrky3cs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dRHoNqPtJsHRMh/H/QUqREVOeFI4Lz4jE6WMW8/NoPvgWEQVXC93sCp6VWaatglJ1
	 f0fLFX41ivuSOgBoH23Y/mF2n2dinxzUWP94GyuWSZkDcT9F8JId/migC+kyb0t6oA
	 5flC3NKnCGxsR0SUzR/3nuw4ASgoBPlLAGCrti173fnCeLpcK4vYRtJ17CLckZ2QJ5
	 6dxOT5I5+KpfQM/w/sSrwJ3wtPp0n20hRLBv6LsDEtgJApnfzNzTQuS6z+/fNYZIZC
	 eCztg3lj+sRzEWtBRZ9Wx5vbFCPAYN7ZIpRO8Q7ATC2I/fkcAwj4sN7MTE3tY11Pnh
	 Qyn9gh6g9p4Rg==
Message-ID: <sashiko-outbox-277168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Cheng" <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com, vishal.l.verma@intel.com, djbw@kernel.org, karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com, ogabbay@kernel.org, yangxingui@huawei.com, James.Bottomley@HansenPartnership.com, mkp@kernel.org, jeff.hugo@oss.qualcomm.com
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org, linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-crypto@vger.kernel.org, qat-linux@intel.com, dmaengine@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org, kvm@vger.kernel.org, virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org, newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com, vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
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
Date: Fri, 18 Dec 2026 09:27:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: Spurious pci_warn() in pci_restore_state() for disconnected
  devices
--

commit eb6181175f4663e78ed58298aacdb51192284a93
Author: Richard Cheng <icheng@nvidia.com>

PCI: Report inaccessible devices during state restoration

This commit changes pci_restore_state() to check whether config space is
accessible before and after restoring state, returning -EIO if either
check fails.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 7c6f2aba81443..ef274cd4e48c5 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -1880,9 +1880,19 @@ static void pci_restore_config_space(struct pci_de=
v *pdev)
>  /**
>   * pci_restore_state - Restore the saved state of a PCI device
>   * @dev: PCI device that we're dealing with
> + *
> + * Return: -EIO if config space appears inaccessible before or after
> + * restoration, or 0 otherwise.
>   */
> -void pci_restore_state(struct pci_dev *dev)
> +int pci_restore_state(struct pci_dev *dev)
>  {
> +	int ret =3D 0;
> +
> +	if (!pci_dev_config_accessible(dev, "restore state")) {
> +		ret =3D -EIO;
> +		goto out;
> +	}

[Severity: Low]
Will this log spurious pci_warn() messages for devices that are already
known to be disconnected?

During surprise removal, pciehp_unconfigure_device() marks downstream
devices disconnected.  Unbinding a runtime-suspended device calls
pci_pm_default_resume_early() via pm_runtime_get_sync(), which invokes
pci_restore_state() even after pci_power_up() returns -EIO.

Since pci_read_config_dword() synthesizes ~0 for disconnected devices,
pci_dev_config_accessible() logs a warning on every expected unplug,
regressing commit 299fad413367 ("PCI/PM: Skip resuming to D0 if device
is disconnected").

Checking pci_dev_is_disconnected(dev) before pci_dev_config_accessible()
would return -EIO silently for already-disconnected devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217091617.2409=
7-1-icheng@nvidia.com?part=3D1
