Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881875;
	b=XOqLzNNmU4bVOBNlzCu4VvQfBJloMQDXHlj5p7a2jlX4xvPB99RuFm59YTZjz6+b2VMT
	 it/RGCLAF4YK5VRBX4o3Cj4qZIp05y7z3oOgKCU4HughzFOtffvRw+hYrjFtz0xYUkYBN
	 QI6t8hpxAGlea3ADLPFuq5zO++JJdyjB2eHsPMatCqgfUoAg4Epa835AS1jkp5hz2JHUv
	 9vAREVAdA6uxjdz4iE5/28b1PU1+QVPvjV7gynjmB6ugeNgCMtA3VT0TygCIZ5Qxj3jHQ
	 4DoN9/Jw9x8Gn1gX+mJ3rmpKKlEtKlwtXrcK/85gKrwm+md6cN4roQ/wpBhc18OsWfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yrOT2o9V16nw7MLpVLkoM3RbgP/y9dG0qpHv0hCuVfc=;
	b=S5sQMzF0cZxp1JeqR1vfTECgYACMnEAkYj4RL04tQ/0OJNjSdm0PNP8XGdegKkDPzICn
	 juatrBKeieX9EqQZhovmyRmbNKRPQQu71ynoTb4i3+TXab28G4yHNNR+qWkY3S2f89Mnz
	 /unvbHshZuCkxrb/+SOH8PQzKwbsKu3CNEvl67WXh42X8NdqONKbe/OvRQ01m5sYxOlqA
	 r0OFCcUjJgmMcoOpQA/OUNvQy7G37PVjvORselvkK2/36KSW181A6pSPxI3liPVcc/7rp
	 Dy0iGJr3SFyD4syPy6wObqQSCKQ6ZuoWRZhcc4I7JDEMIx2RKK3yzKkj9FI3vEo8kgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0TzhUUG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC46606A31A
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 19:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0TzhUUG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A1281F000D9;
	Mon, 21 Dec 2026 19:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881875;
	bh=yrOT2o9V16nw7MLpVLkoM3RbgP/y9dG0qpHv0hCuVfc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=I0TzhUUGqjHNxgdQCMc55ltumq4KHl0fPPesx68GEiHjzgIDW6cV3wULhhhBRwPwn
	 NJH4CqAh6vBiHtDCCKt8cFspeiRMzG7ARfgPqIYukModRSsmEgf+XBlV0sOea7LJ3a
	 FJ6buDNetbMyWBKVpMDZ6jrk8OJnKViaGq3Anv5tUxIiliOicBaEs+xjlRDEr+bJCz
	 /We+nj563bSE8oHZYBPNgvMMGvqPL2yRxfkmGTQuazmeh/SkwTq0U0Ipr9kqEx8G1H
	 BJiDfqjbYje1Dij6r9KLJ6Zoguj4Pg43lz5nSSM7HpLKE0u4bnevHGLNM39HPVIc4k
	 wc+q2l1DUsitA==
Message-ID: <sashiko-outbox-282946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/12] scsi: megaraid_sas: avoid can_queue underflow
 when firmware reports zero commands
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222013500.1464892-10-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
 <20261222013500.1464892-10-sweeti.vandure@broadcom.com>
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
Date: Mon, 21 Dec 2026 19:37:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: megaraid_sas: zero fallback breaks OCR queue depth and
  probe init
--

commit 2b445b9e85325146767d89b6941d2074b2383fa9
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: avoid can_queue underflow when firmware reports zero co=
mmands

This commit falls back to MEGASAS_KDUMP_QUEUE_DEPTH in
megasas_fusion_update_can_queue() when firmware reports zero commands,
preventing cur_max_fw_cmds from underflowing when decremented.

> diff --git a/drivers/scsi/megaraid/megaraid_sas_fusion.c b/drivers/scsi/m=
egaraid/megaraid_sas_fusion.c
> index 056cbe50e19ed..d22ee2efb2931 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_fusion.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_fusion.c
> @@ -356,6 +356,22 @@ megasas_fusion_update_can_queue(struct megasas_insta=
nce *instance, int fw_boot_c
>  		ldio_threshold =3D
>  			(instance->instancet->read_fw_status_reg(instance) & 0x00FFFF) - MEGA=
SAS_FUSION_IOCTL_CMDS;
> =20
> +	/*
> +	 * cur_max_fw_cmds is derived from firmware-writable MMIO registers
> +	 * (outbound_scratch_pad_2 / the FW status register). If firmware
> +	 * reports 0 in both, the unguarded "cur_max_fw_cmds - 1" below
> +	 * underflows this u16 to 0xFFFF, which then sizes cmd_list and
> +	 * host->can_queue. Fall back to the same conservative depth already
> +	 * used for kdump kernels rather than propagating an underflowed
> +	 * value.
> +	 */
> +	if (!cur_max_fw_cmds) {
> +		dev_err(&instance->pdev->dev,
> +			"Firmware reports zero max commands; falling back to %u\n",
> +			MEGASAS_KDUMP_QUEUE_DEPTH);
> +		cur_max_fw_cmds =3D MEGASAS_KDUMP_QUEUE_DEPTH;
> +	}

[Severity: Medium]
Can substituting MEGASAS_KDUMP_QUEUE_DEPTH permanently clamp
instance->host->can_queue and zero instance->ldio_threshold during OCR?

In the OCR_CONTEXT branch, cur_max_fw_cmds becomes 99, which is less than
instance->max_fw_cmds on normal controllers and overwrites cur_can_queue
and host->can_queue to 88 and ldio_threshold to 0.  Previously, a zero
read wrapped to 0xFFFF and left those fields untouched.

Because megasas_reset_fusion() calls megasas_fusion_update_can_queue()
inside its retry loop before megasas_ioc_init_fusion(), a transient zero
read on a failed attempt leaves the controller throttled to 88 commands
on later retries, driving SCSI_MLQUEUE_HOST_BUSY requeues.

In PROBE_CONTEXT, substituting 100 also fabricates a queue depth and
programs ReplyDescriptorPostQueueDepth in megasas_ioc_init_fusion()
instead of failing probe when firmware reports zero commands.

Would returning an error from megasas_fusion_update_can_queue() on a zero
count be safer so probe fails cleanly and OCR retries without mutating
queue depth?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222013500.1464=
892-1-sweeti.vandure@broadcom.com?part=3D9
