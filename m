Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011347;
	b=uoItziRt0bA+mxVuADwJRoeaHYLUyVUPAR9zoxmPJhKIIEi2aUlFjg18DiwAlO6NwnRf
	 cHTZSIUGElAI5UcSxnkLE7mC346UC6kgqhqcYmaxzJ0BJVOyA8DxEtRhWve1kQcc3v6l9
	 AVmNOE5XzdgQeN9+OlYDJfLxzdSJREFLDpZwDFPPRI8D9NmBgTxFdfXnVrD6Wc+KsR9/B
	 2WidMYFOMicxNyZzAYmq3ug07ecBOlNoLwsuZ1UMtQG47ej4HyQEsvz+wr2VpAV8nPl5z
	 f124rMRHvnjZ7t9porhQ+XLKkPdaoYXjvayP/TqVvohnVdeqfanUg34OK2HxGDV17ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p5KgFK+dqXGmW0ePaflKcr6kuoEGpPmFdNDA/Ffubso=;
	b=ab7rI08VIcnOcBI2oaePxno/ZgVdYhLJAS7j6wxoLdWKqP5rXD/eOUzGPbKuC5ioGDhm
	 WlpIWG+ygMe95I7U2V9gR1LQqF1YwT3J6OeDuYjXXQEAugzVzmGdEZ8ELuchUrn7UC7xe
	 tghgIO9Icu7tIkKGXCqB6yHF18cb2VocufnIk5Q/S2uqsFHaXLCjH52El8RVDNBbg+Y2q
	 mNdInZ44cwxlleKV3gmIeb3719od56u0rcX0iDgnNvU9dVf15XBLSxRE/TjY2l3IYNX6N
	 RcjNf36vxGKGyxDlB7pyswgO2aNzz2pYepmFyekh2+mmp9wV1OM2tdgvunZmL2n3OjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="CR/4yb1m";
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A5B606A69B;
	Fri, 11 Dec 2026 17:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A5B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CR/4yb1m
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmHBR6YkRz1XM0nl;
	Fri, 11 Dec 2026 17:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797011335; x=1799603336; bh=p5KgFK+dqXGmW0ePaflKcr6k
	uoEGpPmFdNDA/Ffubso=; b=CR/4yb1mbh+KcbvlNHRQRXxUOlxeBPKMsxnmyfVm
	XbFWU8HIWODbtDIG1rBMMCDY1p1c46ZPt/T5vrjCVhyyBedRv77ltqdXFgCZ4Ve4
	z1s3S2bZAV5BWgkM7L1v6A9PVpVvJad6MnsDBnLufw2sJwt25jc2K66ku3vTtleP
	VM5O1gSk0qep+6+kSVAx05Z/n9cDXbmmVBIj6ry+t5FP4bpqO4u/P8Bd0d40KiKh
	XfY+4Tf6A7ccYKaKBSdf3rJm+CufyecRjq5tOArR2q1pdnDEUkoQhT68/Vt+4BVC
	a0XPAOtyy1fZFNRlMdNYDkrGiFpejVm85cmX/ltPbMdhBg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id t7l2b_rflKTg; Fri, 11 Dec 2026 17:48:55 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmHBF74Xjz1XM30h;
	Fri, 11 Dec 2026 17:48:53 +0000 (UTC)
Message-ID: <e7001140-604f-42e0-91e0-2fd6ee2b06ef@acm.org>
Date: Fri, 11 Dec 2026 09:48:53 -0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 05/15] ufs: core: Add common Hibern8 TX FSM polling
 helper
To: Larisa Grigore <larisa.grigore@oss.nxp.com>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
 Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>, Peter Wang <peter.wang@mediatek.com>,
 Chaotian Jing <chaotian.jing@mediatek.com>,
 Stanley Jhu <chu.stanley@gmail.com>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org,
 imx@lists.linux.dev, devicetree@vger.kernel.org, eballetb@redhat.com
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
 <20261211-b4-ufs-s32n7-v13-5-9c196a0a00a8@oss.nxp.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261211-b4-ufs-s32n7-v13-5-9c196a0a00a8@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 1:41 AM, Larisa Grigore wrote:
> Factor out the common logic used to poll TX_FSM_STATE until the TX lanes
> enter Hibern8 into ufshcd_dme_check_tx_hibern8().
> 
> The HiSilicon and Qualcomm drivers currently implement similar checks
> using the M-PHY TX_FSM_STATE attribute after PHY bring-up. Move this logic
> to a common helper in ufshcd so it can be shared across host controller
> drivers.
> 
> Switch the HiSilicon and Qualcomm drivers to use the new helper and drop
> their local implementations. While at it, normalize the "TX lane failed to
> reach Hibern8" error path to return -ETIMEDOUT instead of the raw
> TX_FSM_STATE value (qcom) or -1 (hisi), so all callers get a proper errno.
> A failed TX_FSM_STATE read that completes with a positive UIC result code
> is reported as -EIO. This is an intentional, harmless change of the
> returned error value; the pass/fail behaviour at the call sites is
> unchanged.
> 
> This also prepares for reusing the same M-PHY specific Hibern8 check in
> a subsequent commit.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
