Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011326;
	b=0R2H31qmPqpgLZYX6H3cv4MApVgYDfvNFGd2wY3lgxGXufs+NATQ+EcBltP/RVKkmIMk
	 TGdEdF6zqBlY7nFWmM5wxp4ox3LOMcIqTjSvNQahxas+bgd3iwefJ/uSjVPBsFn7VuDGY
	 xTTRcEABEkOo7m0SiOr98/I9f5quA7/WXYrmcD0MEeMRx1aZDSp9IDZtHBhd6eJpZ4i8E
	 8aKgjY0xlzJ7YY50OvjqwBUTeeqaiaGkHHSldvRpp5/IZqs3duXGDcbUm8I8m5Ng7P4e3
	 uQCqb8svAP2XpLGkVrfsqUoMNTjNNDqKiVtItBEaUtf0YZOSg6IP9FmyZMg3DWrbvuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vT0M6zJi8tUlrRq8j7aVochFeK5vb4kGtp0wM+KkTqU=;
	b=5M+Mw3C928A4Vtu+eVxub35qrqpDO5GiW5YLNDY5iCPwZDBRBonrwIaSgeYgylFxPFpj
	 A8kpcznOL85xYo9UxQI5PUCes5gKjhiLRaJ4rc61EVet0RE/S7IDw8x/xp9btVUod1aOc
	 n3wEWPrvD+TUDrvpP4MMPp7pruYKFaIdTk6RlVSv8kR7wXrB7mf7bVBOB4vrgAlpsRQrm
	 g4tUoSxaFxag9hy3darlf37HbaotVPGHrUxAIG9hlSUYuKrfrVd4Io+4NDR8aEDOwsgXl
	 CvafwqmWq+rlcEQLmyI3iPvg4ujX460n7KuZfamqyXJRdF0vxwnTFOQwMm+FXcLRJcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ijC3ruVU;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFC8606A68B;
	Fri, 11 Dec 2026 17:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBFC8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ijC3ruVU
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jmHB45vGyzlqdrB;
	Fri, 11 Dec 2026 17:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797011318; x=1799603319; bh=vT0M6zJi8tUlrRq8j7aVochF
	eK5vb4kGtp0wM+KkTqU=; b=ijC3ruVUscTvig1Sqte3tf1ioOFQ1uUuUYhvtKYN
	tv+7B2bqA9yacWYRARz1p+8c3AbxEzGJHFKoZYBj379y7r37pl0bXtMM98xjT0Ci
	Q7dxYFQVLntlOo1Dnrf12/pPuObO/7h5UzLwxCszCdfIH/kggloAHvgMV8ivGZKv
	kgE0gJIQYFMWirBAoBMGWEZEHVg7Kn8/ZEmYsVUa5jXkcDWUeMIqawxTSDJR9gqD
	Hq+WPUiMCYL3PZoJbtMmbTUUPK7hypu2dajXMD1VpQmK3SHz075s1Q/2HEGE067S
	D3hCmU+CO7wQOScGlJyVxbTFA9X4PexNl879EHH0+MApZQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id I9Yvov7AzACk; Fri, 11 Dec 2026 17:48:38 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jmH9w2lC8zlgy0Z;
	Fri, 11 Dec 2026 17:48:36 +0000 (UTC)
Message-ID: <c53d72a5-9dff-4c65-b83f-a9936ac63883@acm.org>
Date: Fri, 11 Dec 2026 09:48:35 -0800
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
Subject: Re: [PATCH v13 02/15] ufs: dwc: Return a negative error if the link
 is down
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
 <20261211-b4-ufs-s32n7-v13-2-9c196a0a00a8@oss.nxp.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261211-b4-ufs-s32n7-v13-2-9c196a0a00a8@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 1:41 AM, Larisa Grigore wrote:
> ufshcd_dwc_link_is_up() returns 1 when the UniPro link is not up, and it
> ignores the return value of ufshcd_dme_get(), so a failed read of
> VS_POWERSTATE is also reported as "link down" with the value 1.
> 
> A subsequent patch exports this helper for use by other DWC glue
> drivers. Before doing so, make it follow the usual kernel convention:
> return -ENOLINK when the link is down, and report a failed
> ufshcd_dme_get() as a negative errno instead of its positive UIC result.
> Declare dme_result as u32 to match the ufshcd_dme_get() parameter type.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
