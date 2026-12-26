Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286364;
	b=4puC3wg6iJz133C0NWre2hFZYXhhf9MX79dmjdNN1EIXyY+khA4LW+EruDjy0ITCUzFi
	 iKyEQuI1KX+eK4MKidex8wyNjKv89iMcF43BrTo63Ar0D7Ld4RmNBgT+hE+C7jkexKZws
	 8AXBDJk4heGFUUGngXHEJjMehlLZOygWcm6luoAkGtf4aQfCDyeAGh5n+IF0BUqqVtt16
	 5Sehp09uRkYGhgqSP25kJ5U+0I238qxpBwxp8NE68VzcVMdAbze2YKW7rK4w+SPJW5+01
	 UUKWeuRMgGS2OJAS4Tg3JgSggrfXSoX7XufGTpO1fzQIwe4yeSHlGYdJcycO2Z51mKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8JuB58Ee1vXgo16ZDhMMePMaBTo/jcjhZnON5RaO7Ak=;
	b=piO5LbmTvlYi3CrXloFQj7PcalVfgq70NTOVGgo4H6Ab9fC2Gv4XOGaworvEECQ1Lps0
	 sa7eUFah2hKsrRlLSOCF0PMC8ayV1RRjr/pT62/9P91vynSobs2E6b9um6mJ2pPhLKmBY
	 ev5mNBva+Ul9gaqnItXbehCldDHIkQI6++uF1o7LtJmwZH1EN97JwiYP6yjsg1KfT7Gwn
	 FOyG4X8FF1E5/cEEo4nDT0GHlLW125TrcExQIcPwtpO55aZAlQJsnIwf/M8DxHaCJ+LjF
	 6dCG1gMv9G4z4LWpbW12CT8WPgFCcx6y/FzkZVA4sLcdjiGn+UCL/uH5Kt3yNQIzdFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B/RwCFgI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674EF606A31A;
	Sat, 26 Dec 2026 11:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/RwCFgI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C77211F000DA;
	Sat, 26 Dec 2026 11:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286364;
	bh=8JuB58Ee1vXgo16ZDhMMePMaBTo/jcjhZnON5RaO7Ak=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B/RwCFgIT9PbQwMgdJS6c8GHFi3Z6B9aVvUQyuwZMRu8wXTq6QWm6VfEeAvXgKMy/
	 eeUQD8eX0MFf0RiQebi6zK7xg7YRP9GztQx4PkK9e411hAAzhFp6ka9EWvz9i5wlRd
	 aQb3bdwltsJ7HL8H72h8FMjI1bMV8PQTaFg2E5kFnop8C+GlRg475voYPSuVzBA/20
	 /u7I3xQY3tOuaoQqk0KqE9tWfFdS55Cgz0TL9WNQN1JHLKrwQkZ/nLUVqpoVh5OGto
	 bkk+vGAg5+ROqPXFsQHlz7fB0jhoHVbn3yYRoazPo1vK4eWuaHhvF25kk2stGWNAia
	 uqqBrQLrAaMfQ==
Message-ID: <sashiko-outbox-288885@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: ufs: samsung,exynos-ufs: Add
 samsung,exynos7420-ufs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-scsi-ufs-exynos7420-v1-1-558d7df577f3@gmail.com>
References: <20261226-scsi-ufs-exynos7420-v1-0-558d7df577f3@gmail.com>
 <20261226-scsi-ufs-exynos7420-v1-1-558d7df577f3@gmail.com>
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
Date: Sat, 26 Dec 2026 11:59:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: ufs: samsung,exynos7420-ufs duplicates
  samsung,exynos7-ufs
--

commit 6473766aa92e0017aacaa4673fcca6a446123470
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

dt-bindings: ufs: samsung,exynos-ufs: Add samsung,exynos7420-ufs

This commit adds the standalone samsung,exynos7420-ufs compatible string to
the Samsung Exynos UFS host controller DT binding.

> diff --git a/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yam=
l b/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
> index 710ce493f3b67..e6994ba1b8981 100644
> --- a/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
> +++ b/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
> @@ -17,6 +17,7 @@ properties:
>      enum:
>        - google,gs101-ufs
>        - samsung,exynos7-ufs
> +      - samsung,exynos7420-ufs
>        - samsung,exynosautov9-ufs
>        - samsung,exynosautov9-ufs-vh
>        - samsung,exynosautov920-ufs

[Severity: Medium]
Does samsung,exynos7420-ufs duplicate samsung,exynos7-ufs for the same
Exynos 7420 silicon?

Mainline bindings and arch/arm64/boot/dts/exynos/exynos7.dtsi already use
samsung,exynos7 for Exynos 7420, including ufs@15570000 with
samsung,exynos7-ufs.  Listing samsung,exynos7420-ufs next to it with no
schema description presents them as two SoCs instead of two firmware setups.

Without guidance in the binding, DT authors cannot tell which compatible
applies to an Exynos 7420 board: picking samsung,exynos7-ufs on
firmware-locked devices faults on direct UFSP MMIO, while picking
samsung,exynos7420-ufs on firmware without the SIP SMC handlers fails probe.

If a separate standalone compatible is needed so older kernels do not
access UFSP directly, naming it for the firmware-managed UFSP (like
samsung,exynosautov9-ufs-vh or samsung,exynos7-dw-mshc-smu) and documenting
the distinction in the schema would avoid an ambiguous permanent ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-scsi-ufs-e=
xynos7420-v1-0-558d7df577f3@gmail.com?part=3D1
