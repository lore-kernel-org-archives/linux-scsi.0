Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878327;
	b=aRJtgFgBvtdJU+OioDQvlQZoXniU5KM/wrUPKlwnrjfynwmMJa4psJTXai3+Ahil1cNt
	 dYYyUyNciDzzZtzALyMoubmCBSTXec5NgOzM361TRgRk7Oa8C7HQrUgc1Zy20UnVe2jIH
	 ShIgIqUnkNZCYBgl6GYpBW2QvwmjFrOkkmE66fPVus4gNOl+vrATFhJ99adR1rZ/sVk/3
	 3KBTrGpvY6NHFaNjuKLh4SjYhbFMPIn4u3kJNDhELjR4PtyOOkOO+KUWE6BS5nvDdckZS
	 wpc5N7lpMw9jGSMzFQpHt5IBgHolgTIiMbRznTAxWGt8AJdaBvRQ0Prh5h0WKICXlDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pu0bi3IFet48GIZG/pDLUUcakjiwSwZbC3WIGIsgYYI=;
	b=Twi2Dn/4Q095FQ5YS9FvRfKuZEK5uXBwtmOJLnEs3njtCUsHyKD9ct1Aigx3jFwOBv0T
	 Eu+J0AA5i3iOMgczhEp+nHqmREdflVndOBOFsG9S6e4uXUr+j/WglFqOZqvd6JHA/no5p
	 ZIGYukKswpcL7oGek+k6P6krxFV2lAG9yYtSOaTSIOHiOLZjAT32r8g0ev4H2tR87HApr
	 s/ZMF8f6K0mzWDLZVU4HU9gUaDWiZKFWAuaFEjN5UnoS41E/fyQdCDQnMky2wpZmnaGyo
	 mfAodyU5pEXiD1o62ksdLNBRRZx+Xsga5cYrVzJvb2YrA8pq1RLIUDrfaOdfIruDMZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKV7lJLx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3A260726D8
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 18:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKV7lJLx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A19451F000DB;
	Mon, 21 Dec 2026 18:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878326;
	bh=pu0bi3IFet48GIZG/pDLUUcakjiwSwZbC3WIGIsgYYI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QKV7lJLxkiKWOm72DDeENJUJmcWSnDX5TYmipQi0vsxuV1fNKpP2G0koF1qAShCWe
	 PmWzrRM031Q0YVRasCuRjYvURY076KGlSDnz+/ZQ0O1+3y0it4qacSMq4d968MxNsq
	 6BJbn7XlpOf07rLg9HQ9YJtq3sGuPmigVjf7awJZUritPLWSYhzu4RYjoDIkTOJYac
	 EVH9SmZ1DMolfMirVq+Q+mNtE5Bjj/nGPv9VTdEuGDTLJc8GYidOwlxJXNvrZF+aTR
	 tkwqQVRJuO//cfSbHQPTxr1h9+wsSHuCfW3Zr6ysGX6Fkv3kZEHki3cr9T+vQbvCi9
	 xayK/E5MhgcIQ==
Message-ID: <sashiko-outbox-282499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/12] scsi: megaraid_sas: validate sgl_off against
 frame size in megasas_mgmt_fw_ioctl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222013500.1464892-3-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
 <20261222013500.1464892-3-sweeti.vandure@broadcom.com>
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
Date: Mon, 21 Dec 2026 18:38:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: megaraid_sas: unconditional sgl_off check breaks
  zero-SGE ioctls
--

commit 63ec974d0fca90ef4989868cf9f30777a7af83f4
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: validate sgl_off against frame size in megasas_mgmt_fw_=
ioctl

This commit validates ioc->sgl_off and the total SGE byte length against
instance->mfi_frame_size in megasas_mgmt_fw_ioctl() before populating
SGEs in cmd->frame.

> diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/meg=
araid/megaraid_sas_base.c
> index 4d3960a318387..ab66b27d53e35 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_base.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_base.c

[ ... ]

> @@ -8301,6 +8302,26 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *ins=
tance,
>  		return -ENOTSUPP;
>  	}
> =20
> +	/*
> +	 * ioc->sgl_off is user controlled and is added to cmd->frame (a
> +	 * fixed instance->mfi_frame_size byte DMA pool object) to compute
> +	 * kern_sge{32,64}[]. Without validating it against the frame size
> +	 * and the number of SGEs that will be written, a malicious offset
> +	 * lets the SGE population loop below write past cmd->frame into
> +	 * an adjacent DMA pool allocation.
> +	 */
> +	sge_sz =3D instance->consistent_mask_64bit ?
> +		 sizeof(struct megasas_sge64) : sizeof(struct megasas_sge32);
> +	sge_bytes =3D ioc->sge_count * sge_sz;
> +	if (ioc->sgl_off > instance->mfi_frame_size ||
> +	    sge_bytes > instance->mfi_frame_size - ioc->sgl_off) {
> +		dev_err(&instance->pdev->dev,
> +			"Invalid sgl_off %u (sge_count %u, sge_sz %u) for frame size %u\n",
> +			ioc->sgl_off, ioc->sge_count, sge_sz,
> +			instance->mfi_frame_size);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Can this unconditional check regress callers that issue zero-SGE ioctls?

When ioc->sge_count is 0, the SGE loops never run, and driver-handled
commands like MR_DRIVER_SET_APP_CRASHDUMP_MODE return before SGEs are
computed.  Callers that leave the unused ioc->sgl_off uninitialized or
above instance->mfi_frame_size will now fail with -EINVAL.

The existing ioc->sense_off check later in megasas_mgmt_fw_ioctl() is
gated on if (ioc->sense_len).  Gating this check on if (ioc->sge_count)
after the early-return driver opcodes would preserve compatibility for
those callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222013500.1464=
892-1-sweeti.vandure@broadcom.com?part=3D2
