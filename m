Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879490;
	b=m0bjqwiMA8i91DsG5KTHPRf5BlotnRW1fXXudyOYD2wlhsKMji0jD2bFa7wpXqzpsmyA
	 05GqYaqyllmHvOVuFqPWsKJigL+f1sfZZSDC0i2kXWWt8NRPscVJXbrWcqxL0e3ZF1ZrJ
	 curX9e0WpJ8CL9/OsPxF8lP2l3D454+lrusgmSQkKEU0TbXcDerO+wWPbx2XSsol3dfh4
	 ubrWZJ7F3JCWaBmXzP9eIcLIafFLmGkzyvLs6GUgmzeKXsmC6LeNrAvOY41c8KFFetaau
	 lsBIH64yFiEa43kVLyG5YD9Bxtkw4Pcd5GTfAJ97wprtdGdkSKMD7L3KX1bXFMTeT3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N/JeSiyAbv2D80uSJ4/xi9LsVXbR4+Sm48FbTfFRCwg=;
	b=kyDbuZK7HypoaDRuf1vKM0sTxOt++kJz93s111FX+yBPxkentlsjl+bOYDRSosQl/XmU
	 DCOvVzdRPkHTCHlV8ZbY211wVWS+iN8VPoWxnhIh81el/q3tpQxNgsZxgLcjoBhAVApUD
	 /Lv4NWkp+41MrobBTNg1DRZnFR02iAnnQTBXFOtqfWsa6BAtFH//SabwTpjhpt6z0S40g
	 6OwmaWBGUoZaZsJRlc9UnyX+S655Z9/EkZWOd6dvwyXx6d3pPEBQAeVpBbgdFIiOcAqrq
	 3PLEEa5D2T3leiWmiI6dFEiduQAeEbrfWm1+NcALZLM9JkC5HniyGaiLaPOPwDYv81Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R9enOAM/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC23606AF0B
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 18:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9enOAM/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78E511F000D9;
	Mon, 21 Dec 2026 18:58:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879489;
	bh=N/JeSiyAbv2D80uSJ4/xi9LsVXbR4+Sm48FbTfFRCwg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=R9enOAM/EGzLK/qKevyKXhoPHkdwlOfQSZt3llCZu1saRD60bLDv1HvxPFsdsq5j8
	 0L6cBiXI7tH01jC6eQkgjdL4xoB0P9eTZLxzaUPRb+aHPKO/3tS0duTVDpAlIjiPdJ
	 XtwgioYremLN4uL2RLr1z0qM7l456kI5E6d1ncROSM9Rm48u/6QHGDPWXxWcVoGh5g
	 /JxHTqsT3JRXBJYwkqBaOOG1mYufB6mLs+uTWN+qfVe6vQFFiWToCDDHOWnDpReIY7
	 D4SsQORVaDWkhu1l5HlQEdFrW0k7EIq5exlNSawTJRwJp0TYiifti0AX7pGqvZo4y3
	 M6cdIup7kEMaw==
Message-ID: <sashiko-outbox-282633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/12] scsi: megaraid_sas: clamp SR-IOV VF affiliation
 memcpy to buffer size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222013500.1464892-5-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
 <20261222013500.1464892-5-sweeti.vandure@broadcom.com>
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
Date: Mon, 21 Dec 2026 18:58:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: megaraid_sas: clamped memcpy persists truncated VF
  affiliation
--

commit a77b38adb68a8efca77fb6a3f5fd79f488252b5d
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: clamp SR-IOV VF affiliation memcpy to buffer size

This commit clamps the memcpy() length in megasas_get_ld_vf_affiliation_12()
to the allocated size of instance->vf_affiliation.

> diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/meg=
araid/megaraid_sas_base.c
> index 9f5ec9bf08a2a..f69cd3da84382 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_base.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_base.c
> @@ -2627,10 +2627,13 @@ static int megasas_get_ld_vf_affiliation_12(struc=
t megasas_instance *instance,
>  	}
>  out:
>  	if (doscan) {
> +		u32 copy_sz =3D min_t(u32, new_affiliation->size,
> +				(MAX_LOGICAL_DRIVES + 1) *
> +				sizeof(struct MR_LD_VF_AFFILIATION));
> +
>  		dev_warn(&instance->pdev->dev, "SR-IOV: Got new LD/VF "
>  		       "affiliation for scsi%d\n", instance->host->host_no);
> -		memcpy(instance->vf_affiliation, new_affiliation,
> -		       new_affiliation->size);
> +		memcpy(instance->vf_affiliation, new_affiliation, copy_sz);
>  		retval =3D 1;
>  	}

[Severity: Medium]
Can clamping copy_sz persist a truncated MR_LD_VF_AFFILIATION in
instance->vf_affiliation?

When new_affiliation->size exceeds the buffer, memcpy() preserves the
unclamped size and ldCount fields while dropping trailing map entries.
The next megasas_get_ld_vf_affiliation_12() call walks savedmap for
ldCount entries without bounds checks, reading past the buffer.

If new_affiliation->size is smaller than the prior affiliation, memcpy()
also leaves stale trailing bytes behind.  Validating new_affiliation->size
before parsing, rejecting oversized or malformed responses, and zeroing
trailing bytes on update would avoid corrupting instance->vf_affiliation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222013500.1464=
892-1-sweeti.vandure@broadcom.com?part=3D4
