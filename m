Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442319;
	b=1Hzy3ZtkSoS882eRvf8hkepMGFDTCE3Q0hXkRE0F7UwK8VhlSA5fc1GT9DeDOawmWsnn
	 N+Y0yAI/imik6L0EoC6jT1bSMir79/12zJ0k5WVgQY6QVwY9FLS8y9m2VZ5VpzhzL/1Gy
	 VRz126rJslwIxZuL1bVAVp8a59c/U6/JRZ1VGYrbGyzrUcjz9Adv76smZ7w6hnzMr6Qq2
	 GjSShtLnwsZ3CDwNu0cibSNjnBewk0syNBF4B1MxARBROkbewmJmaVRNHI95P3JbfAwYR
	 z157i55fBpN2LxjbI+VcdD8QhnyPqJ6suZGChyuY9FAfa7DdhJvXOZXhE9c1JodBmcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s9j3HD357FdikL0W0QNmssQWNArhigYcg7pleUzCA18=;
	b=ls7QaEcvtG0ENAxLTpdwLP6xF/6OSUlTHsrkILDwnelVNLuLSUj9fYTyyPhAKYTibOVS
	 nYDCsnLV6w7wWq+0LGe+767w61JHbXZX60GF/pVaJfvb3Ut87hxC5LKk98UmIsTbQayZY
	 L4ZlluLCzY7uJQJ7utdS4OZ3rWkeC+g4zFqpbZTlBKGaoq+aQXDPx6rDBDqHwUU4qmQnB
	 lLbWq/ldzPvRCi0ZU82MPt7jhmZVAMCOxwQ5EjBTnKkVSRIyEAGCIUfMTHxzPsnmmQbbv
	 QH2Bm+j0tsEV1869r0fyCwAtUWEVF0WiCnKD4JQU0nDEmJUbSrb1A/oDyrFgUedkYrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cl2JmMkB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1027606A326;
	Wed, 16 Dec 2026 17:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cl2JmMkB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A89B21F01562;
	Wed, 16 Dec 2026 17:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797442319;
	bh=s9j3HD357FdikL0W0QNmssQWNArhigYcg7pleUzCA18=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cl2JmMkBT/nuTYPdsv8bMpzpMd1GyjFS3F0bxJ8Udke5r1Y/Ea3S+L01xgoEv1+/B
	 SteHy0r9WR5v5Z8f7bmtkjQg6TrHG5XL/zZcHpUCmcM0hEpfmPdI7kyKH0irWdDb0X
	 gdVLYcCZOQEJPO75IVXARAf6XUZ75h01r4vXpZb+DfSzKXRToRqMAwdr2lCgZoJTQo
	 OhUqg+0Pwrr92FyyVLEt9yD6kO07lrnPfQDvWEseMCM0FUMW+dISNvENNjRgLMzY27
	 a9Jc3/cFdHBXKx4kM1N2648ZucfhT/Os1HeuuNEN6opYW6Zm02w+jr1Aoe2PtLTFBY
	 FmwSy8RqktGAw==
Message-ID: <sashiko-outbox-273600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/7] soc: qcom: ice: Fix error path on resume
 failures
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
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-3-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
 <20261216-qcom_ice_pm_enable-v4-3-2c5ffbbcb1a0@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 17:31:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soc: qcom: ice: qcom_ice_resume() races with
  qcom_ice_evict_key() on rollback
- [Medium] soc: qcom: ice: unclocked MMIO in qcom_ice_enable() after
  resume BIST failure
--

commit 02edf7b1bdfe3275f724a2bbf4b27313d75e1f45
Author: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

soc: qcom: ice: Fix error path on resume failures

This commit disables the ICE clocks and clears ice->hwkm_init_complete in
qcom_ice_resume() when qcom_ice_wait_bist_status() returns an error.

> diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
> index 50211e428a0b3..d2e1dd88219cd 100644
> --- a/drivers/soc/qcom/ice.c
> +++ b/drivers/soc/qcom/ice.c
> @@ -334,7 +334,15 @@ int qcom_ice_resume(struct qcom_ice *ice)
>  		return err;
>  	}
>  	qcom_ice_hwkm_init(ice);
> -	return qcom_ice_wait_bist_status(ice);
> +
> +	err =3D qcom_ice_wait_bist_status(ice);
> +	if (err) {
> +		ice->hwkm_init_complete =3D false;
> +		clk_disable_unprepare(ice->iface_clk);
> +		clk_disable_unprepare(ice->core_clk);
> +	}

[Severity: Medium]
Can this error path race with a concurrent qcom_ice_evict_key() and gate
the ICE clocks underneath an active SCM key invalidation?

qcom_ice_hwkm_init() sets ice->hwkm_init_complete =3D true before
qcom_ice_wait_bist_status() polls for up to 5 ms, and struct qcom_ice has
no lock protecting hwkm_init_complete or the clock state.

On ufs-qcom, ufs_qcom_ice_init() sets profile->dev to hba->dev, while
qcom_ice_resume() runs under the child ufs_device_wlun in
ufshcd_wl_runtime_resume().  blk_crypto_evict_key() only resumes hba->dev,
so it does not serialize against qcom_ice_resume():

CPU0                                CPU1
----                                ----
ufshcd_wl_runtime_resume()
  ...
  qcom_ice_resume()
    qcom_ice_hwkm_init()
      ice->hwkm_init_complete =3D true
    qcom_ice_wait_bist_status()
                                    blk_crypto_evict_key()
                                      ...
                                      qcom_ice_evict_key()
                                        if (ice->hwkm_init_complete)
                                          translate_hwkm_slot()
                                        qcom_scm_ice_invalidate_key()
    /* BIST timeout */
    ice->hwkm_init_complete =3D false
    clk_disable_unprepare(...)      <-- clocks gated during SCM call

This is a data race on ice->hwkm_init_complete, and turning off iface_clk
and core_clk during qcom_scm_ice_invalidate_key() can cause an SCM
failure, wrong-slot eviction, or an unclocked hardware access/SError.

[Severity: Medium]
Does disabling iface_clk and core_clk here leave qcom_ice_enable() doing
unclocked MMIO during UFS error recovery?

After a failed UFS resume, ufshcd_err_handling_prepare() calls
ufshcd_vops_resume() -> qcom_ice_resume() and ignores its return value.
On a BIST timeout, the clocks are now disabled before ufshcd_err_handler()
runs ufshcd_reset_and_restore() -> ufs_qcom_hce_enable_notify().

ufs_qcom_hce_enable_notify() then calls qcom_ice_enable(), which accesses
QCOM_ICE_REG_ADVANCED_CONTROL and other ICE registers without re-enabling
the clocks.  On Qualcomm SoCs this can cause an unrecoverable NOC bus hang
or SError.

If host reset and restore does complete, ufshcd_recover_pm_error() marks
the WLUN RPM_ACTIVE and a later qcom_ice_suspend() underflows the core_clk
and iface_clk enable/prepare counts (later guarded by commit "soc: qcom:
ice: Add runtime PM support", though qcom_ice_enable() stays unclocked).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-qcom_ice_p=
m_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com?part=3D3
