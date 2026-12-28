Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444436;
	b=BRUmY+mwM3q6hj+QEod5watsoiNxuxPxvUxGl8l9tpwvpcdpR3qkOp3TFOyHas8StXAS
	 FEgMkbvnWQOIXUs52msWG9t/Pt9EjkNl3XZmfeRf929BLrgr/HnMR7MhmuJrWviiNGkBu
	 8Al53ABQBTanbgSZhJcBy3IBYsz02axthjAYFX9lLR7wGzKiIX6obAnM3Rt1DMDlewzIb
	 7ix0r+NIRmo12glqdJ2WnKSnVN8OQfmhWML/ZkwEGsdGg6pdd/qn9bgeo+bM3ZKXxmQpL
	 Q9ogoF8Fcz1op1vX8e+AmllRNbiIWDyQZbhXoWIIv1JXcUucMGH787BO4QItm2QCyAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444436;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=+fYhUo5VX6Rr8dKVOPyCD2eA17BCL62h7gAo312D7X0=;
	b=FeBcrztS5zjYU46TwVVwjqbGTzyZhV4JzPWRjlH4rZ+2CM1cZKPdw2DTkeMxgywT/zbL
	 CNnMKnHnaxWqjxyU3VBuap0ClnSq2A4PdnwCo+LtRzM4n+RmLKCVfiilroai4GjhpSTBd
	 DMm4Aqgi4Rcn11xBS6EZN0U7fe/WcijQ/4Ujvr52229PmHIPrFJeFy32liWNWvuiHwSEF
	 gJ64kux7zKmMk9excFs8krrnMZ3RsW2ZA/sjSeMaSc5RCpRkDXeyShwt9hzHo7CeAim5u
	 u4CpirHDcmcP+cqjK9SjiS3m2IebvgDMhzSscCUrHaXY1fD2ljPjpEB+AnpoM16/ftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8vk9pPi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC106606A31F;
	Mon, 28 Dec 2026 07:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8vk9pPi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BCFE1F000D9;
	Mon, 28 Dec 2026 07:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444436;
	bh=+fYhUo5VX6Rr8dKVOPyCD2eA17BCL62h7gAo312D7X0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=c8vk9pPiKwhm+ka1r0NTJxaBP5Iy7PVaiBvl2hbVbQk5vZbdjxAQpJXP29MSIwoMT
	 belymhbhnIbVN5ZKvWaRRBghJxbxOjZcdq6/j76GCOIFoCh/P8PsBk6mOuxAqCvy/P
	 RfWkPC82HLKXd0dtSEeQ21EbbCPH0jhyBTUFqGaRBxxMOr+OmBB2D817b5IkFkV9iI
	 Jb14lvoQ6h9shyYtkVqkOo+cRwKBkgCTznvMBeTennP3wHYeMCgmoSBfG1l687+AzD
	 jndD1He05wnj4WT+hvWkMn5h3JAdGO2xqv5VxMSkDEpLn/mhCsSxVujg2mhDbhS8mu
	 KMgoqxc5gqqqg==
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 02/15] scsi: ufs: dt-bindings: add google,lga-ufs
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, google-soc@lists.linux.dev, 
 linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261226-blazer-ufs-v1-2-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-2-b40144510d55@linaro.org>
Date: Mon, 28 Dec 2026 08:53:50 +0100
Message-Id: <179844443077.57310.15160838244860430112.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-26 08:19 +0000, André Draszik wrote:
> Add the devicetree binding schema for the Google Tensor G5 (Laguna)
> Universal Flash Storage (UFS) host controller, a Synopsys DesignWare
> UFS 4.0 host controller integrated behind a Google wrapper.
> 
> As in the amd,versal2-ufs and starfive,jhb100-ufs bindings for other SoC
> integrations of the DesignWare UFS IP, no generic Synopsys fallback
> compatible is added.
> 
> The controller does not implement MSI-based ESI. Instead, it routes 16
> dedicated interrupt lines directly from MCQ interrupt aggregation groups
> 0 through 15 to the GIC in addition to the main UFSHCI interrupt.
> 
> The Synopsys DesignWare M-PHY has no register block of its own: its
> control bits live in the wrapper, its firmware SRAM is a separate
> region, and its internal registers are only reachable through the host
> controller's UniPro DME interface. Describe its reset, firmware SRAM,
> and supplies directly in the host controller node rather than in a
> separate PHY node.
> 
> Signed-off-by: André Draszik <andre.draszik@linaro.org>

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
