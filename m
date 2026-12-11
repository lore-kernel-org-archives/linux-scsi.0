Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011381;
	b=fbWJ6DZWDauJzuuwYZkIpkSlkrg+nOjla/h2mBKq34NDWyUV5we7J7a1M1MjhR25L77q
	 nQmj+NlywrSANmo5TlG2VJm3CgXAof46U79I19O4JwfoSv3AfJaE96pxDb9tF6wfqU8Lk
	 XJaIc3qDenwzmXum7yjd31+UW2GSUcnbEMiC+5kog5B2O9UBpeyFt8BZDSlpHLCEKinWB
	 UibplqjGlU95DlC3wZEan/1uLNtvDWUYwI2boH578gpPeIiDPLEggc9A4/KO64TSVxnzf
	 VRaDsrdxFIbzb5e17/emhJMvYWSp+GViuOY4eMqwIUSTwiy4+r1n6K3rAR8FZo/KTdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nhKWeWqxiq1e2oiONvMqAv4mBCBtB3ACfOUOYjMw4t0=;
	b=bZJSJWzzNFh2WAPFbHkyY39fhXnIudx/m491q5wh0dPV3yu2cqLSyYft0TPcwY//58NP
	 CW8QBCqgNcYSBIeVLa3evI5obZHIprblv7UI0W1Q5p9vHclHmUbSeRt0HOV1VYwbmR16C
	 yNG9UBpgyplC2u4SGdsutvHUOEiZjDR71vNlMiOo1Qq6ynRU+CvzuqVt03Oeibb4kqGAM
	 GkkQm+9C91eIyU67B1eI/T+7iTH+1oJ0ddAnJsJUiew2QNeQPowFpFwkDmZxg9oEmG2Yx
	 SgaldHzzEGdkGCsV/gN8fr4YRF3BW0faMNCxV4vHJw8/UlEmc+2F8UZ9NXpUKealIxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yG5+vZ4j;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADA4606A31D;
	Fri, 11 Dec 2026 17:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yG5+vZ4j
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jmHC82x98zlfftS;
	Fri, 11 Dec 2026 17:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797011374; x=1799603375; bh=nhKWeWqxiq1e2oiONvMqAv4m
	BCBtB3ACfOUOYjMw4t0=; b=yG5+vZ4jesZNcfs4RTeu8mb5Hy0IO/L1u9ebgINI
	cXTVgiyMYskcBrm8xeY/tIiYFcTGkxv6Q0YSE9fRfjyZbJ/eEWClZ+FZ6uwlDI0N
	NReaniGflPM4G8wG2UdVlOOhr8MVW6ye9wmqqy17vp+6YKVZ52m5R5FkiE3+bU4t
	vcvBY1xqiCAC3BcKQcWqrxyEs7LzwMTXc2AZWRer1Uw3pHlIOGCSdt+5ypnznPxC
	BRXgus4gJUKopuqgFwrsRmc2/sfr9UJj+hAhnghJw21rYJDRSHVfcOmzBp3scNCv
	Nx7MbZAmoIsQNq28smbYDmlR8IE7Ea2S+5NydvlPrlbDkg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id O0UyHI3YL2jA; Fri, 11 Dec 2026 17:49:34 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jmHC02ZZtzlfvq2;
	Fri, 11 Dec 2026 17:49:32 +0000 (UTC)
Message-ID: <f5bbdaab-727d-4dda-b301-8c334cd4bed9@acm.org>
Date: Fri, 11 Dec 2026 09:49:31 -0800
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
Subject: Re: [PATCH v13 08/15] ufs: dwc: Sort CBCRCTRL and CBREFCLKCTRL2 by
 offset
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
 imx@lists.linux.dev, devicetree@vger.kernel.org, eballetb@redhat.com,
 Frank Li <Frank.Li@nxp.com>
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
 <20261211-b4-ufs-s32n7-v13-8-9c196a0a00a8@oss.nxp.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261211-b4-ufs-s32n7-v13-8-9c196a0a00a8@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 1:41 AM, Larisa Grigore wrote:
> The RMMI attribute defines in ufshcd-dwc.h are otherwise listed in
> ascending register-offset order, but CBREFCLKCTRL2 (0x8132) and
> CBCRCTRL (0x811F) were placed at the top out of order. Move them down
> into their sorted position next to the other CBCREG* attributes.
> 
> Pure cleanup, no functional change.

Reviewed-by: Bart Van Assche <bvanassche@acm.org>

