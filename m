Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924120;
	b=C1DWqu6Kgn+51IGoLB5sRyNtBOKJVGm0/cEiElzbOm/XDqwsZ3y6vv51wwm0Wbr/VvnO
	 g66ZcKrLkDXIRUHVpPpCsa0Qk6r0iSw4U+7lgftmrzk+l9kRl78dICLCkYwi9fAbmbY74
	 eiWTlLB+F+KwB98A0hcKlTruuWbakHbdE7DYOHooIa9HBHLqLLLbaal1eQspm8rKzzpoO
	 GMoaTb/ufDdzlVc9X+nIVmKLTI3P6jKrEcXD3iQ3ZX7nv1VRy26WSct170UgCH4zP2mA0
	 ycZoJt8YG5s0imiDQhPeOxd4pj3iB0+A6f4nq+o+um6WUnNetkbps60anI+J8KJdDCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924120;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rKA4/IT7gC4PNWbuu5ZeXCszbM+aLjNL4c2cNDI/tzc=;
	b=fm121zySeAv3RrEWP/RNitKxQxcaxZYcTsdYhquKvBtkuKiTRxqmQcGTTXQEk6M6TpZK
	 /V63PQOVR0PAYCjujqd3MzBcCKZJBm6F/NaurPMWCYkZe5kQ+fHc6ft99lVMuO2EG7FsJ
	 LxGY27QLsJXKjghIjz0otxgF8q+5f3yC2EbWaZKFMJg2FFzccJwon3d7FYCqVuuYfk2GN
	 QtXjU3WqtwtQzvdzsYOZla7/RLGawLqJubRh2QktQsUoboFvazdnbUiK0fkUFYtmS6NJN
	 M0abY9ubNZ6Zg0si6hNoF/paoe6ho+felcAIT3m7doDj34f0A9vZLUPKrIjStU1GfFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqpZeGMF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A80606A68D;
	Tue, 22 Dec 2026 07:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqpZeGMF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32FD01F000D9;
	Tue, 22 Dec 2026 07:21:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797924119;
	bh=rKA4/IT7gC4PNWbuu5ZeXCszbM+aLjNL4c2cNDI/tzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CqpZeGMFml42FdCn0rkLM1KaLCoh0gwlfJRiY6X53Tj7ki0MRPcB9yVqgoen4pXFS
	 eKcMBVE595mNba+yLRR6wDcPhsfrofj4oS7v9a1OvQFBmrpRxWpANaU01amnMVf8KW
	 poVlqhrI/74vSISiQ/cGMLmgm7QeViFD20A3HCEo5g5MfUc14pS7wUrJVEAC1kLqPe
	 jhChNXi+DWT9G9qgps7view3gE+7K7QP+MpumGAtIDyK1ffk9nBnC/oKInsc8GwvvV
	 T3Mv3cBngIPGWIz48eYfGKuCeFk3qgpglMs9iF7HQbJjVgQx5uEOJmj58vJPwBnpac
	 nz7vUs1+Tm3dg==
Message-ID: <sashiko-outbox-283922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] scsi: target: core: Fix no-data commands from Write
 Exclusive registrants
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ciro Iriarte" <ciro.iriarte+software@gmail.com>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <7f0c044e-0b69-46c6-ba39-a5b325a80806@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
 <7f0c044e-0b69-46c6-ba39-a5b325a80806@gmail.com>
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
Date: Tue, 22 Dec 2026 07:21:58 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] scsi: target: core_scsi3_pr_seq_non_holder() allows mutating
  DMA_NONE CDBs
- [Medium] scsi: target: core_scsi3_pr_seq_non_holder() permits
  DMA_BIDIRECTIONAL
- [Low] target: core_scsi3_pr_seq_non_holder() overrides explicit PR OUT
  conflicts
- [Low] target: core_scsi3_pr_seq_non_holder() duplicates Write
  Exclusive fallback
--

commit 03da72556f94907b302d905a33bc5498fbf80bd9
Author: Ciro Iriarte <ciro.iriarte+software@gmail.com>

scsi: target: core: Fix no-data commands from Write Exclusive registrants

This commit changes core_scsi3_pr_seq_non_holder() to allow any command
whose data_direction is not DMA_TO_DEVICE from a registered non-holder
under a Write Exclusive reservation, matching the fallback used for
unregistered non-holders.

> diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core=
_pr.c
> index 7b0a328766109..37562b903edf4 100644
> --- a/drivers/target/target_core_pr.c
> +++ b/drivers/target/target_core_pr.c
> @@ -578,18 +578,18 @@ static int core_scsi3_pr_seq_non_holder(struct se_c=
md *cmd, u32 pr_reg_type,
> =20
>  			return 0;
>  		}
> -       } else if (we && registered_nexus) {
> -               /*
> -                * Reads are allowed for Write Exclusive locks
> -                * from all registrants.
> -                */
> -               if (cmd->data_direction =3D=3D DMA_FROM_DEVICE) {
> -                       pr_debug("Allowing READ CDB: 0x%02x for %s"
> -                               " reservation\n", cdb[0],
> -                               core_scsi3_pr_dump_type(pr_reg_type));
> -
> -                       return 0;
> -               }
> +	} else if (we && registered_nexus) {
> +		/*
> +		 * Write Exclusive does not distinguish registered from
> +		 * unregistered I_T nexuses: refuse only commands that
> +		 * transfer data to the device, as for an unregistered one.
> +		 */
> +		if (cmd->data_direction !=3D DMA_TO_DEVICE) {
> +			pr_debug("Allowing implicit CDB: 0x%02x for %s reservation\n",
> +				 cdb[0], core_scsi3_pr_dump_type(pr_reg_type));
> +
> +			return 0;
> +		}
>  	}

[Severity: High]
Does allowing every DMA_NONE command from a registered Write Exclusive
non-holder let destructive and mutating commands bypass the reservation?

On an iblock or fileio LUN with emulate_tpws enabled, a registered
non-holder can send WRITE_SAME with UNMAP=3D1 and a zero transfer length
(DMA_NONE).  Because sbc_setup_write_same() and target_cmd_size_check() do
not reject DMA_NONE, sbc_execute_write_same_unmap() discards the blocks.

On tcmu LUNs, DMA_NONE commands such as WRITE_SAME(16) with NDOB=3D1,
FORMAT_UNIT, or SANITIZE now reach userspace under PR emulation.
Zero-length write commands such as WRITE(10) or UNMAP also arrive as
DMA_NONE and complete with SAM_STAT_GOOD instead of a reservation conflict.

Allowlisting the safe no-data commands in the switch statement of
core_scsi3_pr_seq_non_holder() instead of relaxing the direction fallback
would avoid these bypasses.

[Severity: Medium]
Should this check reject DMA_BIDIRECTIONAL as well as DMA_TO_DEVICE?

Fabrics that pass DMA_BIDIRECTIONAL to target_init_cmd(), such as
xen-scsiback and efct_lio, now bypass Write Exclusive for registered
non-holders.  rd_execute_rw() and fd_execute_rw_aio() treat any direction
other than DMA_FROM_DEVICE as a write, overwriting the reserved LUN.

On efct_lio, transport_generic_new_cmd() also allocates uninitialized
kernel pages for data CDBs and skips write_pending() when data_direction
is not DMA_TO_DEVICE, writing host memory onto the LUN where it can be
read back.

Checking explicitly for DMA_FROM_DEVICE and DMA_NONE (if keeping a
direction fallback) would prevent DMA_BIDIRECTIONAL commands from passing.

[Severity: Low]
Can a zero-length PRO_RESERVE or PRO_REGISTER_AND_MOVE from a registered
non-holder now override the explicit conflict set in the switch above?

Those service actions set ret =3D 1 with other_cdb =3D 0, but the early ret=
urn
checks if (!ret && !other_cdb) and lets them fall through here.  A DMA_NONE
request now returns 0 and reaches target_scsi3_emulate_pr_out(), returning
TCM_PARAMETER_LIST_LENGTH_ERROR instead of SAM_STAT_RESERVATION_CONFLICT.

[Severity: Low]
This branch now duplicates the we && !registered_nexus fallback earlier in
core_scsi3_pr_seq_non_holder().  Checking ((reg_only || all_reg) &&
registered_nexus) first lets a single else if (we) branch handle all
Write Exclusive non-holders and removes the dead !registered_nexus check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/3b6ef252-c1c7-4f71-=
8c40-0acdf84a8c7b@gmail.com?part=3D1
