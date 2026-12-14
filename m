Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241795;
	b=E7kInjrbmnqCVkNrkJlmhMPriaMBzd5q2mk7YJ1eM7DVZIQ1AsV7OWYWN3O+6TLPnkum
	 8uWPYo0RRDrs76SbsA6juFlkVvGhe7KKlDnGCo9A+ZkREEFcA4UsYfUZ5wuYgMg0lCAw+
	 yi8CJNLI4ALGBd+kmxyCPWhtOWJNjg4mCTDYtlrUsURF8w2IkY+4gJ5SUUnOcNivYcIgY
	 zifOi1d1DnIXWNHuTQ0uD/kSeU6nvPS3uKHi1fr3I/S7N81UL1aI4Jb7U6992D+5bHddg
	 ecnJY1VW6ahNT4rIoB+M1eqUB4IPUrFv/xp/h6ldYPTV83f0opR+KQ8fLlCHYukPqBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yqb4hImjrmJONTYx0Vtshf3SC4NQ8Ydj2IaLEYHB3WI=;
	b=f05ycmuN3v48Q/yJ/RiVlE30gpYuO+eimyWQkDQph+IwS5Ds5engHatWTGErf0CFWsyf
	 LsHaIThCvd+02oqD0SF8sq4jmocsicx9ZzYzBWF84KB+7AzJ6Dx+j/ok6GpkxZiBMr85H
	 ReegFGbtRkTRXnF88vDBTJx1SNCIOW+42yUhIaMpHvRs96B3k0AUYEzxZBfvlUM8UuTaC
	 8SN56Ebl8FlF1lxSWzx7x6CGfArxQoKwIbLEFbGi7B2aDvYphiMKxpUL2g4MU2/kPOoZd
	 Gg3wINlGGEO3GYlXk1N/U24Aa2n1WALKM2B8ih35jXmRGPfuArPWktse+Er0LQVSp/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F16/trdC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B94606A31D;
	Mon, 14 Dec 2026 09:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F16/trdC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA1FD1F00936;
	Mon, 14 Dec 2026 09:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241795;
	bh=yqb4hImjrmJONTYx0Vtshf3SC4NQ8Ydj2IaLEYHB3WI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F16/trdCcdlzAyT6sTT2/nSbNI38DCBdln4OsaOHFbj5flZRtxF63PERULW8KWUCK
	 YNThZhmdP5DIBA/SzgsxPFSbDsODPZORuDa9/SjKJSVMHCZKFJX9wxC+uGBo0ELP2v
	 xu48AJ8FYkSdHdxnGaJnugKrCz7q0shPyFR9BMoaMRY+9j7W2vvFcFxPoX+fddsJPr
	 qWP0XPfpOasWx16wSleEvfYhfQINZJABKYMZPsT3xv7JERj8h6XnSBb2ugS/6AewEQ
	 LKPYnPKFtnkeTmEepqDpDYcaVbTD61lc1URe1PZ0POGlOQ+lR0FMbFSPBjthB0Wvt9
	 CxBgcib5ivPWw==
Message-ID: <sashiko-outbox-268214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 1/2] zfcp: Replace sg-list with sg_table in
 zfcp_fsf_ct_els structure
Reply-To: sashiko-reviews@lists.linux.dev
To: "M Nikhil" <nikh1092@linux.ibm.com>, linux-s390@vger.kernel.org, linux-scsi@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214093648.144602-2-nikh1092@linux.ibm.com>
References: <20261214093648.144602-1-nikh1092@linux.ibm.com>
 <20261214093648.144602-2-nikh1092@linux.ibm.com>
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
Date: Mon, 14 Dec 2026 09:49:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] zfcp: broken kernel-doc cross-ref in zfcp_fsf.h and inaccurate
  commit message
--

commit fc758dff7e5d15c668b82b27403cc28979315ca7
Author: M Nikhil <nikh1092@linux.ibm.com>

zfcp: Replace sg-list with sg_table in zfcp_fsf_ct_els structure

This commit replaces the request and response scatterlist pointers in
struct zfcp_fsf_ct_els with struct sg_table members and updates callers
to initialize sgl and orig_nents.

> The zfcp_fsf_ct_els data structure is updated to replace the sg_req and
> sg_resp members, which are of type struct scatterlist, with request and
> response sg_table instances.
>
> These sg_table structure reference the corresponding scatterlists
> (sg_req and sg_resp) maintained in struct zfcp_fc_req.

[Severity: Low]
Is this description accurate?

struct zfcp_fsf_ct_els previously held struct scatterlist *req and
*resp pointers (not sg_req and sg_resp of type struct scatterlist), and
the response field in struct zfcp_fc_req is named sg_rsp.  In addition,
zfcp_fc_exec_bsg_job() points these sgl fields to BSG payloads.

[ ... ]

> diff --git a/drivers/s390/scsi/zfcp_fsf.h b/drivers/s390/scsi/zfcp_fsf.h
> index 4b92e85ec71d1..22e7fd933a78c 100644
> --- a/drivers/s390/scsi/zfcp_fsf.h
> +++ b/drivers/s390/scsi/zfcp_fsf.h
> @@ -487,8 +487,9 @@ struct zfcp_blk_drv_data {
> =20
>  /**
>   * struct zfcp_fsf_ct_els - zfcp data for ct or els request
> - * @req: scatter-gather list for request, points to &zfcp_fc_req.sg_req =
or BSG
> - * @resp: scatter-gather list for response, points to &zfcp_fc_req.sg_rs=
p or BSG
> + * @sgt_req: sg_table for request, its sgl points to &zfcp_fc_req.sg_req=
 or BSG
> + * @sgt_resp: sg_table for response, its sgl points to &zfcp_fc_req.sg_r=
esp
> + *            or BSG

[Severity: Low]
Should &zfcp_fc_req.sg_resp stay &zfcp_fc_req.sg_rsp?  The member in
struct zfcp_fc_req (drivers/s390/scsi/zfcp_fc.h) is named sg_rsp, so
changing it here breaks the kernel-doc cross-reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093648.1446=
02-1-nikh1092@linux.ibm.com?part=3D1
