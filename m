Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800535;
	b=bGGACsGj/A9jWgJ0c/QcfHWcst1OlcSKrd31mVZSRr5nEC7bZAPfepsgaETTPwNdjXBX
	 6OpDabkWTsmb6luK7CaPEgRwDVz9+eMNnqoZR6eNcEM25kgiFiKxEmQpVzb77nMmJ9c5A
	 wjbLBb2bNi4EGEFL/5HvwwOfCp7ExrAXuwrWC+zDL9fFGZ0V1oX9FaukqZqQDEnGR20Xp
	 qjcg4I+VXzrLKN16YbYFSUelaYdnUCxEJ8j8GvebllU5OtOhrc/fMsxHScIZ6AuazriSI
	 hQqb7u1cAXJG/iJzafGwNVdGggOBWP9nwa8q1hIcY+iJbF1zSSeZL5aLiBYtPAVbdhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lGQlSphX7cHolXLx/NYQyejxi3VyUjFLk0ky/Kqb9qU=;
	b=X4l0d2RJvMCKQoVpBZUJR/ayQYH7tB4fpFepOKfi14bPMm9v4MDjpb7GyTz06mG5gCXd
	 ZgNq3IePZ3PbYHKbA3r72uNoYH90KI40OCWuGOapqiyYMgODE6iUfbQepO3GwF3e1LDKt
	 nQdRjD96xPtTrE/tSKMBbrKhP567sjrCcj9ScY6NmmfnUD4K4YdjI9rRvSR1w2oQCZaOS
	 o4jiFwwUZOE4lLdGj8Dvrvq/vTgYLAWRxMUu5lq35vw290EXC8rdWNeYkDTaf3DTy+3XY
	 cvLb6/VXtrYKDbVemWkO4m3JenpptlYpAcufT8Fa5mgXfnAW00iPpDp+/lyYUpMyirQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+6lvYhr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F17606A31D;
	Wed,  9 Dec 2026 07:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+6lvYhr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84A391F00936;
	Wed,  9 Dec 2026 07:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800534;
	bh=lGQlSphX7cHolXLx/NYQyejxi3VyUjFLk0ky/Kqb9qU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y+6lvYhr985pax5UawzRp6dxKndwhxfMyeGGSpVoSEZq27uvolG6HlMwW/h9feV2+
	 GtrLVafhJe6aJ4YTzhOiWj0ftuhDOydcAfiXHHIXOBnLc6ViZLT7jL63PtjdJs4H6E
	 yJQDSqF/MnENIg6bdK0wY9UMYovC/sPIKQGOv9NuSIJR+b//DXc3OkfNGT7AAsZlwo
	 uiUEI8uuIjXv05tDNHeDWqic0RALzWM2etKhMCQgMrg/L5h+pAPJw9rjJ2FLMV6VG+
	 ptlzO4+7/3K18jiTxtyMankJvnvThZ62xUPkKJw6+VCbSCw+X/ysWL5+IwdISZ0QIL
	 L6DFToMzT0xXQ==
Message-ID: <sashiko-outbox-258209@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] scsi: ufs: ufs-qcom: Add specified gear support
 for multi gear scaling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Giri Prasad Goriparthi" <giri.goriparthi@oss.qualcomm.com>
Cc: linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-1-8811e1b91326@oss.qualcomm.com>
References: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
 <20261209-b4-ufs-qcom-multi-gear-scaling-v3-1-8811e1b91326@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 07:15:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] scsi: ufs: ufs-qcom: opp-level gear clobbers PM domain
  performance state
- [Medium] scsi: ufs: ufs-qcom: ufs_qcom_freq_to_gear_speed() fails to
  clamp or reject 0
--

commit 7aa69146267011a788e5428d717b99c523c85932
Author: Ziqi Chen <ziqi.chen@oss.qualcomm.com>

scsi: ufs: ufs-qcom: Add specified gear support for multi gear scaling

This commit reads the opp-level property from the UFS device's OPP table
in ufs_qcom_freq_to_gear_speed() to select the target HS gear, falling
back to the existing core_clk_unipro frequency table when opp-level is
unset or exceeds the maximum supported Rx gear.

> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 6afb8498b8c26..472cc4e639326 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c

[ ... ]

> @@ -2537,10 +2537,30 @@ static u32 ufs_qcom_freq_to_gear_speed(struct ufs=
_hba *hba, unsigned long freq)
>  {
>  	u32 gear =3D UFS_HS_DONT_CHANGE;
>  	unsigned long unipro_freq;
> +	struct dev_pm_opp *opp;
> =20
>  	if (!hba->use_pm_opp)
>  		return gear;
> =20
> +	opp =3D dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
> +	if (IS_ERR_OR_NULL(opp)) {
> +		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq=
);
> +		return gear;
> +	}
> +
> +	/* Get HS gear speed from 'opp-level' */
> +	gear =3D dev_pm_opp_get_level(opp);
> +	dev_pm_opp_put(opp);

[Severity: High]
Does repurposing opp-level to store UFS HS gear numbers clobber the
device's PM domain performance state?

During clock setup and devfreq scaling, ufshcd_opp_set_rate() calls
dev_pm_opp_set_opp() -> _set_opp().  On scale-up, _set_opp() applies
required-opps and then immediately calls _set_opp_level():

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

For single-domain Qualcomm UFS devices, __genpd_dev_pm_attach() binds
required_devs[0] to hba->dev itself.  Once opp-level is populated,
_set_opp_level() overwrites the required-opps performance state on
hba->dev with the raw gear value (1..6).

Because the UFS GDSC has no OPP table, dev_pm_opp_xlate_performance_state()
passes that raw gear value unchanged to parent RPMHPD_CX.  There,
rpmhpd_set_performance_state() maps it to the lowest enabled CX corner
right before raising UFS clocks, risking undervolting and link errors.

On scale-down, _set_opp_level() runs before _set_required_opps(), causing
a transient drop to the lowest corner and two back-to-back RPMh votes per
transition.  Using opp-level for HS gears also conflicts with the
opp-level semantics in opp-v2-base.yaml without updating the UFS binding.

> +
> +	/*
> +	 * If opp-level is not configured in DT or the specified gear exceeds
> +	 * the max supported gear, fall back to the frequency-to-gear table.
> +	 */
> +	if (gear !=3D OPP_LEVEL_UNSET && gear <=3D hba->max_pwr_info.info.gear_=
rx)
> +		return gear;

[Severity: Medium]
Should a DT gear above hba->max_pwr_info.info.gear_rx be clamped instead
of falling back to the legacy frequency table?

When a lower-gear device is attached or ufs_qcom_limit_max_gear() caps the
link, a valid DT gear falls through to the core_clk_unipro switch table.
Unrecognized frequencies return UFS_HS_DONT_CHANGE and trigger legacy
two-gear scaling in ufshcd_scale_gear(), while legacy ones ignore the DT.

Also, because OPP_LEVEL_UNSET is U32_MAX and gear is not lower-bounded, a
DT value of 0 returns UFS_HS_DONT_CHANGE directly.  Validating
gear >=3D UFS_HS_G1 && gear <=3D UFS_HS_GEAR_MAX and returning
min_t(u32, gear, hba->max_pwr_info.info.gear_rx) would handle both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-ufs-qco=
m-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com?part=3D1
