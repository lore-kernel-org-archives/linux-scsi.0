Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029383;
	b=uScIz4L2/qIMAhSY15PMMWNdoGyc+q9XSdYvEOp3o/ivnasPtq3KMiSRgKW10aYWTaw9
	 S5ZjYvVRr5iUVZcF70LECsdNq86wpzy5Yu9p1vqJA8hT7sdBG7ybtx7gUb2YCXHHRv7cD
	 EdkA4Hjs4MKQrXSIRKD2nFNs3Y2MYhDUzKofDkQPaMsRc6uyFUHyWM3p+6cWHS4swERm0
	 yMveBHqftHWmi6W96j59jfbZyvFhTXwWIHzPL6A3Fd9HpJp7oAdIrCvygs0NYAC/SQW/g
	 P1A/iLAlZIiBlf7tPRwFpDHpJsS4awwhvMhKccnqaGqr2Ex2giyqkYZunqMmi4L/R5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029383;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=e4sSRb+7LbRfqzUIWz+Byv6ro2WCxRvDfJSXY1lKjzZtdwyRBG1ZbN36HUZNr/h6A679
	 yVLDFTuomkANc7G/xfw4y4sWQJBtlufdY6rzHgYUQj7PN7jENf4sNAUTtozyPhtnyVns4
	 PVrn5Jr+QfiESCxVSpXCOAxMfgVucJBv3ReM6+S2wHGLokVqGt/fpmU1k8gC0jsQ5DdU0
	 FWzQPSmS87qx0uJ4gkJynoCOaaSPhjLCE7DbCc9dLeXKG5GIDaYLIUkpS6ouso/UeYAR3
	 muaEOmowxYs77kl/YHf4kyyxFe7W+IMx5A+O3hyQLwl9EY1N8ASDAtSJMTYlV++P7hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kSC3kjST;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4C6606A68E;
	Mon, 30 Nov 2026 09:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA4C6606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kSC3kjST
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=kSC3kjST7YPfc00C+Dq+w/1A8K
	pyUM5mV1mwnifVg2qFnYrQn3UfUJTd8qgwDYJzeqZER9aT7tfCEcqeQqpAtAhQA4uE7gPPCgwwKKo
	uuINypmToiTyE1Shox/QaIUpHjoeno9A/oU9AzIgfW0M4PVSIr4ZM7jFYq5RqayZa+mAeKeAzpVwf
	V2CwWabbs2nNyPNO3Q+5AhJeAX0ubzvRpZ9nHt454N33DFAj0x2v1nclRw15QGaimHtlWWDw5XpKj
	dvWVND1Pyyr/K/06mo5J+D9jPuVDX9BZDtdSy2wojbpJTGjyVsK88+Czsmlc4NrI4Ff8kblhvN0US
	te2YiUmA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxHm-00000003tCq-3yUU;
	Mon, 30 Nov 2026 09:02:58 +0000
Date: Mon, 30 Nov 2026 01:02:58 -0800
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
Subject: Re: [PATCH 1/2] scsi: scsi_debug: handle protection information for
 WRITE ATOMIC(16)
Message-ID: <aw07wrEENBONq21G@infradead.org>
References: <20261110-scsi-debug-pi-v1-0-539829902b3a@columbia.edu>
 <20261110-scsi-debug-pi-v1-1-539829902b3a@columbia.edu>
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
In-Reply-To: <20261110-scsi-debug-pi-v1-1-539829902b3a@columbia.edu>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
