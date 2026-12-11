Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011361;
	b=i+xjHlfjkCjXm7qNS4ZRXjGLW8i2tzUPsuAQrm882PaOlcpftZDqbz81tSbrQ1gt560g
	 DWjNFvpLhU6ez1vZO6rHCvYneEsMJ5A7zh26UbLE8tydWlXK9ModUKTwHaABz1gWbeKX1
	 weDUy15gBz6Ouuj8FJ9SJlIjtVo3PcHEh35RhaVQO2dWSHVkbvb6QuI82gna7ck6aTui0
	 QCNR2N0L+DEFU/1xLSELoGf03FffCbV/gWaPBzyzlh+ejyPIqi2Xt7iVTZIOs85x5dzE7
	 W4qTyhXaFb2CWz5G3k/XKXl3FIIXcjHytTsVkEVnVDObpAhBG/2eOXWcGAloVr49QhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4eWiL7hvsQJJrtnp2k4F5zePLSLC3iBZtD9eTCnflCo=;
	b=ACu8reeqK7fnxtvNLTUSOYD4pARuePYTMzfqTmBjNDYRnHQEAy2G7yVt+6ogh6Y32mdN
	 6vzNb+8mPqtHvoEe8AQagJo9cE3QVK9ScPd0QvyHXZzOAOlQWqVax8M4QevvZNeMyCK5t
	 vc/A8DJvvl/zgcp9k3oBZgY6D8nHrz8Gi5ASRVZ1nGLWet97EMU2ZxxHBfRhmgCzqisY8
	 MLzStxQZcsQTTSQgeHlGcDW0J0g2iTljFy2MbNvg5KBDzAxr1NszfkMsgElBuUApCZwbp
	 7Ct+v/qsyGblUmJbf8yC3sDSsQIlejuqo2IPDy760KKeWDmvoSz66PCDOMdmsM02Ngw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=usV7lf3J;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498B5606A32E;
	Fri, 11 Dec 2026 17:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498B5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=usV7lf3J
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmHBl6ST0z1XM0nt;
	Fri, 11 Dec 2026 17:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797011353; x=1799603354; bh=4eWiL7hvsQJJrtnp2k4F5zeP
	LSLC3iBZtD9eTCnflCo=; b=usV7lf3JWj8s36DvC/J4n/Sobv42kNGusMoosJ/f
	31EEtJ9HZoNISHpduu8Z31DpZi8v+NV4nw4EaYgJ8+remWg4IWQoSZ9loL2YVhur
	8IQ1LgXfpqKRf33EXlufIa8UR/FeoKx+Oh69YqVVDJFcNOFWM5PtHKijkj5rgOsl
	cpaVXd18yNvfjXn2JS7O0Kcfq0lf09O9Q5fbOZjxyCEZj4Ob26ExECpU5010NZJC
	NYv9g/jrp7xQggAbqRBVLmwHuIvSwScSKzqFi51sHaBMR2EDfmUlSNnny228fNks
	8X9T1bZOglTRTe+HlDUAJAWQ1/poNzbFv0qWH37yg7mnnQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id v1Zce5nYHyHq; Fri, 11 Dec 2026 17:49:13 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmHBb30kcz1XM30h;
	Fri, 11 Dec 2026 17:49:11 +0000 (UTC)
Message-ID: <9cfcd68c-8717-4b50-bd54-5c519167e9d8@acm.org>
Date: Fri, 11 Dec 2026 09:49:10 -0800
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
Subject: Re: [PATCH v13 07/15] ufs: dwc: Export common clock divider and link
 status helpers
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
 <20261211-b4-ufs-s32n7-v13-7-9c196a0a00a8@oss.nxp.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261211-b4-ufs-s32n7-v13-7-9c196a0a00a8@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 1:41 AM, Larisa Grigore wrote:
> Make ufshcd_dwc_program_clk_div() and ufshcd_dwc_link_is_up() available to
> DWC-based platform glue drivers. These helpers are needed by platform
> drivers that must program the controller HCLK divider and verify link state
> during their vendor-specific initialization flows.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
