Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832681;
	b=Y5XsxKJLfyZqQOnVCGz66L9qiiTv9TG827hRJhQS9pMYX935S2+jt3de7PdYJEnPQBeh
	 SVq6TFtb/27aypHDvbRDgWoiCQcBNHYCAa7Sqe7OBagysvmzibzamPh50g6fwPHuHhvJR
	 VBf+hYIzeVZHH1kiVVeXQjPPcUgZSooYauXdhbPPUkILWmURnmg+EoBTpMygiPQehQ0Zt
	 eqnXrGFhxYs8anVADyAH5TzsbmPWuiUyfJ2UsbN9Rj35VUZORO/kU2poIK8+AUuZYetOo
	 /RuXxipKjFPVdgjtYZmmrgXIvjcigcKw6RqHEm83woeMm9fWkr+acuWi/xEdPIDHd7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832681;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=mPbhzeRWeio6jcZMh0EF/7EfjXp6dBaetIZBySqcQEQ=;
	b=x84fo+QhxPvB2bYrSvERG5aT67rGTTKnKVEA7QaHM3k6KaWka1W3XDioOUwA4hCEXkXC
	 nw2wMLZlaD3NTyAFWuZajq3rKBYLdv/CZldAsCAyuXGwDgBrqpgzUplu9Hhnoya0lVQOs
	 YwcP4hrI05yJ9OtOCeCaZtLtpzG8gOeZFbO7P+TcnwzaILcNzZ5btNuj7CG7ixEJDTPAO
	 T95Qi5gh5+S0IQNOHWSaWFYJKkWpb5+6WjPOtlDK82bN+w4Zjr1dT9LqBiixBc51A8fto
	 7+iw/w8WjqC0IjBTKTBoLI3tdTc0jVjC8d0x0vBgeCK1RslEV6FH8/N5InC70pkFmfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aUMJ2h4G;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4805606A31A;
	Mon, 21 Dec 2026 05:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4805606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aUMJ2h4G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=mPbhzeRWeio6jcZMh0EF/7EfjXp6dBaetIZBySqcQEQ=; b=aUMJ2h4GEdtQTtL4f+gGRwzJRK
	G0keyqFeV0q/uvcf32SJrBpi5hdM+SGNa56XLRUUM4F1ktZh3XUbUXt3xFjPtJgCwJcBtni1jFkFD
	dMmuiuciMCNnCAWjCXKgksimcUkZbCACZl4sukAtAYTal/JB1kUxNw9iGMIwh3JeE1FrVp0ArG2Wh
	6RKfDDdE5A/DDXlJGjs9kYOmYVp7PLBHOEcJHniuNRhrfBtKeZ0omiRQHfaSO5LnoEsbnj/C298BC
	n9uNHjJtmWZcw04udkSr9Gk/cg+hVanQiv9UqKsB1Mv2IyaIdNmLkZUuL+6FDAd6xQ5Xu8UTRP+cj
	5n7TQatQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWPH-00000007Ef5-1Otc;
	Mon, 21 Dec 2026 05:57:59 +0000
Date: Sun, 20 Dec 2026 21:57:59 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Josef Bacik <josef@bacik.io>
Cc: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org, "Martin K. Petersen" <mkp@kernel.org>,
	target-devel@vger.kernel.org, linux-scsi@vger.kernel.org,
	Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>, Ni Xiao <nixiao@fygo.io>,
	linux-raid@vger.kernel.org
Subject: Re: [PATCH 0/3] block: don't report FUA if a stacked disk doesn't
 support it
Message-ID: <ayi_52iIFeCK4CkT@infradead.org>
References: <20261218-b4-block-fua-v1-0-32ee5a629b93@bacik.io>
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
In-Reply-To: <20261218-b4-block-fua-v1-0-32ee5a629b93@bacik.io>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 18, 2026 at 03:44:57PM -0500, Josef Bacik wrote:
> Hello,
> 
> If a dm device says that it supports FUA although one of its disks doesn't, the
> block layer flushes the cache of that disk after every FUA write.  The file
> system doesn't know about these flushes.  If one fails, the disk may have
> dropped everything in its cache, but only that one write gets the error, and the
> next flush from the file system succeeds.

That's exactly the same situation as a non-stacked device not supporting
fua, right?

> I'm changing XFS so that it looks at the result of every flush before it writes
> to its log [1].  That only works if it sends all of the flushes itself, so it
> goes by bdev_fua(), and that has to be right.  Patch 3 does that for dm.  The
> downside is that an O_DSYNC direct write on such a device now flushes all of its
> disks, and not only the ones that it wrote to.

I'm not sure that is a good idea.  If a FUA write fails your devices is
almost certainly toast no matter if it is emulated or not.

For the log buffers, which are the most common use for FUA writes in XFS
we'll already shut down.  For direct I/O pure data overwrites we
currently don't, but we probably should.  And if someone wants to argue
against that, I think a BLK_FEAT_FUA_EMULATED might be a better way to
expose this, and we'd have to set it at least for all stacked devices in
addition to those not exposing a FUA feature because stacking devices
might have to clear the fua bit when a new device is added, which would
be racy for the file system.

