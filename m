Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011465;
	b=sRkfvTbWaKHAEwvUO9juFoY0k8jpmQ8UHgC/RPuWqfa4UQliMHi5aO87/G25BH7uzGmF
	 LmbeVav3pF8c10GWpd17WrZ4vfn3BLo/FWumhoreaM4NAGZGv0W+fkF/j1t4Opj7MiYkD
	 qr34qh+6zw05PXZXIfWvXMqX24oAYyHh1qqiVUnktkAmmTxbu41tbnZLQdQ9BDLWg0/50
	 cfPewLPHvJYLkTChvGxChnqKTPVm5Z8f4QBFBhyP8sG7HYU5w1l1wFyM0LuCi2vxCEUqf
	 TF7RvO2s23yf7TQIeQ4vnsDBA71mYLetbDJCdQ9FEUfiKMV25fpqi0XFfPYhSn5/4Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iqNb2j/c9qKZXrc0HoCeGXiQEXK10B2wWy9XeEiq+H8=;
	b=v0lYz5+mFe9QHXQt1a2vcxQTyJHgjiQfmrsgol9WBHQ8EZKi9CRb7fzk/u4V5Au4MnTS
	 EB4v9rWffyiMFXH0wqRGPBUQyL/8iElYZ7d5bZdmWj23CkPyJyv8GbEyqMTEtQPo4wlgR
	 8WuAtuhYx3PtgV8P7G5ukwA6GXSvh114l9sB2nxW6v9hqXN/R+5JS9LnRHV07jy20kgCi
	 z9ucQkPoqFRgimX1WaHHOz65jP35nGdCU0acB6zevn9vkBX+jzroQre4F3li319XImMoK
	 dVV+gZg+TzOZpUScZJL1eWCoe09dDSyFUuqqSMMa/zDbBlRVZHdKTmbBFTpa/JuBa0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=kMBRQFKO;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB41D606A33F;
	Fri, 11 Dec 2026 17:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB41D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=kMBRQFKO
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jmHDm2FBrzlkvPb;
	Fri, 11 Dec 2026 17:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797011458; x=1799603459; bh=iqNb2j/c9qKZXrc0HoCeGXiQ
	EXK10B2wWy9XeEiq+H8=; b=kMBRQFKOeX0Q9qoDgZHFzIVZ+237avNhlbjWulBA
	8eH4udBz5/+wz01SBh8KMQsJ0MtYa+hc31AzWLe5gwbkMdWRP1WB/Agb4HHXPPUz
	4Ns9uEDf9ejs4GeyQYl105ePBrmfHvdTUmKH2I/H6UYPFfwobxzeeaJIGlkKQ1pD
	ePmx+2ECPIO+XRs1EjvR4rC7nnOMEQuUFlCjcPJ9pPZnQ66dUufWaTks2Jwb8VlH
	FNEhAQCLDLUKkEgQ5ITPtbMfQQb8e2QhRbkJ8CdVgZzMw8NPB5KZ7Da7LLphWjis
	t+7mZAMs6Cpi87QQ7jhyFSy11FZuGbEqQFoPSu5+ZvxpKg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id EoOTfaZjysoG; Fri, 11 Dec 2026 17:50:58 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jmHDc4QYSzlfvpK;
	Fri, 11 Dec 2026 17:50:56 +0000 (UTC)
Message-ID: <2533790b-ad35-47b6-b245-d51da0e02269@acm.org>
Date: Fri, 11 Dec 2026 09:50:55 -0800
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
Subject: Re: [PATCH v13 06/15] ufs: dwc: Move Versal2 M-PHY CREG access
 helpers into ufshcd-dwc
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
 <20261211-b4-ufs-s32n7-v13-6-9c196a0a00a8@oss.nxp.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261211-b4-ufs-s32n7-v13-6-9c196a0a00a8@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 1:41 AM, Larisa Grigore wrote:
> The AMD Versal Gen 2 UFS platform driver carries local helpers to access
> M-PHY control registers through the UniPro CREG interface.
ufshcd_dwc_dme_set_attrs() and ufshcd_dme_get() return a positive UIC
result code on DME command failure. Before exporting these two helpers
for broader reuse, please normalize positive return values to -EIO (just
like patch 2 does for ufshcd_dwc_link_is_up() and patch 5 does for
ufshcd_get_tx_fsm_state()) and update the Return: kernel-doc lines
accordingly.

Thanks,

Bart.
