Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741922;
	b=4z/1PzlRSof/tZLmPAqtWKStAdHMyL/N3shcfGPHmq4TXw3dZL0zWYSJro5kJeUWVaXE
	 8m6G0Ie9M1rfUKqNsgsNBe0LSG9dTjOWZVNoIMJVilGEQEhVyZwQwuatPnklOGiLIkQXu
	 yBiLq5VBA1AfRX5UqQh81dcEFvJr/OBka2L2JHDZj2/FphqvBtoHPfyZfUcQQhHtSny1S
	 wgBoWeoLJwJydB7JN6tZAFRDeC5aZLzFtRUG/wCuAgYrQvjqbpDnlgZ4Ai6NWBGjMsAto
	 ML+AcPMVWuF7p1Fsijo0N2OGBiPZeIMfHLFWrPqRtC8OvGcGZ/uNnzY93dnqkwWYJvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9IYFRiRyIVej+RwOHt+rMt8RmJtYahq2cJ/gW8HyV3I=;
	b=oYsFDFJpqRIwv406zi13mB+jK65+jaIhSZWi0FoOrO6aXgaCDHw02Vy6IS9qCt1UeygC
	 KejanQdb1MkvIU6D3SzHMsNBW84xqH2Xe9sYuebMufR4ruCj+Zxgf+Eq6HouGRbPt88o3
	 DrmTzadQIf0IjNue1p+SGkbO6GiZmXlD3ny5yZ50S0+iV9OfsrZ67RxE1LzTlh7P8hcO7
	 nnPtrdBnwmme2gnuQFXG/cw1Kwb8xCMDB96NXFlin3CGRkUSwpieCT1Z6E2aFA/kTxzY+
	 er2E6o4bhEvhGUDuqcqy8n2gYPjkh3Lffvpcex4UTMy8N7iZm/qnce/LNB7PuqcswnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=QpNWuQAh;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B84606A32D;
	Tue,  8 Dec 2026 14:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B84606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=QpNWuQAh
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jkMYF4bRdz1XLwXP;
	Tue,  8 Dec 2026 14:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796741918; x=1799333919; bh=9IYFRiRyIVej+RwOHt+rMt8R
	mJtYahq2cJ/gW8HyV3I=; b=QpNWuQAhvL7Ietbfsbwk62O+Bc5Jis2RJwsJ+H4q
	d+6/3/62nKVdhHdKfiCcDcPsZpGydrRbdRsI2ZwG6EeL1/WBsG7p6JjEbJGjX1Oi
	PnnVAf2Bj/LTRlLs5Y2LTdDLyiRyRHMa1JtxBzk07jCbPeb5c5yy1rX7cSM+EHK3
	ee/dlrwLR2AfCxSA81vAbW5LXrMbL5JcK1sKC3QWjDnyOSHQDlQK5a4FxYTzJsT6
	LxykaYyvVEofIwzidzhtegaEWokxL/49xUbaPtEq3mrPJj+BEz0GGTIc7gFHNxvU
	KXPNWkeWpiYIaA4KNx1sg20wQnQEZMyT5idLqXNvutrj5g==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id K9gbh3Yur6qU; Tue,  8 Dec 2026 14:58:38 +0000 (UTC)
Received: from [192.168.0.215] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jkMY90vy3z1XMYJh;
	Tue,  8 Dec 2026 14:58:37 +0000 (UTC)
Message-ID: <447c4dbe-bda2-46ef-ac37-9d8463ef2803@acm.org>
Date: Tue, 8 Dec 2026 06:58:33 -0800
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
Subject: Re: [PATCH v4 2/2] dt-bindings: ufs: amd,versal2-ufs: Add reference
 clock
To: Ajay Neeli <ajay.neeli@amd.com>, mkp@kernel.org,
 James.Bottomley@HansenPartnership.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: alim.akhtar@samsung.com, beanhuo@micron.com, stanleyjhu@google.com,
 peter.wang@mediatek.com, can.guo@oss.qualcomm.com,
 sai.krishna.potthuri@amd.com, linux-scsi@vger.kernel.org,
 devicetree@vger.kernel.org, git@amd.com, michal.simek@amd.com,
 srinivas.goud@amd.com, radhey.shyam.pandey@amd.com
References: <20261208092123.740245-1-ajay.neeli@amd.com>
 <20261208092123.740245-3-ajay.neeli@amd.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261208092123.740245-3-ajay.neeli@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Tue, 8 Dec 2026 14:51:23 +0530, Ajay Neeli wrote:
 > @@ -52,10 +57,10 @@ examples:
 >      ufs@f10b0000 {
 >          compatible = "amd,versal2-ufs";
 >          reg = <0xf10b0000 0x1000>;
 > -        clocks = <&ufs_core_clk>;
 > -        clock-names = "core";
 > +        clocks = <&ufs_core_clk>, <&ufs_ref_clk>;
 > +        clock-names = "core", "ref";
 >          resets = <&scmi_reset 4>, <&scmi_reset 35>;
 >          reset-names = "host", "phy";
 >          interrupts = <GIC_SPI 234 IRQ_TYPE_LEVEL_HIGH>;
 > -        freq-table-hz = <0 0>;
 > +        freq-table-hz = <0 0>, <26000000 26000000>;
 >      };

Per Documentation/devicetree/bindings/ufs/ufs-common.yaml, <0 0> should
be used in freq-table-hz when the frequency is fixed or configured by
the parent clock or firmware. On the other hand, if ufs_ref_clk relies
on freq-table-hz to set its rate to 26 MHz, note the ordering issue in
ufshcd_init_clocks() mentioned in my reply to patch 1/2:
ufshcd_parse_dev_ref_clk_freq() currently calls clk_get_rate() before
clk_set_rate().

Otherwise this looks good to me.

Thanks,

Bart.
