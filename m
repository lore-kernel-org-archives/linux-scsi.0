Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029404;
	b=1JqTo9X0l7w1IVeHztDWUrUr3s9WqED6cp5rZGGlrtmfTmIwhiy/TDeXpFyLfTGgRadt
	 n7BhPy+/reXw73izD44Ipykl/yDbVVPYxYPb97vNoNwc/oI5ab3+62SR4xaAqbSHhOr/K
	 jRRRfuTQgwreSx05PwZGo/G9sIx0zWIF0OUQD4Jq7S5XRCnCzI7oznsg4ggp/HaEcvIF2
	 XmbQ5jWa39a9eq/tDbT3veN7QE1w+JKV8YM5e7t5DaiwEyljKWzh/nhSSJifuEVKSHjpc
	 BWIVCTfcVh8VWW2Sn2JUd7g1Ydd0W8KRrt34nkqqTV2UV4AnUGnQxu7sCKsiiUpMExA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029404;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=a+abhe44h4HBYX8//wkSlW5L88w7ben29jiJRsM1nVzCvfhq57Jk7QoxhxTSI2kjwiy0
	 m3Qqm6sTGwYflYPtazGs0NSY3j6KV0h2C9IKR1fw6SyzbMO/BT5g30o9XUCp5Sv9adpVf
	 x0muFmmoexBhVwZa6hf4i1LgFRVDabLEUmUlZwppiIuCaexLNsMH31P+qXDRgZIlPrIMF
	 MqSji0DxF7zq0NtsL96OrMac1VFdlP2r8blrn0ZfBloJj7kJC9KCVU5HD7qgLPZk2JydB
	 P/uiVmA8/ApEQxFWhTmiIdP8h0FZntYLp/3WZQvOiaNbB4aRt0/71480QTL0+QPboqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IX6yAcVv;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385E0606A32F;
	Mon, 30 Nov 2026 09:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385E0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IX6yAcVv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=IX6yAcVvxI7EL3yabDTH1TB9mF
	Mr+wHR202yt90ca/rQjd9Pn/nsmcPnWm70Be1lvRNVfYJ63P+EdMgNtRCHxgpqQMBvo56zadqpJaH
	B2N0ZW2Vtj8lmqem+GN5fj3S4SPaoU9DxGh8zTkABr5rCdQhgbgyqeSFXKVWDJIoKundF8p6FRXgZ
	XjauJ/TR2dsOj7I7Fu8ZMfHUwyWsqtwbrcCO/kT7hWHbVxHkm2T86GcAyp99wXN2JmwgF6aV7vcyW
	O7NwN/Ij/Gq1dB8mfHTpE3HMOFRMeiCwgWNt7jtN3VF8YjBG10yClgtn9lyFc70IvOE4ayBQNxGBK
	e5HsCJSQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxIA-00000003tHG-3dWn;
	Mon, 30 Nov 2026 09:03:22 +0000
Date: Mon, 30 Nov 2026 01:03:22 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Tal Zussman <tz2294@columbia.edu>
Cc: "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	John Garry <john.garry@linux.dev>,
	Luis Chamberlain <mcgrof@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Douglas Gilbert <dgilbert@interlog.com>,
	Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] scsi: scsi_debug: generate protection information
 for writes without it
Message-ID: <aw072mWIzGi0ICfW@infradead.org>
References: <20261110-scsi-debug-pi-v1-0-539829902b3a@columbia.edu>
 <20261110-scsi-debug-pi-v1-2-539829902b3a@columbia.edu>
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
In-Reply-To: <20261110-scsi-debug-pi-v1-2-539829902b3a@columbia.edu>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

