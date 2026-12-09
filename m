Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800416;
	b=lBTZheG+yo0ZXUZgX0z1FHk+MB49NXmBkfzavMr4gkRCJr0Nm17yhCV22ZbqXZnYFSjS
	 0S3+l8A2XKTt8SsqJ6H+HyRCkvBN+PBUrF0TVnFKbZXPWqbh7jXgB6Dg0FF6YqWMinnVe
	 d9uuzsollnpYeBjpz73Vu88SYRUAAbS70fRRhTWhQuyxxzYH5HWBbV4fX4agw/zYEmobc
	 g2DmJ1/5EL2k+lWPGYkW28uMbXscfTKt1xKtdqHsp7Dqle6npmVQMG4nuvcJgIuyxk1R6
	 Xgkgu4nHkFtXh415dayhhPx67NP80jSKKA/Y3Db8WVz9yPoRyuliMz7hzu2Q0ob2UzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uLUTxiic+uoH+m+1vCshCqr7jPfzWk4pEi7ueoRdrCo=;
	b=CKUaETOogKYtg+6NcbZTOnWhhDinBkKeOpKGKuuKNot5oG/kUBfEb5IRXNT5DSFizkGn
	 OfVeEqPM+BE4scndHR0Bu6K30HN12CfoOTPca8j0FONg6Q6xBLVQgmMvoQPp4rW/M80Th
	 hQ/XOgVoZwA1Tpb1sUqmVEnMw7b80+IjYkWg52on+Bc7AaF4VDAXgNkw0tdrbUJor/rqM
	 2Rg3fCwd1M7qvgQ0CovFAtm5IERVTV6LfHARXvPVVLVEY9H0eGhR6XQUrTfKIo6Rm2ZAV
	 r9NnpIRYBiIG3uy/i3B5/3BMphQwELfPpWc8vFNoovOqyV2+QRPMKalSrQ6OE0bHQUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAMPDW+k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73BB606A32D;
	Wed,  9 Dec 2026 07:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAMPDW+k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AB8F1F00A07;
	Wed,  9 Dec 2026 07:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800416;
	bh=uLUTxiic+uoH+m+1vCshCqr7jPfzWk4pEi7ueoRdrCo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jAMPDW+kaEyNsrYZK57PKnvwC8Nqw9k+60B5ZMrbCG7/K4YTQ4xcfhFylH2fdqvV8
	 opra5fUYPPpuvTM8BwJU5T/mXbiAdo6K+IDXcXKFH4Sc0REPMzdWA8ABIHsuWQw+KQ
	 mdtzrmNu4+jUtg89kFxp/vM12pS7JZ+B4HBKxp56fGJpclo7oCjmI01NEK6tJyOZny
	 S9fkYy2I3DGXZpX9NOHLHmcUISMX6rEsPggX17o1iAFk598c0tzARtRE8QH4KYYEbQ
	 6QauNFFTKD3QfBjhEck+hRYp426QFdQTnx46eZtkav4HJAh9nbLvAXLiwG2JYsvGdn
	 u6dAuUUoGlwxQ==
Message-ID: <sashiko-outbox-258208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: hamoa: Add opp-level for UFS
 gear speed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Giri Prasad Goriparthi" <giri.goriparthi@oss.qualcomm.com>
Cc: linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-2-8811e1b91326@oss.qualcomm.com>
References: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
 <20261209-b4-ufs-qcom-multi-gear-scaling-v3-2-8811e1b91326@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 07:13:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: hamoa: opp-level in ufs_opp_table clobbers
  RPMHPD_CX vote
--

commit 323c2bf4dc6f07ee2ba63e888453ae2a26100deb
Author: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>

arm64: dts: qcom: hamoa: Add opp-level for UFS gear speed

This commit adds opp-level properties (1, 3, and 5) to the three entries
in ufs_opp_table in hamoa.dtsi to encode UFS HS gear speeds for each
frequency.

> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qc=
om/hamoa.dtsi
> index 443c1a5c212d9..71c8a428de51e 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> @@ -3946,6 +3946,7 @@ opp-75000000 {
>  						 /bits/ 64 <0>,
>  						 /bits/ 64 <0>,
>  						 /bits/ 64 <0>;
> +					opp-level =3D <1>; /* HS-G1 */
>  					required-opps =3D <&rpmhpd_opp_low_svs>;
>  				};
> =20
> @@ -3958,6 +3959,7 @@ opp-150000000 {
>  						 /bits/ 64 <0>,
>  						 /bits/ 64 <0>,
>  						 /bits/ 64 <0>;
> +					opp-level =3D <3>; /* HS-G3 */
>  					required-opps =3D <&rpmhpd_opp_svs>;
>  				};
> =20
> @@ -3970,6 +3972,7 @@ opp-300000000 {
>  						 /bits/ 64 <0>,
>  						 /bits/ 64 <0>,
>  						 /bits/ 64 <0>;
> +					opp-level =3D <5>; /* HS-G5 */
>  					required-opps =3D <&rpmhpd_opp_nom>;
>  				};
>  			};

[Severity: High]
Does adding opp-level alongside required-opps here overwrite ufs_mem_hc's
RPMHPD_CX performance state vote with the raw UFS gear number?

ufs_mem_hc attaches to a single power domain (GCC_UFS_PHY_GDSC, a subdomain
of RPMHPD_CX with no OPP table), so genpd_set_required_opp_dev() sets
required_devs[0] to ufs_mem_hc itself.  During ufshcd_init_clocks() and
devfreq scale-up, _set_opp() calls both helpers on that same device:

drivers/opp/core.c:_set_opp() {
    ...
		ret =3D _set_required_opps(dev, opp_table, opp, true);
		if (ret) {
			dev_err(dev, "Failed to set required opps: %d\n", ret);
			return ret;
		}

		ret =3D _set_opp_level(dev, opp);
    ...
}

Because opp-level is no longer OPP_LEVEL_UNSET, _set_opp_level() submits
the gear value (5 at 300 MHz or 3 at 150 MHz) to
dev_pm_domain_set_performance_state(), replacing the required-opps vote
(256 or 128) right before clocks are raised.

In rpmhpd_set_performance_state(), levels 1, 3, and 5 all fall below
MIN_SVS (48) and clamp to the lowest enabled CX corner.  When no other
consumer holds RPMHPD_CX at SVS or NOM, the UFS controller runs undervolted
at high frequency, risking link errors, I/O failures, or SoC hangs.

On scale-down, _set_opp_level() runs before _set_required_opps(), causing
a transient drop to MIN_SVS and two back-to-back RPMh transitions per
scale event.  Overloading opp-level also breaks DT backwards compatibility
with existing kernels that pass opp-level to the device's PM domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-ufs-qco=
m-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com?part=3D2
