Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909325;
	b=gJi8hJ281h8qZR/17bx0Xg06owz49LHyoOLytAVYm54LRVbioqNOSH3//2ZBkeI/ps8q
	 6sRMdBRTXdSEskQIp94dUv53YvQxrP3oZ8w/qeR7yrKQJJOBM4HvPr1NZDJAUpWZ7I4nK
	 MvsD8ehyrTw0kP6/z+H3xLoT9cR4o53cKReK68zht+huz0RxSGAuUEmuZ5UUTQnC3v+Lj
	 eNUyk/PACuut6loNfMWpavdSatGbJs1/VlD6Fl+8cxiLyGbmXYDUXgaFP2g/nQnYZmAHP
	 yaFy2axLem1aG497wkb5DRvJ9JM2O/ZeWTLpV6ZAnbGSSDGZF3HXaXO+33HJETkM5Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uovX1MtAGAHzZq83KOEfCpZlnpndzgpSMV8WncIvlU8=;
	b=jYR4TS6IiFm95+U19SrTG9o4v3O0i+wmrxAMeEp1PecTl2rvdMl73HcP6fXGX+eRL3zj
	 XoLJDFZpbtCb+Avv7/aiYPvDMt4w5QAGaJgCwcbPFUsPf87BsY729xgscDaQo/2X6BkKN
	 I64UazoqlOAplSqttZTQUZ23RJzZJSyEkDdiTV6iLVItZkIvtlv8XVBLmtWxOousyz8Tc
	 ZGMZXig5IpGgvcZV8dMjdohHKfUqs3Zz/aoCxrPbpnOg4nEleREu49lgssG7LOdbiVtvf
	 Vrwt97EBI7GrOAXFPQVfvu1UVYsUcZj0YfPcN1BlCpMacOodmxM28QhuvPiZKDxSaiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGfne8ke;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99878606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 13:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGfne8ke
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EBD11F0092B;
	Thu, 10 Dec 2026 13:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909325;
	bh=uovX1MtAGAHzZq83KOEfCpZlnpndzgpSMV8WncIvlU8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fGfne8keMnuMBQR2qAkFarHz/+pltrlTEavR7oTbH5/rvwlRAgCPdVrXwFips14LD
	 3oZklUXd0B8EzU9Fj9RRdTTUaLh7mmUZi1mvTt19te3oaOEZqovXW9jb/LelKEb6xY
	 tyAjacKAGcYU6Y1aHu6Zx9MMguegMFUr3r/XckrIeqC1H66cPz/OWWfGjmDISu+Pd8
	 fAi1ot2a/nFizll7/4965B+1AMNdugZHeeNb9uuuJQXkGrrWp2KxH+pHQLqWX4732+
	 GGjYK3RHDETBok7mjvos/ndUQu3cCbP9RJVucSKRkS/o+oRPFHr9wc/00tIifof7nw
	 x5Im8EY5/rCkg==
Message-ID: <sashiko-outbox-261156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/12] scsi: mpt3sas: Reject NVMe encapsulated
 transfers exceeding PCIe SGL buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261210131226.2354828-9-lee@kernel.org>
References: <20261210131226.2354828-1-lee@kernel.org>
 <20261210131226.2354828-9-lee@kernel.org>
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
Date: Thu, 10 Dec 2026 13:28:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: mpt3sas: missing kernel-doc for pcie_sgl_sz and
  _base_build_nvme_prp()
--

commit 339beee62782e042ac15f709a4fa3d209c731be9
Author: Lee Jones <lee@kernel.org>

scsi: mpt3sas: Reject NVMe encapsulated transfers exceeding PCIe SGL buffer

This commit records the per-SMID PCIe SGL buffer size in ioc->pcie_sgl_sz a=
nd
adds bounds checks to _base_build_nvme_prp() so NVMe encapsulated ioctl
transfers that overflow the PRP buffer return -EINVAL.

[ ... ]

> diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.h b/drivers/scsi/mpt3sas/m=
pt3sas_base.h
> index 47255bf9cdda1..94f564230aad2 100644
> --- a/drivers/scsi/mpt3sas/mpt3sas_base.h
> +++ b/drivers/scsi/mpt3sas/mpt3sas_base.h

[ ... ]

> @@ -1519,6 +1519,7 @@ struct MPT3SAS_ADAPTER {
> =20
>  	/* PCIe SGL */
>  	struct dma_pool *pcie_sgl_dma_pool;
> +	u32		pcie_sgl_sz;
>  	/* Host Page Size */
>  	u32		page_size;

[Severity: Low]
Should @pcie_sgl_sz be documented in the kernel-doc comment for struct
MPT3SAS_ADAPTER?  Adding an undocumented non-private struct member causes
kernel-doc and make headercheck to warn.

In drivers/scsi/mpt3sas/mpt3sas_base.c, changing _base_build_nvme_prp() from
void to int without adding a Return: section to its kernel-doc comment also
triggers a warning under make W=3D2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210131226.2354=
828-1-lee@kernel.org?part=3D8
