Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027109;
	b=xMM++LiODB3DLdoJzWx/uHE4gLgBfmrKsX+ykyenZQ0HUI79R64uu+3ciWwVISppCS34
	 Ti8/RX8o5CNg9TFbdSD+OQEC4MdzU0eaRgq6jsOxHmhAxW+i6QBu+6xL/yYhJRyk2QdMy
	 JKpYIIEqu20L92/FRMZ+FXopDOe3lNjDFBgNWL6RwE9CQXgRNcR/eYidyeihYh+JXBXc/
	 ZbNm3n6KtvywIndNiMrEN2nfXu9mZn2YijC/V6pZfReBphnFRXEC1D1qY3uTI7gIBUvU0
	 x1OQA2pBLYU6/kIVPmK4TwGTlh0qqU27usP7zVwo9+svKedDjiYuYcTk4XUJcN22GVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XpHnMhoHgCauzzeD/tzIlfakFuLTdmtcm4+q/BEqvqc=;
	b=SZjQL+hw+K+zK9Hlj2WVdzOjMGxM0yIPkZlT9mR0+6peVwQ3suGRPOYEHs/IzoKTEHpI
	 RhPXB3kgVwILhn442X5S/0GCQU7qD4Xor1uE5ne9a9E5Tu+3TSP5V0kpCZdSZkH1HgsI+
	 NjxPzATUff5yEgMUM7cjo9QYwbSSsW/Q0u8vXbY6ojFj2y/6JvdHvT4R8Pjn+m8YASZg7
	 LSsvklH4RIXTSKjprt/l/m3K4rSe0ZcNhlik/2O1Cpd6hW2FAXwV1Od+7tCZOOPS0QWZQ
	 0nYy0VMZSNGZdftR9B3KFP2UErgqHtR2mfUYqFFRd6J1tMAvz/3gMFxBWm8baQq3oKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mc98Z+2t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C1C606A337;
	Wed, 23 Dec 2026 11:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mc98Z+2t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CCCD1F000D9;
	Wed, 23 Dec 2026 11:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027108;
	bh=XpHnMhoHgCauzzeD/tzIlfakFuLTdmtcm4+q/BEqvqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mc98Z+2t3V5Ff0qVik/zq9g32cGDOtwP+vcerfBIkIRrgtpbOLGu1U0YyQywT8FY4
	 RMxkgGOO0qqlUpLGDZvUYgrHEyipm47+md4SpjSi9hl0+PfWD3srg43PCGDBYOCrLw
	 uwQ3Wk5xySOUo+l+B5l8IFATmUnkIxr0/2RqUmJj1ixYQ7EnBo5xPAARlu6ckt6Gte
	 MnS86pCXpCodYBkp4TESrYAspKrsmTcB3vXdgD7HvF7O/4BPDXSMVfra3ie4fcH6qr
	 chP1dUPUph78tEK81qD+JW5lkG+R/CR0p/zPU0Iz4/pNFCM4brx9YFUBTn86ktpELB
	 gVla5oXhPGkLg==
Message-ID: <sashiko-outbox-286034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V1] scsi: ufs: qcom: Add qcom,nord-ufshc match entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ram Kumar Dwivedi" <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261223114805.2357464-1-ram.dwivedi@oss.qualcomm.com>
References: <20261223114805.2357464-1-ram.dwivedi@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 11:58:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: ufs: qcom: nord entry enables
  UFSHCD_QUIRK_BROKEN_LSDBS_CAP
- [Low] scsi: ufs: qcom: missing Fixes trailer for Nord UFS suspend fix
--

commit 42e0f50623e7fed8c4cbb275b9468acf74babe14
Author: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>

> scsi: ufs: qcom: Add qcom,nord-ufshc match entry
>
> Nord's UFS controller does not retain its PHY state across system
> suspend. The "qcom,nord-ufshc" compatible string has no matching
> entry in the driver's match table, so no driver data is assigned and
> hba->spm_lvl remains at the default UFS_PM_LVL_3. As a result,
> ufshcd_uic_hibern8_exit() fails to bring the link out of Hibern8
> during resume because the PHY state was not retained.
>
> Add the "qcom,nord-ufshc" compatible entry to reuse the existing
> ufs_qcom_sm8550_drvdata, which enables no_phy_retention and selects
> UFS_PM_LVL_5 for system suspend. This ensures that the device and
> link are powered down instead of relying on PHY state retention.
>
> Signed-off-by: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>

[Severity: Low]
This fixes a system resume failure on Nord platforms.  Should it
include:

  Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC seri=
es")

> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 6afb8498b8c26..7744f9baac314 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c
> @@ -3063,6 +3063,7 @@ static const struct of_device_id ufs_qcom_of_match[=
] __maybe_unused =3D {
>  	{ .compatible =3D "qcom,sm8550-ufshc", .data =3D &ufs_qcom_sm8550_drvda=
ta },
>  	{ .compatible =3D "qcom,sm8650-ufshc", .data =3D &ufs_qcom_sm8550_drvda=
ta },
>  	{ .compatible =3D "qcom,sa8255p-ufshc", .data =3D &ufs_qcom_sa8255p_drv=
data },
> +	{ .compatible =3D "qcom,nord-ufshc", .data =3D &ufs_qcom_sm8550_drvdata=
 },

[Severity: Medium]
Does reusing ufs_qcom_sm8550_drvdata unintentionally enable
UFSHCD_QUIRK_BROKEN_LSDBS_CAP on Nord?

ufs_qcom_sm8550_drvdata sets both no_phy_retention and
UFSHCD_QUIRK_BROKEN_LSDBS_CAP, which ufs_qcom_advertise_quirks() copies
into hba->quirks.  In ufshcd_hba_capabilities(), that quirk ignores
MASK_LSDB_SUPPORT and forces hba->lsdb_sup to true.

Unlike SM8550 and SM8650, Nord's UFS controller is MCQ-capable.  If Nord
does not support legacy single-doorbell mode and MCQ is disabled (for
example via ufshcd_core.use_mcq_mode=3D0), forcing hba->lsdb_sup to true
bypasses the check in ufshcd_add_scsi_host() that should return -EINVAL.

If Nord only needs no_phy_retention as described in the commit message,
should this use ufs_qcom_milos_drvdata (or a shared
no_phy_retention-only drvdata) instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223114805.2357=
464-1-ram.dwivedi@oss.qualcomm.com?part=3D1
