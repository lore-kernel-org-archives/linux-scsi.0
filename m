Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258708;
	b=1DmT3vkcyRxHi9YhqxSVO8wiVwjbvEv+KwAxINhMgH2tw7FPPfZ0n3EwrgmIsKHgvIRB
	 J4AAQwMl+a3T9havZd75IB7Oql9DcuP+vc/cCHbbHB2npeGIg33PXmXf74PgPpBaqhGAq
	 /tlJXQyrem8F6jQnE/Xum/IIwcLSxTn0n0QKkN2xv1XDCzC8nGm8I8X8Mxb+HP1UKUq12
	 4zY3u5cVPChE3PtHrAEaidCXrTeP8I60Qi9uMrk0uh/Q55VX2Ce7ziEdQpr4ToSz3Ro2m
	 6/qv3AkU6UkysxXyc4VUuxjCeP/oNxRFX5U0ihKMSDllBUxA6qsUjMUHppx3J4BTaMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258708;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wferl6CNEKmXc0uG5RV3fnWLOyvnkXAw1oKO2w8j5CE=;
	b=u3zmg5OeInOMdyNgo/HPE+UVnNSvoj9l+yNI0UIbdPu/w4vJ9zuM1a10TIRadKUoU3R/
	 ePqwBVilhGhZGVeLGLkpnkQ/bPSmeuavdeXDFpbK0OZ0c1crRUG5LWVTh3ZjNbnEZMvKA
	 eHg3ZUg7R7z9mMOOnpJ/o8q2aHDLHGnbfO97wUI/IFg5Jc0CCD81jh9Xrxzn+FLfLpD+Q
	 hETR7sygF3scYGKKk1/yY1IcL8ctIYwO9OLYedD3t3Xq8xkr2k8Ydg0xmRBrxchdt5BcD
	 LODgVqxcvqMLDiSWwOVsNQvhui7k97zJeq5K+Eh0C3ReXH/qWHBQoNuSVh7G4AIWx+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hg3Wf2P3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E64606A333;
	Thu,  3 Dec 2026 00:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hg3Wf2P3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AF4C1F000C1;
	Thu,  3 Dec 2026 00:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796258708;
	bh=Wferl6CNEKmXc0uG5RV3fnWLOyvnkXAw1oKO2w8j5CE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hg3Wf2P32ZpBf9V1+PM30oLc0o8nDWlTkSDRBTPFQzVS/OT1cJiyh8UJy0OugjskK
	 PNbi3pbJdA34IypllLXPiW1m4RIN2+ZVxnX8kof1ab2WTKt79NlZyEZbf8XssSEQVf
	 UKSb+oz0iClrfro7t0JCZvasE28CuMNnNfKvhJ/JUh3kmonMbJDyLDb+HiTJv+nu2o
	 Di7radT2yZM9oaU30/645eNUrnsuHIqXUU8PjsmGjAxSxCX3ACvKO7FttSFou8AkWp
	 aY2OsOdhtfdlmhQm5L60vgcYvWzwzqefAbAiUyTM4oYIFYRkYIP+aAqcFvaelRbD+d
	 Ed/jWhFLpO/6w==
Date: Wed, 2 Dec 2026 18:45:05 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, "Martin K. Petersen" <mkp@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	Ziqi Chen <ziqi.chen@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/3] scsi: ufs: ufs-qcom: Add specified gear support
 for multi gear scaling
Message-ID: <axC7fPvJZcFSXmg-@zenbook>
References: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
 <20261202-b4-ufs-qcom-multi-gear-scaling-v2-1-e2fe4cbce19d@oss.qualcomm.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-1-e2fe4cbce19d@oss.qualcomm.com>

On Wed, Dec 02, 2026 at 01:44:58PM +0530, Giri Prasad Goriparthi wrote:
> The UFS clock frequency and gear speed do not necessarily have a strict
> one-to-one correspondence on all platforms. Introduce a device tree
> based configuration interface that allows specifying the HS gear
> speed for each supported operating frequency via the "opp-level"
> property in the OPP table. When this property is not configured, the
> driver falls back to the default frequency-to-gear mapping table.
> 
> Signed-off-by: Ziqi Chen <ziqi.chen@oss.qualcomm.com>

s-o-b chain doesn't match authorship.

Regards,
Bjorn

> Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
> Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
> ---
>  drivers/ufs/host/ufs-qcom.c | 24 ++++++++++++++++++++++--
>  1 file changed, 22 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 6afb8498b8c2..cc6380ebb145 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c
> @@ -2506,7 +2506,7 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
>  	bool found = false;
>  
>  	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
> -	if (IS_ERR(opp)) {
> +	if (IS_ERR_OR_NULL(opp)) {
>  		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
>  		return 0;
>  	}
> @@ -2535,12 +2535,32 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
>  
>  static u32 ufs_qcom_freq_to_gear_speed(struct ufs_hba *hba, unsigned long freq)
>  {
> -	u32 gear = UFS_HS_DONT_CHANGE;
>  	unsigned long unipro_freq;
> +	struct dev_pm_opp *opp;
> +	u32 gear = UFS_HS_DONT_CHANGE;
>  
>  	if (!hba->use_pm_opp)
>  		return gear;
>  
> +	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
> +	if (IS_ERR_OR_NULL(opp)) {
> +		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
> +		return gear;
> +	}
> +
> +	/* Get HS gear speed from 'opp-level' */
> +	gear = dev_pm_opp_get_level(opp);
> +	dev_pm_opp_put(opp);
> +
> +	/*
> +	 * If opp-level is not configured in DT or the specified gear exceeds
> +	 * the max supported gear, fall back to the frequency-to-gear table.
> +	 */
> +	if (gear != OPP_LEVEL_UNSET && gear <= hba->max_pwr_info.info.gear_rx)
> +		return gear;
> +
> +	gear = UFS_HS_DONT_CHANGE;
> +
>  	unipro_freq = ufs_qcom_opp_freq_to_clk_freq(hba, freq, "core_clk_unipro");
>  	switch (unipro_freq) {
>  	case 403000000:
> 
> -- 
> 2.43.0
> 
