Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197362;
	b=0azcsDRy7OK66a/pHdyv5vyOvo6M6QkHR78m3bxCqtncXGvnMUMNyOhro+oAPVRpsaHz
	 +NKe3G3vG+oUETW6FuUb7Y/6C8PZm2K85w4yOC1NHS5mQUjoDDH9RuFM58z78TyfiTpnP
	 17xNcVmnWhPFPtKfKsp5MOdZB8JQri1dIxDor3u8LS4NPBPoLSHntZz2XaxFJnLEJaM4T
	 3u+kF22RjlHH8gJmpyPlorzYeWDOsvHlDpm6yeV1H2duh9mLRMws8jBiQsajCPQ0q+SZV
	 IVyFSYQ5vTbPguOGmPNHTiaL58hFY8Kt1sxpb5tf4MiJsFD26DwwhoVHDA1+tHz7YBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197362;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3yFSiTj3IY7rYAVe4kcVZW4GbvNvlsbMUxAdj5+rQkU=;
	b=3LlAgqX+DrobWeS4VzQbqTZ1YUDY+Rn5XECjkAhjLQvO/hoKbGKsc+A5MLeO/IXvaztD
	 U4Q+n5ujhZRVCzWqe3Ee+yAB8P+nC4cmTuIPr3wVKfh9jdnyHm7tf0sHjnGvtP9nWLg0P
	 9p5T23ESyMjdogzFDpzs0ZYFnKdIDZyyXwowXXFCGWo+xwSmv4it/3FgIM4kkYe8AM/9k
	 gkZjfME0LEVNCXsOgLTHFCIi61GXnvAKOdq7E5kyOiVLUAXcM9jQo7ciSDPGbbEVtgeya
	 wMyMV9S9OeMq0NVO3FIxp+jMu0hVpoKl+AUPZPDe2tu9m+wYULp9OV1zfJIAJfdCOmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DgWFD/Qb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B1B606A31F
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 11:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgWFD/Qb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04AFC1F000D9;
	Fri, 25 Dec 2026 11:16:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798197362;
	bh=3yFSiTj3IY7rYAVe4kcVZW4GbvNvlsbMUxAdj5+rQkU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DgWFD/QbHnHRFfhGhR4vC6VGe47zf0d+YcSgzRStcdvLJngllnPuLX37r79O1BRov
	 V8sPELX0Zku//fcjeJoN2yueKoA3fdPkUoCzSgCt/uOIccgOFnHNrZZqzi1UZzr3i0
	 jo2MwqA5MM9R5W5YvhK6eHCCOvjfEQb4+puELu+2aNf9jkTFe3zSvGtkWBgTeq9hv4
	 ufDge5boEv2W3jqrrIl5bvAlzQtEB31sRMx07lJ+UjM/m62YVYurBhAsfCrT9ViBMy
	 X4pXsYkWFmE5OKfniaYimMX1+99MFFfNOhHCJouFbbMq1BpesJAwFsWtIH9ykdT30N
	 5uNkYz7edxLLQ==
Message-ID: <sashiko-outbox-288181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: csiostor: validate VPD keyword lengths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261225110627.158369-1-shawnq1@163.com>
References: <20261225110627.158369-1-shawnq1@163.com>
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
Date: Fri, 25 Dec 2026 11:16:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] scsi: csiostor: missing mandatory Signed-off-by trailer
- [Medium] scsi: csiostor: csio_hw_get_vpd_params() rejects valid EC <
  16 bytes
- [Low] scsi: csiostor: custom VPD parser duplicates PCI core VPD
  helpers
--

commit 9e26d32613236ad2849269695819fa18fee63e8f
Author: Shawn Shao <shawnq1@163.com>

> scsi: csiostor: validate VPD keyword lengths
>
> The csiostor VPD-R parser trusts keyword lengths while walking a fixed
> 1024-byte EEPROM buffer. A zero-length RV keyword at the end of the buffer
> returns a value offset equal to VPD_LEN, and the checksum loop reads one =
byte
> past the allocation before rejecting the data.
>
> Check each keyword payload against the declared VPD-R end. Require RV to
> contain its checksum byte and EC to contain the bytes copied by the drive=
r,
> so malformed EEPROM contents are rejected before checksum and copy access.
>
> Fixes: a3667aaed569 ("[SCSI] csiostor: Chelsio FCoE offload driver")

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for
all kernel patches under Documentation/process/submitting-patches.rst.

> diff --git a/drivers/scsi/csiostor/csio_hw.c b/drivers/scsi/csiostor/csio=
_hw.c
> index b5a36615a22b5..949ac73d8a186 100644
> --- a/drivers/scsi/csiostor/csio_hw.c
> +++ b/drivers/scsi/csiostor/csio_hw.c
> @@ -261,23 +261,28 @@ struct t4_vpd_hdr {
>  static int
>  csio_hw_get_vpd_keyword_val(const struct t4_vpd_hdr *v, const char *kw)
>  {
> -	int32_t i;
> -	int32_t offset , len;
> +	s32 i;
> +	s32 offset, len, end;
>  	const uint8_t *buf =3D &v->id_tag;
>  	const uint8_t *vpdr_len =3D &v->vpdr_tag;
> +
>  	offset =3D sizeof(struct t4_vpd_hdr);
> -	len =3D  (uint16_t)vpdr_len[1] + ((uint16_t)vpdr_len[2] << 8);
> +	len =3D (uint16_t)vpdr_len[1] + ((uint16_t)vpdr_len[2] << 8);
> =20
>  	if (len + sizeof(struct t4_vpd_hdr) > VPD_LEN)
>  		return -EINVAL;
> +	end =3D offset + len;
> +
> +	for (i =3D offset; i + VPD_INFO_FLD_HDR_SIZE <=3D end;) {
> +		if (buf[i + 2] > end - i - VPD_INFO_FLD_HDR_SIZE)
> +			return -EINVAL;
> =20
> -	for (i =3D offset; (i + VPD_INFO_FLD_HDR_SIZE) <=3D (offset + len);) {
> -		if (memcmp(buf + i , kw, 2) =3D=3D 0) {
> +		if (memcmp(buf + i, kw, 2) =3D=3D 0) {
>  			i +=3D VPD_INFO_FLD_HDR_SIZE;
>  			return i;
>  		}
> =20
> -		i +=3D VPD_INFO_FLD_HDR_SIZE + buf[i+2];
> +		i +=3D VPD_INFO_FLD_HDR_SIZE + buf[i + 2];
>  	}
> =20
>  	return -EINVAL;

[Severity: Low]
Could this reuse the PCI core VPD helpers in drivers/pci/vpd.c instead
of expanding the custom parser here?

pci_vpd_find_ro_info_keyword(), pci_vpd_check_csum(), and
pci_vpd_find_id_string() run in memory without sleeping and already
validate keyword bounds and non-zero RV length, as cxgb4 does in
t4_get_raw_vpd_params().

[ ... ]

> @@ -360,6 +371,11 @@ csio_hw_get_vpd_params(struct csio_hw *hw, struct cs=
io_vpd *p)
>  		return -EINVAL;
>  	}
>  	FIND_VPD_KW(ec, "EC");
> +	if (vpd[ec - 1] < EC_LEN) {
> +		csio_err(hw, "invalid VPD EC keyword length\n");
> +		kfree(vpd);
> +		return -EINVAL;
> +	}
>  	FIND_VPD_KW(sn, "SN");
>  #undef FIND_VPD_KW

[Severity: Medium]
Can this reject valid adapters whose PCI VPD EC keyword is shorter than
EC_LEN (16 bytes)?

The PCI VPD-R EC keyword is variable length, and returning -EINVAL here
aborts csio_hw_configure() so csio_hw_start() fails probe with -ENODEV.

Clamping the copy to min_t(unsigned int, vpd[ec - 1], EC_LEN), like the
SN copy just below, avoids over-reading without breaking valid adapters
carrying shorter EC strings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225110627.1583=
69-1-shawnq1@163.com?part=3D1
