Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203651;
	b=DW/CiRDIVfWZrTTFTNWbMktuTnrk+M3QuqcBXwKwVp/gyYgVSsGrQK1RifTxltSxOxve
	 Eq8KAej4d22ilYTH23cqBYY4VZKm1DzeCzHByCKI8wxun4gpAAFGGUpkrlJ0NilE5g8zy
	 ItlSk5ivQllBhXln20htjryxRIXk8tTtnLbRRYH/aJWQ/vvohOQaMgUJPyr2fCC783Yti
	 IwYMO4It7HJAE1ANrbLwXR/jfOb/FG1+jX64Xm9/3BpHRq0/K/0rkfNiVjesaxYm4U6do
	 k8S9AR2KGMPCo/yFV/E2uIF+QhXBLWhywx3RSBVDyRL4tndELkkEBgSYNhsIaO0cePw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203651;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wKsNsnoWuwxhBC79mYl29jclHbfEgPXNUK8cJ504fTI=;
	b=XWSXLyZYD1b08eDmt0gDTA/i5Q8yhDw7S8ost0q68zo3nzmQjfp60d24h5rkFsXYL/9a
	 5twJAT1FwLNu6cJO4RZ1jK4GQ4xC0sgsK6M6CC/axZ/o6Ki80NwoTMgFL+3EclquCabVF
	 RWLeQHLJMa7jBSw9+7zP200PSouDFRqXhy5Fh7VmlVk4XbjcpdGqfwdz3OjkIwhs8emom
	 mUryaq/8k0c321UDrWgBJaJfv4ZbZFKdjFPL9adgipb9NWBag6reaRwe2BYSjb6Lqffya
	 p9lRpwKIFGRornRIWJY/N9JznUqLkhKYGfrND4+v5qSQl6NqWART/nQdk11dghqxyTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxtty1+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1211D606A327
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxtty1+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F2A71F01562;
	Sun, 13 Dec 2026 23:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203650;
	bh=wKsNsnoWuwxhBC79mYl29jclHbfEgPXNUK8cJ504fTI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Pxtty1+j4RiuzhRipO6xCABRFWL0KE+kGJcmPibS03GQ3/H1j50MDDMfsMXOCskUD
	 XyYxazyQ+EeGR0MhKtkGCeNqBi4s3yetWKaFBchQVKzhLiMictMxCn5ycdb0eKEn7M
	 TOK+VM00haD1Z5suH5PNRoUZE7na9oTiW5MYgFaVCeu9UbC/y/WeqcdGV1OKs6IycS
	 /WmtUN4Dh+9T9ox8USmV2HnqgI2o4hsKQ9ftWwTVhLDaa20z4Ap9+BYGforMKpCkU1
	 8S1cvC2IerrjICruXj4v+ypB2OCJR0bbIE+e1/aSg4VF4HsDuIZc3qu3a2qc7HE1IJ
	 RYtArP/7sKXWA==
Message-ID: <sashiko-outbox-267418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/16] lpfc: Fix potential stack overflow in
 lpfc_decode_firmware_rev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-4-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-4-nkirkland2304@gmail.com>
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
Date: Sun, 13 Dec 2026 23:14:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] lpfc: stack over-read of unterminated str[4] in
  lpfc_decode_firmware_rev()
- [Low] lpfc: missing Fixes trailer for lpfc_decode_firmware_rev() bug
  fix
--

commit becc47e34b7fe8b1b71ad9e031f00043224ba627
Author: Nigel Kirkland <nkirkland2304@gmail.com>

> lpfc: Fix potential stack overflow in lpfc_decode_firmware_rev
>
>         lpfc_decode_firmware_rev() can cause a stack buffer overflow when
>         called from other paths with flag =3D 1.
>
>         Change the copy loop bound from "i < 3" to "i < 4" so all 4 words
>         (16 bytes) of the firmware name are copied. Additionally,
>         zero-initialize str so a missing terminator in the source data
>         cannot cause an over-read regardless of the loop bound.
>
>         Replace two sprintf() calls with
>         snprintf(fwrevision, FW_REV_STR_SIZE, ...) so a runaway/untermina=
ted
>         source string cannot overflow the destination buffer.
>
>         Update SLI4 path to ensure a correctly terminated string.
>
> Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>

[Severity: Low]
This is a bug fix for lpfc_decode_firmware_rev().  Should it include:

  Fixes: dea3101e0a5c ("lpfc: add Emulex FC driver version 8.0.28")
  Fixes: f1126688805d ("[SCSI] lpfc 8.3.3 : Fix various SLI-3 vs SLI-4 diff=
erences")

> diff --git a/drivers/scsi/lpfc/lpfc_ct.c b/drivers/scsi/lpfc/lpfc_ct.c
> index f709e50875770..e08645eba157f 100644
> --- a/drivers/scsi/lpfc/lpfc_ct.c
> +++ b/drivers/scsi/lpfc/lpfc_ct.c
> @@ -3479,12 +3479,15 @@ lpfc_decode_firmware_rev(struct lpfc_hba *phba, c=
har *fwrevision, int flag)
>  	lpfc_vpd_t *vp =3D &phba->vpd;
>  	uint32_t b1, b2, b3, b4, i, rev;
>  	char c;
> -	uint32_t *ptr, str[4];
> +	uint32_t *ptr, str[4] =3D {0};
>  	uint8_t *fwname;

[ ... ]

> @@ -3525,21 +3528,22 @@ lpfc_decode_firmware_rev(struct lpfc_hba *phba, c=
har *fwrevision, int flag)
> =20
>  		ptr =3D (uint32_t*)fwname;
> =20
> -		for (i =3D 0; i < 3; i++)
> +		for (i =3D 0; i < 4; i++)
>  			str[i] =3D be32_to_cpu(*ptr++);
> =20
>  		if (c =3D=3D 0) {
>  			if (flag)
> -				sprintf(fwrevision, "%d.%d%d (%s)",
> -					b1, b2, b3, (char *)str);
> +				snprintf(fwrevision, FW_REV_STR_SIZE,
> +					 "%d.%d%d (%s)",
> +					 b1, b2, b3, (char *)str);
>  			else
>  				sprintf(fwrevision, "%d.%d%d", b1,
>  					b2, b3);
>  		} else {
>  			if (flag)
> -				sprintf(fwrevision, "%d.%d%d%c%d (%s)",
> -					b1, b2, b3, c,
> -					b4, (char *)str);
> +				snprintf(fwrevision, FW_REV_STR_SIZE,
> +					 "%d.%d%d%c%d (%s)",
> +					 b1, b2, b3, c, b4, (char *)str);

[Severity: High]
Can snprintf() still read past the end of str[] on the stack?

str is 16 bytes (four uint32_t elements), so copying four words with i < 4
overwrites all 16 bytes and defeats the zero-initialization whenever
sli1FwName or sli2FwName has 16 non-zero, non-space bytes.

Because %s has no precision limit, snprintf() scans past str[] until it
hits a null byte, causing a stack out-of-bounds read and copying adjacent
kernel stack bytes into fwrevision, which is exposed to unprivileged users
via the fwrev sysfs attribute.

Enlarging str to uint32_t str[5] =3D {0} or using %.16s would bound the
read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D3
