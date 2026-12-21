Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869823;
	b=hXxwZyhbxVpyfnxxlO3ecMTh9HSzG4H4E0/3MvHKfZtr5ly+lLXbYW+gijrzNYOXtYdE
	 4EBZANJj1A5Vm6RTCAO5/sGtoCgSfRCugCCvdnUrIBVZoswzHN7rEyvHnz8EkOoBPuhae
	 EH8Ljtpj4LphN90NH8Y0+7U+r5Vbji7oZBasL4jdTtsIhF4YZ9/ybRKgdssN3fyrVB8Rj
	 QqgiGOqnL7D/Xlvf3C5YD7OmxzB56hxh+D9SeAcOt+ZVU1ds1Q77eE7n6RkfkyyYISCAp
	 d2NpwpAWEusz7SU+F2xsVHMkVJNBeIuej1Hu3zzZEUC3J0fbYsDYwBARhhhhs55QA6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869823;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+0W1ULkI4hRuzIc1KbqCQ7UeuOo5SXGZrvnLZ6cxMnM=;
	b=taGMeYE6R0tFoef02VaIEhVSSLM2Asc2iLSla/QR1qHsfPg6elUfpzRAWLBwNKcu+4hx
	 AcN+XMWl5p27H0T2j9/kgTxC9Wohrd57qAMw6RBIs2aPbp7cVxWxL/bT27V4EhBLyqoVJ
	 K7mQqsq9t8Pu4yijKqIezrXlJb5qcLCmSalo6owEbbsH2oBoBVIBZ+bF84n+c+5JNol4c
	 gi/HyDtVFJIwCvSOMQa70L3Nj7obk8QNy99jFo7rv1GLRCV7nzoUUhtI4AIVUXybC00WZ
	 lyA4Ohda1KmMNTfC4xL5DhjLiYcbFIux5BXwnvEIvbe+vByU05HCtGDjM5xq4ljH56w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crFan7aF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F17F606A31A;
	Mon, 21 Dec 2026 16:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crFan7aF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D58E1F000DA;
	Mon, 21 Dec 2026 16:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869823;
	bh=+0W1ULkI4hRuzIc1KbqCQ7UeuOo5SXGZrvnLZ6cxMnM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=crFan7aFH81a4Ggg6fIn2Izdz8Bzf7b0UkM5YWo8Phk595DTmGqTU/whABmcuxTBB
	 UpznqH//wtwtcNojcjB53b684JljCAkDcjGC1ag4CrZiM0dnlUth9PX5RrzsCQjgyX
	 /4/twXtTyWkD/LY+uIFkZTEcmlxZnrzSKPQR+1AdEtTUuC1GFxJgoCdOVqtJc/rNR2
	 3lmAxFT+4hcyS6cBoIEogqf6TzXTjmGtpBd0z2zenDkuPzSV/Ks+/0jtUuztauTOXx
	 uuZdD3eompLTVV0fKcFaQkfXm4jUPxnW39asPp3wpH5YISQX5E3kMr+w3vCr7JWxgo
	 DxGtWPJly8F2w==
Date: Mon, 21 Dec 2026 21:46:53 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Cc: "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	Ziqi Chen <ziqi.chen@oss.qualcomm.com>
Subject: Re: [PATCH v3 1/3] scsi: ufs: ufs-qcom: Add specified gear support
 for multi gear scaling
Message-ID: <aylPABFq3odoEgmT@debian>
References: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
 <20261209-b4-ufs-qcom-multi-gear-scaling-v3-1-8811e1b91326@oss.qualcomm.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-1-8811e1b91326@oss.qualcomm.com>

On Wed, Dec 09, 2026 at 12:33:43PM +0530, Giri Prasad Goriparthi wrote:
> From: Ziqi Chen <ziqi.chen@oss.qualcomm.com>
> 
> The UFS clock frequency and gear speed do not necessarily have a strict
> one-to-one correspondence on all platforms. Introduce a device tree
> based configuration interface that allows specifying the HS gear
> speed for each supported operating frequency via the "opp-level"
> property in the OPP table. When this property is not configured, the
> driver falls back to the default frequency-to-gear mapping table.
> 
> Signed-off-by: Ziqi Chen <ziqi.chen@oss.qualcomm.com>
> Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
> Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>

Just a minor comment below. With that fixed,

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

> ---
>  drivers/ufs/host/ufs-qcom.c | 22 +++++++++++++++++++++-
>  1 file changed, 21 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 6afb8498b8c2..472cc4e63932 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c
> @@ -2506,7 +2506,7 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
>  	bool found = false;
>  
>  	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
> -	if (IS_ERR(opp)) {
> +	if (IS_ERR_OR_NULL(opp)) {

Spurious change?

- Mani

-- 
மணிவண்ணன் சதாசிவம்
