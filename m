Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800411;
	b=asatt9zOU/8hzwYTiYFk561D0HzN3FOnPLufLU8S/NdVd33U5g14s2fKQJozUTmQwDIP
	 B+vOgCEo5dKCkpLGhe7YBxgu1T8/9PM8gQ8+2X/slg/GXorWBr4J+L/dAXY6FQev4SD7r
	 1xaGH4HtqRpHSxspj7BICX4WTGJ148epKk9m3BD57rxIxwsDMW50mm5LTAUW+XTvwXJwJ
	 vWOM7ZnVsPcckhmI/F3NRtsdJeKEU5VzHY2PmUJnxnmb+cZ9GPKL3f7CpBm4WTk18cGTN
	 d9lIZlS+fUGVFeoh536SzBb8feE/aF7u8g9i1Ln6FIHZPfybdCRM/4Wjlv3cTfuwGLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PMf4oqKuyg/QwCQm6ot8hj845PydM16dxqa70XUoUDE=;
	b=eWgHY8akKVjPexs/xam5Mia0Jepjyho8drSNyVdSWNuZEVca4MyqHA42z9RgBPlqfMdr
	 HhP7jppfHt/d/34ARpUerFFp1C8MSjFq/U86xqOhfo7eiUDLdWos3HfMy6bfMoiZxSAya
	 njm6iycRiKL5nNR6Wpp3Xy2cl2HYsiQIW8hgej9oPKTARt02wu3IA64gTDARbmbdazmeV
	 1laJJo5nLDgVnmFFBbbO+VTsPpPn8q4xUanh5x9DWq3MWfucSZAEUpY8PXOyVHAvRNBzq
	 RGORzRZBOUbpxkFxuzQOS9Q+DhSWJtzoL7Z7VbQU4P052bh1fMHuKo6sIcMJzqmetlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DD8ro1Oo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15693606A33C;
	Wed,  9 Dec 2026 07:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DD8ro1Oo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 730841F00936;
	Wed,  9 Dec 2026 07:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800410;
	bh=PMf4oqKuyg/QwCQm6ot8hj845PydM16dxqa70XUoUDE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DD8ro1OoMtfkR53710m2l1PbeDn0rS2YUGzU/QzwC+cafeql6VMwYccnSo1PKkoUN
	 1Fi1kea8aecWVTOjsD8icx1r0CrrCcBL3uEJA4wskTRbGbU0ANpZdDSkCN4xCAbkmW
	 ygi5c2fR3RlXWQ7C5oPb33rom0LP4RgxY7uPUCcqH7ruoqgMMyfYiYiq7cT7X0cUBM
	 e3ZvpQpLFWyPxlnsHptBpSB7+A6mlsYV6Ct9PnbkLT8xu2AUuDRoysvpcnKZ8q6CQk
	 Rk4IiWherR/4NWLxe5wolAA0q8PWSYyugLaUQnfTs0jsBuWKUPHhqCWBee8gJ20ADO
	 /yCNT2I0/mjBg==
Message-ID: <sashiko-outbox-258207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: talos: Add opp-level for UFS
 gear speed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Giri Prasad Goriparthi" <giri.goriparthi@oss.qualcomm.com>
Cc: linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-3-8811e1b91326@oss.qualcomm.com>
References: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
 <20261209-b4-ufs-qcom-multi-gear-scaling-v3-3-8811e1b91326@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 07:13:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: talos: UFS opp-level clobbers RPMHPD_CX
  required-opps vote
--

commit 837802b61addaea0c11130ab221d207e9911892e
Author: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>

arm64: dts: qcom: talos: Add opp-level for UFS gear speed

This commit adds opp-level properties to the three UFS OPP entries in
talos.dtsi to specify the HS gear speed (1, 1, and 3) for each frequency.

> diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qc=
om/talos.dtsi
> index 1d74e459f892e..b9e21108637d2 100644
> --- a/arch/arm64/boot/dts/qcom/talos.dtsi
> +++ b/arch/arm64/boot/dts/qcom/talos.dtsi
> @@ -1498,6 +1498,7 @@ opp-50000000 {
>  						 /bits/ 64 <0>,
>  						 /bits/ 64 <0>,
>  						 /bits/ 64 <75000000>;
> +					opp-level =3D <1>;
>  					required-opps =3D <&rpmhpd_opp_low_svs>;
>  				};
> =20
> @@ -1510,6 +1511,7 @@ opp-100000000 {
>  						 /bits/ 64 <0>,
>  						 /bits/ 64 <0>,
>  						 /bits/ 64 <150000000>;
> +					opp-level =3D <1>;
>  					required-opps =3D <&rpmhpd_opp_svs>;
>  				};
> =20
> @@ -1522,6 +1524,7 @@ opp-200000000 {
>  						 /bits/ 64 <0>,
>  						 /bits/ 64 <0>,
>  						 /bits/ 64 <300000000>;
> +					opp-level =3D <3>;
>  					required-opps =3D <&rpmhpd_opp_nom>;
>  				};
>  			};

[Severity: High]
Does adding opp-level alongside required-opps overwrite the RPMHPD_CX
voltage corner vote for ufs_mem_hc with the raw UFS gear number?

Because ufs_mem_hc has a single power domain (UFS_PHY_GDSC, a subdomain of
RPMHPD_CX), __genpd_dev_pm_attach() sets opp_table->required_devs[0] to
ufs_mem_hc itself.  On clock init and scale-up, _set_opp() runs
_set_required_opps() and then immediately calls _set_opp_level() on it.

With opp-level set, _set_opp_level() passes 1 or 3 to
dev_pm_domain_set_performance_state(), overwriting the 64/128/256 vote
and propagating it unchanged through ufs_phy_gdsc to RPMHPD_CX, where
rpmhpd_set_performance_state() clamps it to MIN_SVS (48).

This happens right before raising the UFS clocks to 200 MHz / 150 MHz /
300 MHz, risking CX under-voltage and UFS errors or hangs once other CX
consumers idle.  On scale-down, the reversed call order transiently drops
CX to MIN_SVS before raising it back, leaving a lower vote at 200 MHz.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-ufs-qco=
m-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com?part=3D3
