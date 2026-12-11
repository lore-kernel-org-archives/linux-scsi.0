Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011400;
	b=OXMWXaXDAOCQ2eARmNylzgQ63Eononu1RPUpexRKuRTV6II1t/qaXG42wBB6A516V4Pm
	 jpl71vHfOIY1HBaboD+I14AGE0CYVq6fIAPkLuI8uzKdfqPJkZYSewGBakJepVqo+aKR2
	 4SnbqBAW4VGoW9r0rF7SmOjEwDKa2/qDFCFIErKMl2OXdbezZZMI9iYmjJffutWDy3hq6
	 tt8U/2uvRjGGTnB4DoHna9MseGzk1o1f+EIJZShji/EqlIvshrvmbTZ22Elo438xZLUxx
	 ofzbhZA6h1XD4BbxKSZko29xWgePvWFyqPX7bPvzhy9mAU4rzpYUrhfzbIbYcX2pxQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2KCNG+FxE5CBzD/4nxh0OYWj6Vuz8qcGJq9sS96arRo=;
	b=m9GdKVJeAEoCXGBmzCaXoMSWFEh+61704dJ83db08EtSup9kyk8erwU78BMYX0909sE/
	 qc9YDESMyHub7pnAaxM5dTXsXx2p4MfQVyiwbLCeUXt0W5YMuyuS+LzuPL5pR7TT3mLfb
	 GxFs4YvEvu9p5Z6oNFFlMi0K9qFeR2cLR/NPQp/zDAdflLsSujRGk04D4RD8d24QUEkS0
	 7jaPrnIdFfBgNp5dNapXWFgh2Y9dbqN5k+pApi92T+7ymN06zoe6CynGXY8ZhcWw4/fKR
	 iejZiehhCkKNZNaBm90dBj6gTlEBW1Zxs9zHyheKHZ7SKw9M71UXmFlwVIpScik1yEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CsdjUxqR;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A4A606A31D;
	Fri, 11 Dec 2026 17:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CsdjUxqR
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmHCW6Dx4z1XMYJL;
	Fri, 11 Dec 2026 17:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797011393; x=1799603394; bh=2KCNG+FxE5CBzD/4nxh0OYWj
	6Vuz8qcGJq9sS96arRo=; b=CsdjUxqRj73D/SI1TX8f4nU1QfF6HfLXqUea58we
	tTUE/7aStB5uNCg/yBhf7wVL7j5zFj5F2snX2dIeSEnV7n+gNL3XLRhVhSO0eSkh
	BcK5KHMv9fWOWIz7dPxhElVPIUhafoqnss44vvyF4B1Cqklpdf7VvyZStRex4JoG
	pV18GZtyNL4d7fx0dnpelZ2n3unsWcPuKfEvJexNk3w+V8+MFCPeJ3ir0y3pNEkq
	9OXf1Kdunlpwoh78TSs2Kzkq5+55YI8gbuuu4rO1xA/dT254Zd1MUhfoFmzgSLki
	bw+333Hw3aQ4AaGJnwEA/aoUYMVoZqhfJfOfhpwpBjopZQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 9WRfhx8mGSFo; Fri, 11 Dec 2026 17:49:53 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmHCN11vkz1XM30h;
	Fri, 11 Dec 2026 17:49:52 +0000 (UTC)
Message-ID: <461adf66-5f3e-492b-99c7-2c741e44127b@acm.org>
Date: Fri, 11 Dec 2026 09:49:51 -0800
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
Subject: Re: [PATCH v13 09/15] ufs: dwc: Move shared M-PHY CR bitfield macros
 to ufshcd-dwc.h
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
 <20261211-b4-ufs-s32n7-v13-9-9c196a0a00a8@oss.nxp.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261211-b4-ufs-s32n7-v13-9-9c196a0a00a8@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 1:41 AM, Larisa Grigore wrote:
> The bitfields of the FAST_FLAGS, FW_CALIB_CCFG, RX_OVRD_IN_1 and
> RX_PCS_OUT M-PHY registers are defined in the AMD Versal2 driver, while
> the register offsets themselves are already in ufshcd-dwc.h.
> 
> Move the bitfield macros next to the register offsets so other DWC based
> drivers can program these registers without using raw values.
> 
> No functional change.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
