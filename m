Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864487;
	b=QubeYUK3Dt53J2OUvLDNWNR9wL0BqK8/F/UX8DyflRrpMOya/kiUb6VDhbIev7/AklU/
	 Yn4ThmR08Oo+vDhmEjpPB0P5jXqhgIv8ZpGk5EvsveI7j+ljWlwRsX9CSfcNlgEwtcOcj
	 Q0ImoZq47x7/PKQx7RHKhsm01a5fG44RsYlpJ7XSe01bNOr5mkggYbtSuJM95IXNnJzTZ
	 A7faZLGhV1uLwqQIcmBNhtoNXOSH7Or2loMZEuJ+i+Wc+93TNmvXh1XePd+ILt1tBx54O
	 v9iJQsMzT/Fm3eq07zqL1+BFHSOcwbbyYD0WVRQUNy1xCb9p+VVaazYef7anNciATkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864487;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=qnTdZTt/li7J4s5ENuggiaUEL/JF+SziBPPPeqhm3b0=;
	b=DYdsfmca4mDeeIpQ7XoxJ3yomuoXoRGPbhBnKDHwNGe09yIUYHS6QwE1inRsu9IYY71V
	 V9xrEaN5DUoFhisg1MVqMLz6vgy05M34vmvijXznEFqGSKdxtyZhc1NqnwwrFI+ofPXA/
	 9aAQ/lEcw3T0B6LIad3Gz1GGvPBlBNNKv1LftYXlFMh8VqlGxBqbcavXhVblzGR4wCxnZ
	 vCEJ7uY9T4Qj/1fZyZRn5K2kMk3ZRs3a5MCbc17O7XSM/kDXhT3laTi/d/vks6u0I4A02
	 9z8vzCFuJ8DhE6x76KAXOk9se0Jon/iZOf0d1nIa0UbGM98+Uo5iL+okGnqK56BfuRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESAACFX9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284CB606A31A;
	Mon, 21 Dec 2026 14:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESAACFX9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D916E1F000D9;
	Mon, 21 Dec 2026 14:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864487;
	bh=qnTdZTt/li7J4s5ENuggiaUEL/JF+SziBPPPeqhm3b0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ESAACFX96bvPzLYB/PGiqsdAdW/72hDXuTmcca9x3jJklc67JCOOh66CyMqi1SZD5
	 Q6zaJEBZjxqkfhfUi/5TbfQnJ1WcLrK/nLy2ysUml53EpyhxKGd0tjklQOpLJBe3mI
	 DExJ1/ryTXYj1gKopnX7gMmG8kLjC44gJo+2nBMr0DUGuLjMhU2keKsadypFkyBOkW
	 14c7PvSiDOMkjGCIvBnrFWecsrT6T+S7riA8EwZoq/aZct8z4nkXrjtsQ5YOPUHCj4
	 nJTD3io0inp+msdp4tv4wrr6LJQCSi0jD3aap59lvb2DWBqbgghwxfQGAEBKT4qfek
	 /Q2/FT0fw1H9A==
Date: Mon, 21 Dec 2026 20:17:59 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
	Nitin Rawat <quic_nitirawa@quicinc.com>, Can Guo <quic_cang@quicinc.com>, Vinod Koul <vkoul@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org
Subject: Re: [PATCH] scsi: ufs: qcom: Keep the PHY powered while the link is
 active
Message-ID: <ayk7-wCQI-G0PhvF@debian>
References: <20261203104315.1658784-1-vladimir.zapolskiy@linaro.org>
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
In-Reply-To: <20261203104315.1658784-1-vladimir.zapolskiy@linaro.org>

On Thu, Dec 03, 2026 at 12:43:15PM +0200, Vladimir Zapolskiy wrote:
> Since commit 77d2fa54a945 ("scsi: ufs: qcom : Refactor phy_power_on/off
> calls"), ufs_qcom_setup_clocks() powers the PHY off whenever the host
> clocks are turned off. With the PM levels that keep the link active
> (rpm_lvl and spm_lvl 0 and 2), ufshcd_suspend() turns the clocks off
> after the W-LUN suspended with the link still active, so the link is
> lost. On SM8650 no request completes after the next resume until the
> host is reset, and every access after a runtime suspend stalls for
> 8 to 11 seconds.
> 
> Power the PHY off and on only when the link is not active, as it is
> already done for the device reference clock.
> 
> Fixes: 77d2fa54a945 ("scsi: ufs: qcom : Refactor phy_power_on/off calls")

Cc: stable@vger.kernel.org

> Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
