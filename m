Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021354;
	b=sxArZJf+vS1YuzFbQpEAEEE1ht7OREQz3DzUUNygKgS0O+XsHqMQkU7UffuR/eiRSEWQ
	 XoazebUA5DVodbTs80QzyWrAeNgC0daAnri36t/A++brzWO7s0N3Dy2AhGq0AvcqiwMqT
	 rqEh87VOrzW9+/Z4TSdXZYLeYfpu9qFyklUArNECu6EJygucy4++U6CKF826sciSSRva8
	 uhGBORdsxvndnQ/e0NwO6p5j7I54zxNxkV/ahSvf08kmxtpXTEsjnTsfWQ1Mg4I7FZou2
	 XvoE32kgUpiBXeQnb9vXzKA8S5l6NaZsLqf/C1gYEJAQabp3fk7XCAS9p+qA/nnluDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gvOcLqvvcxctQHQzS+KXGywoa9r1j7p1IN32joFXzO4=;
	b=o4Bye7BjAm1DMFkuc4pSmvENUJxv/S96CjSC4yLgFV2gZq2aKdcMd1LMhV/Wl5MZi/EP
	 rWK9j0tuWblscDL3ASlOHOcY8fw9jWpZr1cPwkkdlswhZK7KIxWyW1CQIl9DH/GpiuVXR
	 pQRP1aQCkl5LhxF6j/VwklFhcmLsXGjhEgRNH21NUYBbHGxSxHUAZYWASXnMU7lJYANez
	 bmYZbr9ABz9LOvc/ydA4r9XYINybxRBBd+t+qJxrp2xfS0Hr9InNdXxuQq/Ssx7DmPzlJ
	 jW3N6ToDxQotiCqCLvDR0+XqxgiVe3oxWRHFlkqfNMRmYSn34yZbFbxxWM9vKn9SBsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P40sse+5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FBE606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P40sse+5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6E141F000D9;
	Wed, 23 Dec 2026 10:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021353;
	bh=gvOcLqvvcxctQHQzS+KXGywoa9r1j7p1IN32joFXzO4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=P40sse+5mlDcj3vHl3zw7adv5LZRTqXKNo8LsVuf/MTorFSgW+jlDGknQrxTTpTFp
	 ySr46s2+ZEpHvTsrW8VsKjwaYW20Yzf95F+Qz5G+Lq3ZcRBgHuJ8FH/dM6/dmOQPZ6
	 VRVIyPX2p91VBh61PuJluRcAxXTO4IjWsSr0d0hAuNo27wa+4JOAJ40x5pqFf5x6nG
	 AjtvKlNIfmJF1wlaFvO1fooSeKNn+55YLnGrXvmvzjga1imlZorJuW0jO2Fg2pwjhJ
	 lVN5d4GEJKQovGd+P2iKNKD5OiqPQbq+I+93imt/ajXS5luQeCmewaOyoGrX3irjBG
	 +/FxjF1iQowtw==
Message-ID: <sashiko-outbox-285911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/12] scsi: megaraid_sas: validate SR-IOV VF
 affiliation size before copying
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261223182216.16251-5-sweeti.vandure@broadcom.com>
References: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
 <20261223182216.16251-5-sweeti.vandure@broadcom.com>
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
Date: Wed, 23 Dec 2026 10:22:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: megaraid_sas: DMA double-fetch underflow in VF
  affiliation copy
--

commit f8336b4b04aad3fbc61708cb55517407c7a40920
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: validate SR-IOV VF affiliation size before copying

This commit validates the firmware-supplied size and LD count of the
SR-IOV VF affiliation response against the buffer capacity in
megasas_get_ld_vf_affiliation_12(), rejects oversized responses, and
zeros the unused tail of instance->vf_affiliation after copying.

> diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/meg=
araid/megaraid_sas_base.c
> index ef16d4300b67e..c073023720343 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_base.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_base.c
> @@ -2560,6 +2560,17 @@ static int megasas_get_ld_vf_affiliation_12(struct=
 megasas_instance *instance,
>  	}
> =20
>  	if (!initial) {
> +		if (new_affiliation->size > (MAX_LOGICAL_DRIVES + 1) *
> +					    sizeof(struct MR_LD_VF_AFFILIATION) ||
> +		    new_affiliation->ldCount > MAX_LOGICAL_DRIVES) {
> +			dev_warn_ratelimited(&instance->pdev->dev,
> +					     "SR-IOV: Invalid LD/VF affiliation (size %u, ldCount %u) for s=
csi%d\n",
> +					     new_affiliation->size,
> +					     new_affiliation->ldCount,
> +					     instance->host->host_no);
> +			retval =3D 1;
> +			goto out;
> +		}
>  		if (!new_affiliation->ldCount) {
>  			dev_warn(&instance->pdev->dev, "SR-IOV: Got new LD/VF "
>  			       "affiliation for passive path for scsi%d\n",
> @@ -2627,10 +2638,16 @@ static int megasas_get_ld_vf_affiliation_12(struc=
t megasas_instance *instance,
>  	}
>  out:
>  	if (doscan) {
> +		u32 buf_sz =3D (MAX_LOGICAL_DRIVES + 1) *
> +			     sizeof(struct MR_LD_VF_AFFILIATION);
> +
>  		dev_warn(&instance->pdev->dev, "SR-IOV: Got new LD/VF "
>  		       "affiliation for scsi%d\n", instance->host->host_no);
> +		/* new_affiliation->size was validated against buf_sz above */
>  		memcpy(instance->vf_affiliation, new_affiliation,
>  		       new_affiliation->size);
> +		memset((u8 *)instance->vf_affiliation + new_affiliation->size,
> +		       0, buf_sz - new_affiliation->size);
>  		retval =3D 1;
>  	}

[Severity: Medium]
Can a concurrent DMA write to new_affiliation->size still overflow
instance->vf_affiliation and underflow the memset() length?

new_affiliation is allocated with dma_alloc_coherent() and remains mapped
to the device until dma_free_coherent() at the end of
megasas_get_ld_vf_affiliation_12().

If the device or hypervisor raises new_affiliation->size above buf_sz
after validation, the re-reads in memcpy() and memset() overflow
instance->vf_affiliation and cause the u32 subtraction
buf_sz - new_affiliation->size to underflow.

new_affiliation->ldCount is also re-read directly from DMA memory in the
affiliation comparison loops after validation.  Reading size and ldCount
once with READ_ONCE() into local variables and using those locals for
validation, loops, memcpy(), and memset() would avoid the double fetch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223182216.1625=
1-1-sweeti.vandure@broadcom.com?part=3D4
