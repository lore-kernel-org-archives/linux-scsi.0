Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373984;
	b=tTNyuEUaFxwWBaVd/WGlgaxGGk1gbXd2o6aAK/v9Pscm7+tZXPPiqV7IwSWNQcSbdyVo
	 FETfskKdNsdVrYUVkAbK5R+4jnsDmpPxM80Fdyl+zGmXbDM7O5mz8Zg+3wqWPj8Z7YxmB
	 RLhki1dhjZm987SV8aTpPTcbO7+9g4+UHD40Mu9PxU4nkn89Iik7x37y6cUvjyZJdE7n9
	 UffOcVe5YGjI4HdFJqjtB7wxQwTvuyR7eXDRSPW4Skag0cHUJgL9sTKNkHFGVCUJV1Nfy
	 Vl0bApUVMuuhTPAaXYsfNR9jeKpU4MNqGJGT5FVNJIElEsSeEbYtI2gvZmqEEtfWtbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rfD19zvwwD+6N2Aj2+GT7F/NyWAL6ok/dMDCBrcM1Gg=;
	b=LkDD7yl8nvrhFc1SmZEQk26bWv0eDHeKDeTkvkMbQaguiXSMIuOGjnNUoemmkx9wXJ0l
	 ZfY5ucg9IlSPHq+wx6QPI1DhUoBaFrgR8xOZJ0R8RRin6I4aazwg5T+znDWHS5Yb9PeJT
	 VJkBNuBeT/FPuh5j1yf7pVxxb1PfLDlnETTpGcu7hUzltg7OgYLRsHHjVtpmdco9oaIwI
	 bsUMyfm0gGbOHBKxaV93kIXfKH9/yqoVbOjuMEgILd6yAICZ6/UoveLklrBgfm38OJqSa
	 LjuoFUKHcFrLelQ6eVD/qs7rilmt3cEHJvyLcpWMedFazR4pyrKp51OwORW0zNrk3XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyRmSaRe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933A7606A687;
	Fri,  4 Dec 2026 08:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyRmSaRe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78A61F000C2;
	Fri,  4 Dec 2026 08:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796373984;
	bh=rfD19zvwwD+6N2Aj2+GT7F/NyWAL6ok/dMDCBrcM1Gg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PyRmSaRepReaz8Wq6UIWrXSIRR4w87x02sJKHxaMKkm1hgBqmHYN1oIJX5h1BGzg+
	 SagSaCuYoraMblhQoGU5rsxj422uZAkTDnxrG7x/m8j+cHY3npeyK9UixyO8UPkoS5
	 mE2bZcxfmKA3OkNjlCo8LHcnLm9W02KCn2GCvwiEN0KoedpQtmJvDEz5XleY5je5gP
	 ApxzJ2XsEiGNRV4o9/eA50NDvGm0sqetNCn5iduwIwFN91tDzOwWpJjUtqDx5GK9m2
	 qeudc9iajQ1GJfLddqzRf3WyybSZPuUzVkPIKjUmpXK69PJJK9fs1mFh4p/JQ4Ja9w
	 hWO0O/O+tAlHQ==
Message-ID: <sashiko-outbox-249430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 12/14] dt-bindings: ufs: Add NXP S32N79 UFS host
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Larisa Grigore" <larisa.grigore@oss.nxp.com>
Cc: linux-scsi@vger.kernel.org, imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261204-b4-ufs-s32n7-v12-12-4cf32fc871a0@oss.nxp.com>
References: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
 <20261204-b4-ufs-s32n7-v12-12-4cf32fc871a0@oss.nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:46:23 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: ufs: example node lists interrupts before clocks
--

commit d0eb6b7b020a32dae7bd1d981fc00bc49713d9c2
Author: Larisa Grigore <larisa.grigore@oss.nxp.com>

dt-bindings: ufs: Add NXP S32N79 UFS host controller

This commit adds the Device Tree binding schema for the UFS host controller
on the NXP S32N79 SoC.

> diff --git a/Documentation/devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml =
b/Documentation/devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml
> new file mode 100644
> index 0000000000000..1dd0afbdec54e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml

[ ... ]

> +examples:
> +  - |
> +    ufshc@4ac80000 {
> +        compatible =3D "nxp,s32n79-ufshc";
> +        reg =3D <0x4ac80000 0x1000>, <0x4ac40000 0x1000>;
> +        reg-names =3D "ufshc", "scm";
> +        interrupt-parent =3D <&irqsteer_coss>;
> +        interrupts =3D <211>;
> +        clocks =3D <&clks 0x92>;
> +        clock-names =3D "core";
> +    };

[Severity: Low]
Should clocks and clock-names appear before interrupt-parent and interrupts
in this example?  Per Documentation/devicetree/bindings/dts-coding-style.rs=
t,
standard properties after reg follow the canonical order with clocks before
interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-b4-ufs-s32=
n7-v12-0-4cf32fc871a0@oss.nxp.com?part=3D12
