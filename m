Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030136;
	b=HI5tMUrOv7/p4LVctFGXsjXHvg7Oz2cNejYZIjC/p43fvz2z4LZG8tPi1e5KA/iv5qUV
	 Jwb0BvVmOPvrDbLtQoWmm8/lGLoTOCn9gqZu4cAO+qYaQPZGe+SdHQGaT9ZJpGP3NYrSl
	 sgHIZvwyi9Gh7VnzyPFy2Y3h/vTg6A+ezUqB6chDugEoj40YsT4/V2+jJ7VQ+vY2gkNuv
	 jYyY3l7MOc5XKv4yMjdcvN8HIfZzDXm3wYtUUYm8qeYfzk8uTGGyxlszZ/o8F/BUwRd26
	 uLC3L4wMY4D4/R1YHCGou+lVoAZ+OwAzAO+A9mzooPwHuBOieWcT0+UvbV93vWBEBew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030136;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=EczOG6f9fiTwdpTZEB9/nT//rkwcTvU5DnvT7x+KrWG1qJDHhQ6Y8ymJPK4SKypMuzWU
	 vjMHTgEJI4/wQZyEDR4N8sscW2Ur20JgvmB6zz2qtKSu8Gac6FjE+zx2ukV/H5aKWrG1C
	 mGH5HM51ot7uRXMcrdhFbh97TBS4gL3vPD6sItj1JMhlx6Yy86T1yllVESt2tHAlT0C0L
	 TepnEAhDJNGHPbE8ibkfbwwN5tnPZ1BM/+yZ4YYJ7i5RsH/WnXeA1TLZcwRuVureYBjVs
	 IGADQPzSz9XMCXQm2Yy15knFBFwEWup5y7X43nwDCfvXxBPZulEryToEGcnUtRBVLCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B14606A31C;
	Mon, 30 Nov 2026 09:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B14606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0373468BFE; Mon, 30 Nov 2026 10:15:27 +0100 (CET)
Date: Mon, 30 Nov 2026 10:15:26 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Down <chris@chrisdown.name>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Christoph Hellwig <hch@lst.de>, linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Bart Van Assche <bvanassche@acm.org>
Subject: Re: [PATCH v3 1/5] scsi: sd: Fix stale
 max_hw_wzeroes_unmap_sectors after a mode change
Message-ID: <20261130091526.GA12202@lst.de>
References: <cover.1795967558.git.chris@chrisdown.name> <e7f5fc5e63a1b6b3dec03ab94886b087b5070880.1795967558.git.chris@chrisdown.name>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e7f5fc5e63a1b6b3dec03ab94886b087b5070880.1795967558.git.chris@chrisdown.name>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

