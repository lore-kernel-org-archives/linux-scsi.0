Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888732;
	b=gecDUkdCfTfbBiY0YPHYxkggtk2MA0KxxviyaP8ZzEJXcVpJmhgsYSs1pChBck+PDuNR
	 nQUjKLlhRkI4xdsBdiUU7Ixx/jbDXcMH/7zvIrxGZEFLB3ubPIQeMrCiDBGqNG49uTTNp
	 kuNTITxSiEqcMz6y3gHR4ZO0n9BkB6z60qLrTslcgszh/GC0RkcRT+CvyJc7cRVpUbDG5
	 kDC3KNYscQ/wKFkJaFEt+y05FYAZs+onsf4fyuoIrnesnPp3xyjC9Qc9h4yeolP5HtZVz
	 4G0b8z3vKuu1Z8jOerIMB2TMOywEsfD4/Zm3JXAx8PyH2T6sG9I1Vk5Ae1Sei7q+TqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888732;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=l5FJ42NvsdGQhfrjkUAiRB4c/T0ViDXmFw0opbx/c5E=;
	b=BT238dEiyZs9g4UX0KCiobx8bZj0aCM931MXdjB4PTKmrde9b16+lhojNZQB7gRuuRJk
	 8WKhK0yL38/6ZzVk6xJek7SlyODRjkEiUgoOWd0SaiZXmJroo0u6PpGU2QvTXFLO7f4hH
	 m4Dkq30gBAHbXf103nn8W8H9OhEc/giAImLS3TXUX/H4nvaxlKjRAaR3Mp2Ilo8xl8I4/
	 YQYlqkPmO62EGrs3mOpqsKVvWi1n40DQ4QSAU0eQsxT+N3XjoA/aKxaOLTM7V8pAv5BcX
	 koFy7XNCG9f3+v9ZQlRhSHEoYqEVA0ZzjgvLqa+OqZYDRqCv5YPns0ZqsUO/1H0IDbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wj3M8wYQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4CA606A31A;
	Mon, 21 Dec 2026 21:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wj3M8wYQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FC5D1F000D9;
	Mon, 21 Dec 2026 21:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888732;
	bh=l5FJ42NvsdGQhfrjkUAiRB4c/T0ViDXmFw0opbx/c5E=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=Wj3M8wYQXk0A9aW40CedYoN/PPjPXag5xFtvl7OU5W+tOSJZrstSdbQvaV/MbxIO4
	 ZFQY3vg6iT88O7mkXuRzRgqOr74t4IdR7JXC6Qs7vqOi54p0OLXQHefIUmCjVygD2y
	 jbBU2L+2GX9K22HHISkKqbcoqeAEntkc2L50i71RZr0pZzFMJTnYkXaxKA078vhhS0
	 40NElvFSEowvt4iW4CfCxp/9wYU34k50vPklIHpuM6cmZAKnUQvmxtEUoXXlvFF1xR
	 2E5UdVfAQWRjxtP9wpfKeBGYMbAIskXjV8lAxQAUOagU7ijRatQLSLwNujAwmHpT2H
	 2khOKaUknYnnA==
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  Bart Van Assche <bvanassche@acm.org>,  Nitin Rawat
 <quic_nitirawa@quicinc.com>,  Can Guo <quic_cang@quicinc.com>,  Vinod Koul
 <vkoul@kernel.org>,  linux-arm-msm@vger.kernel.org,
  linux-scsi@vger.kernel.org
Subject: Re: [PATCH] scsi: ufs: qcom: Keep the PHY powered while the link is
 active
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261203104315.1658784-1-vladimir.zapolskiy@linaro.org>
Message-ID: <yq1ecbaz5f7.fsf@mail.kernel.org>
References: <20261203104315.1658784-1-vladimir.zapolskiy@linaro.org>
Date: Mon, 21 Dec 2026 16:32:11 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Vladimir,

> Since commit 77d2fa54a945 ("scsi: ufs: qcom : Refactor
> phy_power_on/off calls"), ufs_qcom_setup_clocks() powers the PHY off
> whenever the host clocks are turned off. With the PM levels that keep
> the link active (rpm_lvl and spm_lvl 0 and 2), ufshcd_suspend() turns
> the clocks off after the W-LUN suspended with the link still active,
> so the link is lost. On SM8650 no request completes after the next
> resume until the host is reset, and every access after a runtime
> suspend stalls for 8 to 11 seconds.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
