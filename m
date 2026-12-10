Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935489;
	b=s87rXkFmHgTI8FZg2GGYjNvQRM0UK8nyJPxH/zWp7tEcBSOzsXgkXNV3QzqiE7VZSlP1
	 4/jRkR17QjuOJUft1+cakEnlv0cmOgYRK3gBQNbJqUkAQn+rMesIsCb+knLAMDi0hpLMk
	 6Wnuq9QOYT/hR3JLXdx7AlfdFutspIugBIqds0/jDsbXFAKU0g8RUdlTXDWbaSFiNgiW4
	 Foiagxvq5NnL+vVrQthdbucSPvnNXsqmqU9zwxO6sm7QtoP2NnzY2sGN9YmI8Pp+GkxI+
	 UEF5mVB3lzQ3ldW5MZFzZzoeWjBlQ/E+n7qK9LlH8G8I/X8PWrjLmFFLCZTXOiDSXcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZcdV6+UxlaKnqqYWhYN55LhbLsgskz4HltmcJcyac4s=;
	b=QUTO5RXwSdbPz9CgNN4LhT6fFBpL4Su1b8l3TRRthdmsbWguKtJmoPyptAD959ayrxNv
	 8Ez60YiNpQ8Yus0t4692XZdBLZyb6tVnljnOS8707u/PSeqtagJ0fkRWBbulTDWMyoBBd
	 +CAIEDsFb8Jioyu7uxWYu3x16vSXGviDYOCLGsocGh+kwSlCfTum+ydH+XztM10OKlJiG
	 QnGRvHOAr6MgN/csG1wDeNY+v5aDMZvjV6L0V5zIjSXGXQ/JKwsQp9lV91wZ26bn5N58G
	 qSzX5fBXzCjNrV8aI+jJPhgg3rJmo24sVDmexTfh3hdbEgOhUDI5sVvnZig31Tsluuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=sCV8aSZz;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CDB606A31D;
	Thu, 10 Dec 2026 20:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=sCV8aSZz
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jll7Y5Vwvz1XMYJN;
	Thu, 10 Dec 2026 20:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796935477; x=1799527478; bh=ZcdV6+UxlaKnqqYWhYN55Lhb
	Lsgskz4HltmcJcyac4s=; b=sCV8aSZzYZGUiRBXT1ZfOehkRC9SBc4wSFdTacXk
	geBU4WERzXyS4tFg4U8hTMfnk0VVciKpEDO0+sX8nGPsww+I+QJe/pG+WxVrJKDw
	M9GwR2PGBEevf7gvmjmPuEb/qzym+NE/Mz472qiUgOMDct19Sh3mbFBPEXJDeeOQ
	9dafxYxHhxHW+0An5HPLt3jGsAKGFFNVWcuKsAXWrJ5eOWUfXJet2guBOOehE+sT
	t6XMLV82nT3pBMjXh04AleEG5Nc6tyDsCUcY33cuIdR+kz5Lk9348riowKR5hZHu
	5DmxAoQE5dMJA28VpmEdBffmaHOsAEUrF7zRYu/cx+DmlQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id js04GYe1IRk8; Thu, 10 Dec 2026 20:44:37 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jll7T1bJqz1XM6Hv;
	Thu, 10 Dec 2026 20:44:37 +0000 (UTC)
Message-ID: <a77ce51b-38a5-402a-b406-b796f74238eb@acm.org>
Date: Thu, 10 Dec 2026 12:44:36 -0800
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
Subject: Re: [PATCH] scsi: ufs: Constify struct ufs_hba_variant_ops
To: Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
 Ajay Neeli <ajay.neeli@amd.com>, Alim Akhtar <alim.akhtar@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Minda Chen <minda.chen@starfivetech.com>
Cc: linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org,
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <c351653b340c576070c8654cbd626562a66b49df.1796932493.git.christophe.jaillet@wanadoo.fr>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <c351653b340c576070c8654cbd626562a66b49df.1796932493.git.christophe.jaillet@wanadoo.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 11:55 AM, Christophe JAILLET wrote:
 > diff --git a/drivers/ufs/host/tc-dwc-g210-pltfrm.c 
b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
 > index 454ac88c357d..10a139dd8a0a 100644
 > --- a/drivers/ufs/host/tc-dwc-g210-pltfrm.c
 > +++ b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
 > @@ -21,13 +21,13 @@
 >  /*
 >   * UFS DWC specific variant operations
 >   */
 > -static struct ufs_hba_variant_ops tc_dwc_g210_20bit_pltfm_hba_vops = {
 > +static const struct ufs_hba_variant_ops 
tc_dwc_g210_20bit_pltfm_hba_vops = {
 >  	.name                   = "tc-dwc-g210-pltfm",
 >  	.link_startup_notify	= ufshcd_dwc_link_startup_notify,
 >  	.phy_initialization = tc_dwc_g210_config_20_bit,
 >  };
 >
 > -static struct ufs_hba_variant_ops tc_dwc_g210_40bit_pltfm_hba_vops = {
 > +static const struct ufs_hba_variant_ops 
tc_dwc_g210_40bit_pltfm_hba_vops = {
 >  	.name                   = "tc-dwc-g210-pltfm",
 >  	.link_startup_notify	= ufshcd_dwc_link_startup_notify,
 >  	.phy_initialization = tc_dwc_g210_config_40_bit,

Just like in ufshcd_pci_probe(), please also constify 'vops' and drop
the cast in tc_dwc_g210_pltfm_probe():

	const struct ufs_hba_variant_ops *vops;
	...
	vops = of_id->data;

Because of_id->data has type 'const void *' and ufshcd_pltfrm_init()
accepts a 'const struct ufs_hba_variant_ops *', keeping the old
'(struct ufs_hba_variant_ops *)of_id->data' cast discards 'const' and
triggers a -Wcast-qual warning when building with W=3.

The rest of this patch looks good to me.

Thanks,

Bart.
