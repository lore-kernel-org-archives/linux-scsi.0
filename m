Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880444;
	b=JeS2n+gkGf/wgAMH1A12R7e/UtUgBIXX9rdR+5bq+i1Ig48gk3ZPHbaL8CpXATnXV8Fn
	 WhBX8WbWWY2hB4ErwUsiLQkfharc8weGFOFEU0WP+OddVShBiOi+cVdVIx69uXkS7ZtcY
	 drju68kS6EN+7tDgW2n/FaoVz9tkz+ImblV5JXTZTjg7UxeBpIuAO2a5h3fnpbouCgPnt
	 y42aP0MG800WCdLO4ogTKJ9djYMdoFtznVBTy5kkr0xYaJynw61HwEKhZUAzJWCXgl13m
	 j87u1sefrDZi2LLClYE3XZDxmZhrDuUIOqZf0hYVncvI5O0tF4v8PWIanq/fRfoKEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C9KB0Fc1d/kDY+kGet2sQQyMCJB9iBFLfVWy4Btu08k=;
	b=12LYkyNnLCnXL4tHamR4jt22PfjkmpBSjLUUz7aId40uzSlzms0g2D4IluEJKTnQ1QXP
	 +zffbYn+UnTApW89r5Fw20Lbr8+Sdw3NZqZgxHhVKWWCwf1VWqBjypq6OhRGw43ATI4O3
	 3A6rgvoJ/JLH7oDKjUVpvM+8YYGXOUQF86525SuwozVDc+VvfdterxdxKkhhF2Lmq2IkI
	 28X9huB4/avCNkDap20nAWT3SZL9jmCK1DrvCjcxrFC9uK85/n833/ErpOBWN8wE4Ozgp
	 uNjkLIQdTOvfsCwNOdXxOw5cOrUQWpKQTFHr4X66FwNsNv0PN2lR2IOGYFR1tqIufpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1JtDGQB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9990606A628
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 19:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1JtDGQB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 927061F000DA;
	Mon, 21 Dec 2026 19:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880444;
	bh=C9KB0Fc1d/kDY+kGet2sQQyMCJB9iBFLfVWy4Btu08k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=G1JtDGQBkxp85FkIOju/EvDkYOd771YzsJUQ17uiUksNJ3SMcsdVcYexQsOLvBzRQ
	 g9ekjX8/2O1+n7YOzTD+qCZHUkNAE7/1bmBEgxA95WxWyu4OWQEwffkBnFiPTQ1upw
	 0y9/crY/OBmis4/6YBTdp2eKdGDVOIMCWpc+MbfYK0By+ecJdCz/ZgclptRbpSOR6Z
	 pn1uw714oxwAaKwxDVqzFNs79f4iZt6D7DX5G8Swgj2nh46zpjIbFYW6AJTZatteIe
	 0sn6MHdi0ity5qcA5I6dtQWh7O3zmGFUUtjHc9ifXrP4zYOs8ST88ahJx+xtlHvo29
	 5hk7tqChBUXMg==
Message-ID: <sashiko-outbox-282763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/12] scsi: megaraid_sas: bound RAID map descriptor
 element counts in MR_PopulateDrvRaidMap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222013500.1464892-7-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
 <20261222013500.1464892-7-sweeti.vandure@broadcom.com>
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
Date: Mon, 21 Dec 2026 19:14:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: megaraid_sas: clamping RAID map counts enables Fast
  Path on bad map
--

commit 15cf2f41dcd3255dc7ddf147b7b988b7d44de34a
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: bound RAID map descriptor element counts in MR_Populate=
DrvRaidMap

This commit clamps the firmware-supplied RAID map descriptor element counts
in MR_PopulateDrvRaidMap() to the corresponding destination array sizes
using min_t().

> diff --git a/drivers/scsi/megaraid/megaraid_sas_fp.c b/drivers/scsi/megar=
aid/megaraid_sas_fp.c
> index b8b388a4e28ff..63c2f8518cb01 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_fp.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_fp.c
> @@ -195,34 +195,44 @@ static int MR_PopulateDrvRaidMap(struct megasas_ins=
tance *instance, u64 map_id)
>  			le32_to_cpu(fw_map_dyn->desc_table_size);
> =20
>  		for (i =3D 0; i < le32_to_cpu(fw_map_dyn->desc_table_num_elements); ++=
i) {
> +			u32 desc_elems =3D le32_to_cpu(desc_table->raid_map_desc_elements);
> +
>  			switch (le32_to_cpu(desc_table->raid_map_desc_type)) {
>  			case RAID_MAP_DESC_TYPE_DEVHDL_INFO:
> +				desc_elems =3D min_t(u32, desc_elems,
> +						   MAX_RAIDMAP_PHYSICAL_DEVICES_DYN);
>  				fw_map_dyn->dev_hndl_info =3D
>  				(struct MR_DEV_HANDLE_INFO *)(raid_map_data + le32_to_cpu(desc_table=
->raid_map_desc_offset));
>  				memcpy(pDrvRaidMap->devHndlInfo,
>  					fw_map_dyn->dev_hndl_info,
>  					sizeof(struct MR_DEV_HANDLE_INFO) *
> -					le32_to_cpu(desc_table->raid_map_desc_elements));
> +					desc_elems);
>  			break;
>  			case RAID_MAP_DESC_TYPE_TGTID_INFO:
> +				desc_elems =3D min_t(u32, desc_elems,
> +						   MAX_LOGICAL_DRIVES_DYN);
>  				fw_map_dyn->ld_tgt_id_to_ld =3D
>  					(u16 *)(raid_map_data +
>  					le32_to_cpu(desc_table->raid_map_desc_offset));
> -				for (j =3D 0; j < le32_to_cpu(desc_table->raid_map_desc_elements); j=
++) {
> +				for (j =3D 0; j < desc_elems; j++) {
>  					pDrvRaidMap->ldTgtIdToLd[j] =3D
>  						le16_to_cpu(fw_map_dyn->ld_tgt_id_to_ld[j]);
>  				}
>  			break;
>  			case RAID_MAP_DESC_TYPE_ARRAY_INFO:
> +				desc_elems =3D min_t(u32, desc_elems,
> +						   MAX_API_ARRAYS_DYN);
>  				fw_map_dyn->ar_map_info =3D
>  					(struct MR_ARRAY_INFO *)
>  					(raid_map_data + le32_to_cpu(desc_table->raid_map_desc_offset));
>  				memcpy(pDrvRaidMap->arMapInfo,
>  				       fw_map_dyn->ar_map_info,
>  				       sizeof(struct MR_ARRAY_INFO) *
> -				       le32_to_cpu(desc_table->raid_map_desc_elements));
> +				       desc_elems);
>  			break;
>  			case RAID_MAP_DESC_TYPE_SPAN_INFO:
> +				desc_elems =3D min_t(u32, desc_elems,
> +						   MAX_LOGICAL_DRIVES_DYN);
>  				fw_map_dyn->ld_span_map =3D
>  					(struct MR_LD_SPAN_MAP *)
>  					(raid_map_data +
> @@ -230,7 +240,7 @@ static int MR_PopulateDrvRaidMap(struct megasas_insta=
nce *instance, u64 map_id)
>  				memcpy(pDrvRaidMap->ldSpanMap,
>  				       fw_map_dyn->ld_span_map,
>  				       sizeof(struct MR_LD_SPAN_MAP) *
> -				       le32_to_cpu(desc_table->raid_map_desc_elements));
> +				       desc_elems);
>  			break;

[Severity: Medium]
Should MR_PopulateDrvRaidMap() reject an oversized desc_elems and return 1
instead of silently clamping it?

When desc_elems exceeds the destination array size, clamping still returns
0 and pDrvRaidMap->totalSize is unconditionally set to sizeof(struct
MR_DRV_RAID_MAP_ALL), so MR_ValidateMapInfo() succeeds and callers like
megasas_complete_cmd() enable fusion->fast_path_io on a truncated map.

Downstream Fast Path translation in MR_GetPhyParams() indexes
arMapInfo[arRef] and devHndlInfo[pd] without bounds checks, risking
out-of-bounds reads or I/O to zero-filled device handles instead of
falling back to firmware-managed LD I/O.  The supportmax256vd and legacy
branches in MR_PopulateDrvRaidMap() already return 1 on invalid counts so
MR_ValidateMapInfo() keeps Fast Path disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222013500.1464=
892-1-sweeti.vandure@broadcom.com?part=3D6
