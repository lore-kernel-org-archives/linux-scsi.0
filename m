Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124453;
	b=hPF/Gj9qFLAJeobvOnD+FEss8zgPDZgqOFVpQuyaXxWsjwR+htN5jSFt6Y0aYyYN8kmn
	 dKiLLM02nHY+RKGNrSZDTLauw0zczNaTWOcKumRtXhH34131un+iajTEN14eULyM56XKI
	 VpRhJXsSW09lyjhGIwxMUGgXW1lvOEpNNPhihYR7yvtBZbRsC8/PGNa/n5qzvHs2OD3+C
	 5f1jTijUegL39or0n2YTOh2bT8VAgJFHxbBwiwvd8TBSKWPLBzwto4EMkWjbTXkjaOfpJ
	 KvN9aqOwCk+Ijeja1VcoVeBawFUmkjB0mQQD+UREoLkA1gMzAmQeflQFvVtaCmI9HRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9rMotswJybFrmlWDtGU5kSn8nUJBqI0M823ykUsrQWc=;
	b=gJ7Lke7XQYI/g6qXByI3UD5DREMiHzHNJbgEuoHe+ejI5+UhsUlLoC2av2UGiZgLlxaS
	 bH79ur5BX5z+9gEhrQwPlUTUIwd5S8OYkrGI4QGN7anO1dwZD36y75w05ZHRdes6qwXwC
	 wcYehiF5lbvYXTpckYUmWkO/8St4i6UinDYC/6ul6Tzi4ZbtWepExqOvEafIsPo6kAzPx
	 hw3aUkcnW2R2PV6R+DH2lkN0eNoHA6VkAu5hXYx9SgxPwkgh46+WLuG7RRi+Tu+3Mjzcq
	 HabWFnQMekuc8JJXzYrwwnNQ3DqKrXnKy/cy1UuqGkB8eguw4yLg9RY2nomBBEGUn8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwqeKAvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FED7606A329;
	Tue,  1 Dec 2026 11:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwqeKAvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533991F000C1;
	Tue,  1 Dec 2026 11:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124452;
	bh=9rMotswJybFrmlWDtGU5kSn8nUJBqI0M823ykUsrQWc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZwqeKAvDGq5FywGklqbsi3DcOYRv8Qz7VsjUhFPXFqkBjlfIbBfEG7vu+N9ezMpcL
	 9g+kLPN3acMtvwULBbsZI8Kl6dxJkvibS+ln1+Wwq/dPEauJqy4pKSUidGShLQXokd
	 d52+lstGt83L+F9DH1Y6s/vRY5ji5Jw1CPpkokN01rBMJSAGNXru8emMfXqjWMiAzE
	 C0s+gU3rUw2fWwiAxhktX/qsZx64IDUH+SnWi7Kf4AXVO7hOAxIUy4RXG1VwIOaG5H
	 i/GlREf2HiIVFnPTWIn81myKfpk6T77LevrMjuwz4KN1RiC8A0UIf5Lrq+iPtpZ/O1
	 uWxqEbwHsQ2gw==
Message-ID: <sashiko-outbox-243166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] dt-bindings: ufs: Add nvidia,tegra264-ufs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kartik Rajput" <kkartik@nvidia.com>
Cc: linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-tegra264-ufs-v3-1-1d04d40388a4@nvidia.com>
References: <20261201-tegra264-ufs-v3-0-1d04d40388a4@nvidia.com>
 <20261201-tegra264-ufs-v3-1-1d04d40388a4@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 11:27:31 +0000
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
- [Low] dt-bindings: ufs: interrupts listed before clocks in example
  node
--

commit ba03cccc4a9efdc7b6ef7b9d0b43471ef317f03f
Author: Kartik Rajput <kkartik@nvidia.com>

dt-bindings: ufs: Add nvidia,tegra264-ufs

This commit adds the Device Tree binding schema for the UFS host
controller on NVIDIA Tegra264 SoCs.

> diff --git a/Documentation/devicetree/bindings/ufs/nvidia,tegra264-ufs.ya=
ml b/Documentation/devicetree/bindings/ufs/nvidia,tegra264-ufs.yaml
> new file mode 100644
> index 0000000000000..a6f3abd10c0be
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/ufs/nvidia,tegra264-ufs.yaml
> @@ -0,0 +1,120 @@

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/clock/nvidia,tegra264.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/nvidia,tegra264.h>
> +
> +    ufs@b8d0000 {
> +        compatible =3D "nvidia,tegra264-ufs";
> +        reg =3D <0xb8d0000 0x10000>,
> +              <0xb8e0000 0x8000>;
> +        reg-names =3D "ufs", "aux";
> +        interrupts =3D <GIC_SPI 951 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks =3D <&bpmp TEGRA264_CLK_UFSHC_CG_SYS>,
> +                 <&bpmp TEGRA264_CLK_UFSHC_CG_SYS_DIV>,
> +                 <&bpmp TEGRA264_CLK_PLLREFUFS_CLKOUT624>,
> +                 <&bpmp TEGRA264_CLK_PLLREFUFS_UFSDEV_REFCLKOUT>,
> +                 <&bpmp TEGRA264_CLK_UPHY0_PLL4_XDIG>;
> +        clock-names =3D "core", "div", "ref", "ref-dev", "hs";

[Severity: Low]
This isn't a bug, but in the ufs@b8d0000 example node, should interrupts
be placed after clock-names to follow canonical DT property ordering?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-tegra264-u=
fs-v3-0-1d04d40388a4@nvidia.com?part=3D1
