Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643620;
	b=DqOFGtBCSRAGT3gjjEFNd4AM/ajlGBATgP/UdjD6M+jU7RvnMwXnQbmlrjNjlYocxJbm
	 yW+t/bOS4qLGXtDOpbVkqwT9wMWE7CGypAVANDxr5f4Ezs3KbO2faJaL/rLd9htdSZQro
	 D375grwVga6BrTKk/eAvkYIvCq8Qm1X6xdk3y3sl0+rwdVywTyM+OvGA8BuiewTiL/aht
	 +r/jcPql+lH2HLXMBt7VmQystSHs9+jkblwLwzvaa00gEWLRQ5RN7t/ncrtC5N49pgTbn
	 nx63rQsZIkaPDpG1gEyGfxNqebFHsNknGX1Bbc2UVwoaimQayHWQ/mE8OgErN7gHOyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=z4OKdDDBjzAtOYefy1JDCuGXVZsKs5MRuG4eykcvD/g=;
	b=qMgKJQ71H/gvoCN2pGLUaeUk3nIehTK7XXt+clijFlGRPfv0yVfXknpFnAerifxnQWMr
	 xvZWYWZXIB4li+3SqTMxlStovdcSMOKxXtFePDg8TmyCtSKoijUG75+dZv7Qsr5F1T4DG
	 74+sAhfwL+MEBBRiAFWJUjc+q/i+KU+mY4mVF5LjnqcHf3JxebN/jivnPXJFgfyj5drug
	 qPiLySy3it00MWMcmArcx/e6+BtePvLF2QBj/OULPeQ9Mi/fkI7kSeox+k3m1ATQIkwFd
	 wGghMxdPZhV3zYcVINIWQjcf4Pue+0/5QJLYl647rVVo/1BbP+h5D44T9m2GEZhCO8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZxSb2lO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A66606A69D
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 11:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZxSb2lO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5E21F00A18;
	Mon,  7 Dec 2026 11:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643620;
	bh=z4OKdDDBjzAtOYefy1JDCuGXVZsKs5MRuG4eykcvD/g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CZxSb2lOLH1DkcNnsiYRsmioaUAnCMqSfJq1YsQXje+gbSmTTvVX228dv1VRvUTFH
	 Dv6Nb1TRUEIVNs8ybb489wFp8fBENdXFPQ1IITi5zgC+uUy+9HxyjF07tS3gV98OXe
	 MCEiu2f+ZBtP/1S4TIEr3RbZSKlJoB4vQgggpL8NM9qzEwByj9qZB+NLB8JxEXSIEb
	 zs/uE+Nc1mWjit9GLe/Q7MC6bYBCmCcldaEe5D/32/uqCOAnVxtK5PqHsi9LY+Gs9k
	 DKz3BEEKzGx2+08CywXW5L2LB++nz0DnPqOw7QkzMBCq1qc+8fQoDsZiX+4Z2DCGZk
	 gd5IW7RHXSRNw==
Message-ID: <sashiko-outbox-253920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/10] scsi: mpt3sas: Advance prp_entry_dma by prp_size
 in _base_build_nvme_prp()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261207105742.2643076-6-lee@kernel.org>
References: <20261207105742.2643076-1-lee@kernel.org>
 <20261207105742.2643076-6-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:40:19 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: mpt3sas: unconditional PRP chaining in
  _base_build_nvme_prp()
--

commit 6be7219d85dc61a5a2f0b7f9bad119b8924eb4d6
Author: Lee Jones <lee@kernel.org>

scsi: mpt3sas: Advance prp_entry_dma by prp_size in _base_build_nvme_prp()

This commit updates _base_build_nvme_prp() to advance the scalar dma_addr_t
prp_entry_dma by prp_size bytes instead of 1 byte in both increments.

> diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/m=
pt3sas_base.c
> index b33a3e49608dd..db0f6a7000d95 100644
> --- a/drivers/scsi/mpt3sas/mpt3sas_base.c
> +++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
> @@ -2359,7 +2359,7 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u=
16 smid,
>  			 *     contiguous, no need to get a new page - it's
>  			 *     just the next address.
>  			 */
> -			prp_entry_dma++;
> +			prp_entry_dma +=3D prp_size;
>  			*prp_entry =3D cpu_to_le64(prp_entry_dma);
>  			prp_entry++;
>  		}
> @@ -2417,7 +2417,7 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u=
16 smid,
>  			 */
>  			*prp_entry =3D cpu_to_le64(dma_addr);
>  			prp_entry++;
> -			prp_entry_dma++;
> +			prp_entry_dma +=3D prp_size;
>  		}
> =20
>  		/*

[Severity: High]
Can advancing prp_entry_dma by prp_size now cause an 8-byte out-of-bounds
write past the pcie_sgl DMA pool buffer and DMA corruption when an NVMe
encapsulated transfer ends on the last slot of a PRP page?

The page-boundary check in _base_build_nvme_prp() only tests
if (!page_mask_result), without checking whether more than one page of data
remains (length > ioc->page_size).  Previously, incrementing prp_entry_dma =
by
1 byte kept it from reaching the page boundary on a single-page PRP list.

Now, when the final data page lands on slot 511 of a 4 KiB PRP page, the
loop writes a chain pointer there instead of dma_addr.  Because no further
pages remain, the NVMe controller treats that slot as a data page address
and DMAs payload data to or from adjacent pcie_sgl pool memory.

Immediately afterward, prp_entry++ advances past the end of the page and
*prp_entry =3D cpu_to_le64(dma_addr) writes 8 bytes out of bounds whenever
_base_allocate_memory_pools() allocates a single page per SMID (which holds
for all Kconfig CONFIG_SCSI_MPT3SAS_MAX_SGE values on 4 KiB pages).

Guarding the boundary check with length > ioc->page_size, as
mpi3mr_build_nvme_prp() in drivers/scsi/mpi3mr/mpi3mr_app.c does, would
prevent chaining on the final data page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207105742.2643=
076-1-lee@kernel.org?part=3D5
