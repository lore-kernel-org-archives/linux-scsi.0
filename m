Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442069;
	b=GSD31fFGgKj+3Kj8TFzS3JYvYnLrIsV0FzPH1p732QCmokndgnXv7eGZzfPG2LlXqq1x
	 /vX+9y0IN0POweD6fB85lij4vIdTM/4oujqqPN9RQtwMdDKHvwOmK8f8A8p/bhAnw82a/
	 +5Q4G7uV5SWKYHTVIOX3ZopFfd+n+wEVQfadiDF62B2Gf6v8eHY3jqSm/l/TuaYNzhGKe
	 g+FgLfL+Y/BrD12JJBnINkYExweMGtJkv+SMHECXs8aNvPZ/X5JgTiuZTBi8Ucky34Kb1
	 eucBhdt/rTjiHRG4XVdETpBqfF1w6G78rpYbVdngdRhL1X/LeemxKSlHjxeVix3vZFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442069;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9VqsQsRSdB5qKBDK9RERBLdOr7x6l1+autVUSuYcbe8=;
	b=S/fE3MCEhqkpat7G42haOCBP4f/RjCEHM++Vl4AOAxrtkd/NREQJw0AVS8Ort6xikJTR
	 hfS/nZ+MGYDi7h0PAMMaydlbiX3w3D3JFsiuJX1ygucX8bEQJEituYF8VbNnrK7n0DMD8
	 gkAEjahkF0lC7KIDj1vt3luZgWtm9qZ1cNmW9aKAWubzIUFn/hq48SERf5G0qyk3sQMsJ
	 YoofL6rRN2Wlx0q/xeQvY/O06nuvR0z4g8WHfdL2loeNLN673UVXaJ7+jjkxU0uMkP1Kj
	 SZ7MGLyms2XYeKYCrd7modF0W9C+Q3nzPfkPhFvgfwP2U6opBOuHCbg9T5Sl9km0CUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxZpy3jP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F28A606A31D;
	Wed, 16 Dec 2026 17:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxZpy3jP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8607F1F01562;
	Wed, 16 Dec 2026 17:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797442069;
	bh=9VqsQsRSdB5qKBDK9RERBLdOr7x6l1+autVUSuYcbe8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VxZpy3jP2cX/d4Q1l7IEd6oBX+b52bRzl9IGwuvtTv3wlZVh7Wx5KiifCVl5kARGj
	 AkyVg3XThSj+ti//9aIH6rpfHYQ+Fx4eIVQvPW7BoKGgeyUvEKV4sAwMjdB8nZ+UXy
	 QqTzzQ7H85gCwfm0titbkYK6FryPJqpyQicZZQ/bsOoa303VfRNcUg5a2E9svzWvwq
	 BmX/n3sQdyDNkD3PZpH5YrXJ9r+IcjZxr7U7NOl5Nu1qnmzOQphmAEC7p9NaT0pftF
	 /FAuKOsZtTfwnwdYn0E+GGhtXZ4AN+hCLt1TuvfaY07xmg1MDgKak8lvc8gCLDri73
	 bs4J+itotfArA==
Message-ID: <sashiko-outbox-273599@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/7] scsi: ufs: qcom: Unwind resources when ICE
 resume fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, "Abel Vesa" <abelvesa@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Harshal Dev" <harshal.dev@oss.qualcomm.com>, "Eric
 Biggers" <ebiggers@google.com>, "Martin K. Petersen" <mkp@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Ulf Hansson" <ulfh@kernel.org>, "Adrian
 Hunter" <adrian.hunter@intel.com>, "Satya Tangirala" <satyat@google.com>, "James
 E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Avri Altman" <avri.altman@sandisk.com>, "Anjana
 Hari" <anjana.hari@oss.qualcomm.com>, "Shazad Hussain" <shazad.hussain@oss.qualcomm.com>, "Ram
 Kumar Dwivedi" <ram.dwivedi@oss.qualcomm.com>
Cc: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, linux-crypto@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-5-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
 <20261216-qcom_ice_pm_enable-v4-5-2c5ffbbcb1a0@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 17:27:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: ufs: qcom: ufs_qcom_resume() disables lane clocks on
  active link
--

commit aae2f2a6b6fb8c75eee5ba74debe3d621f28d89e
Author: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

scsi: ufs: qcom: Unwind resources when ICE resume fails

This commit disables lane clocks in ufs_qcom_resume() and releases the
runtime PM reference in ufs_qcom_fw_managed_resume() when
ufs_qcom_ice_resume() fails.

> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 6afb8498b8c26..67de6c06f135e 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c
> @@ -859,7 +859,11 @@ static int ufs_qcom_resume(struct ufs_hba *hba, enum=
 ufs_pm_op pm_op)
>  		ufshcd_readl(hba, UFS_MEM_ICE_CFG);
>  	}
> =20
> -	return ufs_qcom_ice_resume(host);
> +	err =3D ufs_qcom_ice_resume(host);
> +	if (err)
> +		ufs_qcom_disable_lane_clks(host);
> +
> +	return err;
>  }

[Severity: Medium]
Can this disable the lane sync clocks while the UniPro link is active?

When suspending at UFS_PM_LVL_0 or UFS_PM_LVL_2, ufs_qcom_suspend() keeps
lane clocks enabled, so ufs_qcom_enable_lane_clks() in ufs_qcom_resume()
is a no-op.  If ufs_qcom_ice_resume() then fails, this turns off clocks
that ufs_qcom_resume() did not acquire.

Because ufs_qcom_setup_clocks() only re-enables lane clocks in Hibern8,
those clocks are not restored for the active link, risking link loss or
controller failure.  Only disabling them when host->is_lane_clks_enabled
was false before ufs_qcom_enable_lane_clks() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-qcom_ice_p=
m_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com?part=3D5
