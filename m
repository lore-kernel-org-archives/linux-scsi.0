Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520064;
	b=lzsOhLO/N5Xnrts9HnhM7kZDjZwSrEZa+FeOJ4huS+JLj2r2SNShwg/QZ9sFxqiNkCgR
	 C83VcEAPJHBO0YwVxIwVoDQ0ZD9npbFd9eml6gCXHP/E+MhXq87L/Y1Tum4dkXH5qXCne
	 G9vnAxm2UsVbcmKUTMjjxkucoJ2EtEPn7VuJ10ig9Lr3w1trIDbhb+sZzyxzSOAaZJQ1Z
	 sMgtDPHjNobeP+LJg63mcx/qS3BwWj2QWBfkE0RT9oS9Dr1zpu5B/WiKV2ai9+8Phez+R
	 i5WA+7VtIgptFlqb9SL/87AbCBZPy/s3cT1hNX5232KXiINP1ABeya0yKpX+/LG3fvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520064;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=vQmNY68rGwqe55uDnNV1Y0dTv3lyr0OM04sG8qzMbBQ=;
	b=G71AKoUaKwtqB3IfNxSxfxIIeODXAzQ7RZa+l/KNu7XidlJ4S/rAp9G6NfJtubWhKHLi
	 HktAFd5DCvwj72lRuiTIxsd0KjC41ZWOVmf00vPez7f7oFfr0+uPBqW53eEYJhZovIfS2
	 brBZsAmw4NaiR1aKSWjlsBuovoXe/E1JZRG90oSayYbud35fXb47C0UmDFCFFWN5qh53b
	 KX3MW26Mx96u9pzi3SegJUy4ZiiKIqbUFxF7t18KItDxr0iEeKuxJNBqXGpKbKuobxX6Q
	 bzoWXYVlsiWyQtIyOTzEjZ7EWLxLCdF4TSR6zIStmnSzymfqLXzzQ8Fy3ACDST8G+Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eq3ulQqF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345F2606A31F;
	Sun,  6 Dec 2026 01:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eq3ulQqF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F6031F0092B;
	Sun,  6 Dec 2026 01:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796520063;
	bh=vQmNY68rGwqe55uDnNV1Y0dTv3lyr0OM04sG8qzMbBQ=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=eq3ulQqF7G8a/5AMPkGES0LY8m6FkJQac4YPpj/IcmZ2vJoR2VVNpPUjqJOhRunFy
	 EW1ydg8l3FD2r1DktMNfKOUdsMIW7MCMkBvSjInUZOTcvJlcedYfU4FZaXXDa2HTJa
	 Od+W5BSzHFzIVjd24chF4rnfMI12lt/xGzJn0M6/H10G5Ny9esU30P9bedbZbgrts5
	 7qD+yLcb4UxdBpFXfhEHRPrzf5NLDwnSYfm79KwdOQdwqXCZmzB8JWxo2r4K1qO8yu
	 +cBdqlALlLRUF9H8esqe166iSvMGklIr9xpeZme30SK0c/wMIrq/YUk1mFV/zxVOyY
	 54MqVSRrhFS8w==
To: Tal Zussman <tz2294@columbia.edu>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,  "Martin
 K. Petersen" <mkp@kernel.org>,  "Darrick J. Wong" <djwong@kernel.org>,
  John Garry <john.garry@linux.dev>,  Luis Chamberlain <mcgrof@kernel.org>,
  Jens Axboe <axboe@kernel.dk>,  Douglas Gilbert <dgilbert@interlog.com>,
  Bart Van Assche <bvanassche@acm.org>,  linux-scsi@vger.kernel.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] scsi: scsi_debug: fix protection information for
 writes
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261110-scsi-debug-pi-v1-0-539829902b3a@columbia.edu>
Message-ID: <yq133sbfbm2.fsf@mail.kernel.org>
References: <20261110-scsi-debug-pi-v1-0-539829902b3a@columbia.edu>
Date: Sat, 05 Dec 2026 20:21:02 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Tal,

> With DIX enabled, blocks written by WRITE SAME or WRITE ATOMIC(16) on
> scsi_debug fail the guard check when they are read back. A filesystem
> made by mkfs.xfs on a previously formatted device can't be mounted, and
> xfstests generic/770 fails on XFS.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
