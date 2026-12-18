Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586062;
	b=RHOH+GU2d/p8bhNTjqtXqFPx0JXpcEUjOIcO8dC8DfJkKj5V48alj4HlOgLCGZKT2PNl
	 as9eYbF8N4y8e5qX1dax52BJw1PdtWqUI0XfAeeeO5eINAAGSsWEZTwEbECpdLinsPLXz
	 wPsGjtZLUzFvePWSnYJnE+CmZf49jXduyZgN5QB6THQQRdos/J4b/lpQ4JZw4XZHx2fAQ
	 5db0UxDIwugqfbU8WeHhEBGJIQBFUL2Ah7Ac1bL4YcpIit/xqTM5NcxIUSFDOFHMba4gR
	 0vZfs74/zAtfzM1eBYylDtveuolArPXeCpMCq+VkmBEmghFOomwupv9qYMcQnA/TdWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586062;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H0snSggd8KEg6EQGueXIRVKBIFeVgLpktBT1teIuVAw=;
	b=KsYlJWgighxF7r9q6lCCc0DU5ruJ08HE2m9/A0mI+mMUjr9QWo3pN6sh0GQUYVPlpzmD
	 OtXaIv+eAG4lHCJRfhe8LxHEOFS3OWeY8OhTvG24xVorpbDC6qRSX0oynir5HCC34LOip
	 uAgcQVGmwi2UUbLBeuAlFD7p443fUHhPUJqaFTjjT1lZrogb8p/+bC6/LGLTn8OYJFfKu
	 Gm/ZHjfduBAVvFG1JCugbflUqYYjY7GyzVshbb7AGIxmLRqsq2qR5YBmWzdGFTw/GaDQH
	 9z0pCaG9HF1aTu+jeyE/egVMDe5KQW2274uNMVudagjSd6ZGX4Lu4i8gBxEos7CgGdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqJKgbEr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00516606A32E;
	Fri, 18 Dec 2026 09:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqJKgbEr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2BA61F000DA;
	Fri, 18 Dec 2026 09:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586061;
	bh=H0snSggd8KEg6EQGueXIRVKBIFeVgLpktBT1teIuVAw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hqJKgbEr4BMZULXeHQaK5n9f44Kqm/SSdMAcZZoKU2zhXc2+uE0mJ9O+m3/fbbGgh
	 5t6UOxfeS7HFu09+6BMlcc2SQRriXphMZL7F+l5nZJhjfHseO/Jtq6xb15soxOL9hM
	 otEDbwJwV5mTr5PpjCdLFq+WU1C70PBtNZ8p6KQY5wcIDQzi8j1aS8nnll8eiCJuDc
	 OtfwGnQYfDQOBY48Sem30hY4/akponEYE3w2bII4Iq3f0kGNUfwJbx8esG/5ru0D3i
	 TnSXBNpG5ZczyivaziFcprC/TLput7aqe5JskAmHfKqU/Oym/Q5j5kTCcPoRWhKdwX
	 4Ycz0va0nZx9g==
Message-ID: <sashiko-outbox-277173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/7] scsi: hisi_sas: Handle PCI state restoration
 failure after reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Cheng" <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com, vishal.l.verma@intel.com, djbw@kernel.org, karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com, ogabbay@kernel.org, yangxingui@huawei.com, James.Bottomley@HansenPartnership.com, mkp@kernel.org, jeff.hugo@oss.qualcomm.com
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org, linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-crypto@vger.kernel.org, qat-linux@intel.com, dmaengine@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org, kvm@vger.kernel.org, virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org, newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com, vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217091617.24097-7-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-7-icheng@nvidia.com>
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
Date: Fri, 18 Dec 2026 09:27:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: hisi_sas: uninitialized rc in hisi_sas_reset_done_v3_hw()
--

commit 5e9ab05644c0fb5d71e04e2ba886d78d304f6245
Author: Richard Cheng <icheng@nvidia.com>

scsi: hisi_sas: Handle PCI state restoration failure after reset

This commit updates hisi_sas_reset_done_v3_hw() to skip controller
reinitialization when PCI state restoration fails and take the existing
failure cleanup path instead.

> diff --git a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c b/drivers/scsi/hisi_s=
as/hisi_sas_v3_hw.c
> index 15c8b75caa10f..d455b43b6197e 100644
> --- a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> +++ b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> @@ -5161,11 +5161,12 @@ static void hisi_sas_reset_done_v3_hw(struct pci_=
dev *pdev, int restore_status)
>  	struct device *dev =3D hisi_hba->dev;
>  	int rc;
> =20
> -	hisi_sas_init_mem(hisi_hba);
> -
> -	rc =3D hw_init_v3_hw(hisi_hba);
> +	if (!restore_status) {
> +		hisi_sas_init_mem(hisi_hba);
> +		rc =3D hw_init_v3_hw(hisi_hba);
> +	}
>  	if (rc) {
> -		dev_err(dev, "FLR: hw init failed rc=3D%d\n", rc);
> +		dev_err(dev, "FLR: recovery failed rc=3D%d\n", rc);

[Severity: High]
Is rc left uninitialized when restore_status is non-zero?

When rc happens to be 0 (always under CONFIG_INIT_STACK_ALL_ZERO=3Dy), the
error path is skipped and hisi_sas_controller_reset_done() runs on an
uninitialized controller.  When it is non-zero, dev_err() logs stack
garbage instead of restore_status.

Initializing rc to restore_status would fix both cases and avoid a
-Wmaybe-uninitialized build warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217091617.2409=
7-1-icheng@nvidia.com?part=3D6
