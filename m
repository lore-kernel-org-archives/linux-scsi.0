Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792527;
	b=5avInvJolIICHbDSo2illXlqEEsUUZOW0ymDzUDCGcA9ZNJyZ68ciK8tk1jqMrz8YtFv
	 FU/T9zSwWQX8AHmRh+WfTMn3FkfD7d4fwmpU/ZCtkCmtActP9eO4+w6v2JtZVGDjRCwn4
	 wJfI2FMWXP+95wXrLRSQFK9XRNxzDr+jGF3bo25FfZj24/o5uEqe9Sr2kC6kmM1tHvAHr
	 kxVrD2TAZqcIiIH5cdcyVUsiJ44EtIk2QA5r5Hk9/FzB9Nqz38CJ99BYrBFr3kgiLlEw8
	 nHCO1fQMyhv52ztpSurVRfXWYiJ8l7ONAUYtiZtDdAIWrwEbhIlV11uEaoHOWha3qUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792527;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=92Gjf1RBj1oMRH1MeOGPABM2daWeB7pfydPXPMq+3rY=;
	b=hNbRi02ukgNumCadDtVxJGbOGM9APO+vexj5Gk8G2xXWw/QMbrfQl6vVBiPgrUFXzRN+
	 wAmQWYHS4NjOQ1qnyhUo4kBDAdICKdFT/ghrZNdShGBC6Bd7Rr1VsScChmd3SjZN+wg87
	 +OiqgSYO3Rc4/tjVESOHVrxAdDmhxtaBA5AX4GZBMP7E2Aga2aGkMqgSdrMyW4J80zA/z
	 7NNhoA859oY5m5Uc6TkP5Bi0v0CeKSQQXdYGlNb3OdtOciwAfHdaCVOyeFSFMU3P72yym
	 dt79Mt0H7TkZ6hIH4PG9BPSw9y+bQV2wLM04Dn85+ZMVZezpYX27IP2EWL/Qau1qLdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsS9w6Lc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09460606A31A;
	Sun, 20 Dec 2026 18:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsS9w6Lc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 132A11F000DB;
	Sun, 20 Dec 2026 18:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797792526;
	bh=92Gjf1RBj1oMRH1MeOGPABM2daWeB7pfydPXPMq+3rY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AsS9w6LcvyYcfMZYC6xXiVAVkmcyE17sZcpOlGMYcGq8BDRViQ/av1GrP0JXvCuYz
	 pDBTMFXtaTQDYTsMCgXPZcFaiHhqIhIbRASglrOM1RrpOFqBXg4Q4zV1QRiH9ObWqP
	 hbtU1hbM1hzUCtQjEQBQiznEQSnJFuL707eMp4buCvYgJF8fK3V9rW2/LEGo5CWn/T
	 cuiQO6dMpByFXdN6goVJj+9Vdm9l/yl0J7ZGf2X9Dn4hlj9JGsp+y2rT06cLto55pC
	 FRhiKbc22qtz21HlW55MJCrSxb+h86RZZkburZsSabVYKM2mcGxtkpqACDPiRCHrqP
	 +2K4wPhGjXT0w==
Date: Sun, 20 Dec 2026 19:48:44 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, linux-arm-msm@vger.kernel.org, 
	linux-scsi@vger.kernel.org, "Martin K. Petersen" <mkp@kernel.org>, 
	Rob Herring <robh@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Subject: Re: [PATCH v3] scsi: ufs: qcom,sc7180-ufshc: dt-bindings: Document
 the Camano UFS Controller
Message-ID: <20261220-swinging-ultramarine-anaconda-9bc0fe@quoll>
References: <20261218-camano-ufs-v3-1-cdd219ce26e8@inferno0230.in>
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
In-Reply-To: <20261218-camano-ufs-v3-1-cdd219ce26e8@inferno0230.in>


On Fri, 18 Dec 2026 07:34:21 +0000, Aditya Choudhury wrote:
> Document the UFS Controller on the Camano SoC. It is compatible with the
> one on Milos: it has the same clocks, resets and interconnects, and like
> on Milos the UFS PHY loses its state over system suspend, so the
> controller and device have to be powered down. Use the Milos compatible
> as fallback.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
> Document the UFS controller on the Qualcomm Camano SoC (e.g. SM7550).
> It is compatible with the one on Milos, so it uses qcom,milos-ufshc
> as fallback and needs no driver change.
> 
> Tested on the OnePlus Nord CE 4.
> ---
> Changes in v3:
> - Drop "jedec,ufs-2.0" from the compatible list (Krzysztof)
> - Link to v2: https://patch.msgid.link/20261216-camano-ufs-v2-1-f9376ff2b02e@inferno0230.in
> 
> Changes in v2:
> - Use qcom,milos-ufshc as fallback and drop the driver patch, the
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




