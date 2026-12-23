Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021464;
	b=Jz13WXIegqxFJRVAFeUMi9qeW8gdhdMF0UsQ1BMyNLgpJRtjoa3YE88xjhzL7a5haPK7
	 Kbp5zFudujSajc9H866HZONk4WWNDHhLxWwRv0ES7hWOnfxGlUWdOw2XtdyJwm13PFCyx
	 Ekq10O1pM+vtODHQ0mHP2wE8mfUUSOoomAorHZAMRLAnRHnxTQ6bfN4D3edKwmzVtAh2H
	 23mzKe3DgnXPEeGev8EnfCeQAjkZW0l5a1MsDSfOr7rLVH+8nxXRM6YhUayIWkCWLnG28
	 fGPCAFlHRz1BooSaCG06VKxC18tEa71m9HLo67idD3JFbUd0i1/8g/GgnAdhI+FE7WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021464;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l958Okk00p85jBQ1zAmbzTgrWqfiyD6aHlDShvPhz8M=;
	b=NIrgAaNhPd0l9wBANg+JUyLO9zyZwibIZmQV+O7zgIqtQ8zpo5YqzjIfwcPVHfQrS+mZ
	 qT7YEzhg6qAVnxbmAUZmIEkzBMBv1sl0RUYZPFOmcPId3ZCvtoFNwM+bkxjHM7gjVvOpZ
	 u2a8MLZobyjsYAUUgEG+VMfkIFfTDnWf0Jd4A1LyI9oSOSNVJCIQCeRTS5wk3dq/wYSRD
	 usx8lqq6XtsNjoYnN5M7Om2hVG5dHjwxeVDzBDKsvd/9YxkU4OlEqEHH1cTKyAfHqXiWX
	 sjJuHkgP2RN7cisMG2Fbnlrj2WNbYaE3JdU2H3NWNiUXlgVBtdbl7/FT8jp3B//ZTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9Uz46ui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71E6606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9Uz46ui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5525A1F000DC;
	Wed, 23 Dec 2026 10:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021464;
	bh=l958Okk00p85jBQ1zAmbzTgrWqfiyD6aHlDShvPhz8M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=m9Uz46uiTfIzwS7diGOnvHYahs5/OYm9I9l4fXu/yQyh29I819V++FSnwvJj8PDO3
	 yEwVabsyoYg1du+sxx9u+jZGwwNMR+E1acO3Cr11W0a5jO/UMf9vmOPBTi/zZVh928
	 DoJSOALlPNoju1E53YSZ1GRVH9khITxgWXfo9LR5moC9+7yitWX3bBpUL+qIAMUt+t
	 Qc20bkQB4AS7e0MI2tcS5XR/fQe9+AJ0Fw06/EoH/9bu6S0UsZjt0Pz5QWuviOW9MU
	 fz9mvY2/HOlwifSAv41R2Uo7UcQlI+NP8qAWJ+OExnD1Cfbju8ceItk67kU2gkNgPf
	 /TwWxqGk/O8MA==
Message-ID: <sashiko-outbox-285916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/12] scsi: megaraid_sas: bound RAID map descriptor
 element counts in MR_PopulateDrvRaidMap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261223182216.16251-7-sweeti.vandure@broadcom.com>
References: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
 <20261223182216.16251-7-sweeti.vandure@broadcom.com>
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
Date: Wed, 23 Dec 2026 10:24:23 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] scsi: megaraid_sas: MR_PopulateDrvRaidMap() leaves partial
  map on error
- [Medium] scsi: megaraid_sas: hardirq/host_lock storm on dynamic RAID
  map rejection
- [Low] scsi: megaraid_sas: duplicate bounds-check blocks in
  MR_PopulateDrvRaidMap()
- [Low] scsi: megaraid_sas: missing READ_ONCE() on DMA desc_elems count
--

commit 14ef50049561618961542ae5430f3e41929576a7
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: bound RAID map descriptor element counts in MR_Populate=
DrvRaidMap

This commit validates firmware-supplied descriptor element counts against
their destination array capacities in MR_PopulateDrvRaidMap(), returning 1
if any descriptor exceeds its limit.

> diff --git a/drivers/scsi/megaraid/megaraid_sas_fp.c b/drivers/scsi/megar=
aid/megaraid_sas_fp.c
> index b8b388a4e28ff..394a1a41323ee 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_fp.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_fp.c
> @@ -195,34 +195,60 @@ static int MR_PopulateDrvRaidMap(struct megasas_ins=
tance *instance, u64 map_id)
>  			le32_to_cpu(fw_map_dyn->desc_table_size);
> =20
>  		for (i =3D 0; i < le32_to_cpu(fw_map_dyn->desc_table_num_elements); ++=
i) {
> +			u32 desc_elems =3D le32_to_cpu(desc_table->raid_map_desc_elements);

[Severity: Low]
Should desc_table->raid_map_desc_elements be read with READ_ONCE()?

desc_table points into fusion->ld_map[], which is DMA-coherent memory.
Without READ_ONCE(), the compiler is free to reload the count from DMA
memory after the bounds check (for example across the ldTgtIdToLd loop),
allowing a concurrent DMA write to bypass the check.

> +
>  			switch (le32_to_cpu(desc_table->raid_map_desc_type)) {
>  			case RAID_MAP_DESC_TYPE_DEVHDL_INFO:
> +				if (desc_elems > MAX_RAIDMAP_PHYSICAL_DEVICES_DYN) {
> +					dev_warn_ratelimited(&instance->pdev->dev,
> +							     "RAID map descriptor has too many elements (%u)\n",
> +							     desc_elems);
> +					return 1;
> +				}

[Severity: Medium]
Can returning 1 here trigger an unbounded hardirq and host_lock storm on
async map updates?

When an async RAID map update completes via megasas_isr_fusion() ->
complete_cmd_fusion() -> megasas_complete_cmd(), megasas_complete_cmd()
runs under host_lock in hardirq context and still calls
megasas_sync_map_info() when MR_ValidateMapInfo() fails:

drivers/scsi/megaraid/megaraid_sas_base.c:megasas_complete_cmd() {
    ...
			if (status =3D=3D MFI_STAT_OK &&
			    (MR_ValidateMapInfo(instance, (instance->map_id + 1)))) {
				instance->map_id++;
				fusion->fast_path_io =3D 1;
			} else {
				fusion->fast_path_io =3D 0;
			}

			if (instance->adapter_type >=3D INVADER_SERIES)
				megasas_set_ld_removed_by_fw(instance);

			megasas_sync_map_info(instance);
    ...
}

Because instance->map_id is not incremented on failure,
megasas_sync_map_info() re-submits MR_DCMD_LD_MAP_GET_INFO with
MEGASAS_DCMD_MBOX_PEND_FLAG using the old map's stale sequence numbers.
Firmware then immediately completes the DCMD again with the same oversized
map, repeatedly memsetting drv_map (~1.33 MiB) and fusion->max_map_sz
under host_lock in hardirq context and starving SCSI I/O.  Skipping
megasas_sync_map_info() on validation failure, as the boot and resume
paths already do, would avoid the loop.

[ ... ]

>  			case RAID_MAP_DESC_TYPE_TGTID_INFO:
> +				if (desc_elems > MAX_LOGICAL_DRIVES_DYN) {
> +					dev_warn_ratelimited(&instance->pdev->dev,
> +							     "RAID map descriptor has too many elements (%u)\n",
> +							     desc_elems);
> +					return 1;
> +				}

[Severity: Low]
This six-line bounds check and warning block is duplicated across all four
switch cases, and none of the warnings report which descriptor type failed
or what limit was exceeded.  Could these share an error path that logs the
descriptor type, desc_elems, and capacity limit?

[ ... ]

>  			case RAID_MAP_DESC_TYPE_SPAN_INFO:
> +				if (desc_elems > MAX_LOGICAL_DRIVES_DYN) {
> +					dev_warn_ratelimited(&instance->pdev->dev,
> +							     "RAID map descriptor has too many elements (%u)\n",
> +							     desc_elems);
> +					return 1;
> +				}

[Severity: Medium]
Does returning 1 mid-loop leave fusion->ld_drv_map[instance->map_id & 1]
partially populated?

MR_PopulateDrvRaidMap() writes header fields and earlier descriptors
(including ldTgtIdToLd) before reaching ARRAY_INFO or SPAN_INFO, so a
failure here leaves valid LD indices in ldTgtIdToLd while ldSpanMap stays
zeroed.  On in-place callers like megasas_get_map_info() during probe or
resume, non-fast-path consumers such as
megasas_set_dynamic_target_properties() and megasas_build_ldio_fusion() do
not check fusion->fast_path_io and rely on ldTgtIdToLd remaining 0xffff,
so they configure LD properties and I/O routing from zeroed or rejected
map data.

Validating all descriptors in a pre-pass, or resetting drv_map to zero and
ldTgtIdToLd to 0xff on a shared error label before returning 1, would
match the other RAID map layouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223182216.1625=
1-1-sweeti.vandure@broadcom.com?part=3D6
