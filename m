Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625294;
	b=DeOtUG6DUnNIq6jYVJyPfBR1aTJcXXgtQxbxdE61ULg8DCCLo+QsjarMrwr3AZ5Rr9K2
	 E8IuyJuEnZclQ2C+WMB7agWWbbuXCNhE35ilHoZNVXbpt/9IKtzxGpidpLjj1x/7IQk9D
	 BjSnbHPEON9lVgkg+IIfuDuZR52rwGjDpLPLVyZ+YB9nYR1DhSRwVzsVpE2Tp4i/p5CsA
	 J55bDNr8XUVo+z5d9gWSp0MGwZIi4lQyESzBvElOOY8vwMXQhcwkAWUUF2dbqC5hG6v+C
	 INXAT3yXZ2P8jndNgpexKs2Km7eF2KQAlWVRMo66Eux6d56SAaa8e8BbQyaReW4QR1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625294;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ApufZXUtYKqqE4HKn2jZVlmzzJD0wj/+o83CJdfiAjk=;
	b=2SIEyrk1m2JfcM6Wm/4g2YDV+72Pxsihkfz2i19KSEIAW+nPXY+FxCOBqMiv6/gRLd+7
	 WH39adS0W0FEErFt/ZhexF9fCyG4gC+hmjAEDouGT4lcWnMuilAoF5DLrAO+ZlRhD4bMu
	 C2ZR0SUo/c6tcrfs3XJnkyp+W4NnbBr6gPdJDib++2GRwhyB7j1Gx6fG0C1U3029Bw83u
	 IKev4hQbOOlO7tVHb0zKy8igHW1nHdD5NNzhJLyz2FsNaLBq0ICB6+7vjWUZj4ttyhfRk
	 C1UCWete4wTaiZeFdNBRXp2lrTW6BevbAip1CWIlpEZdlffhPanbADnFX2nbbwwL6Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYNPji1b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2404B606A31F;
	Wed, 30 Dec 2026 10:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYNPji1b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A459B1F000DB;
	Wed, 30 Dec 2026 10:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625294;
	bh=ApufZXUtYKqqE4HKn2jZVlmzzJD0wj/+o83CJdfiAjk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RYNPji1bsUoXVG5tEaefTtU/6NNI+8ZZfQbwCwamHj86/dXjZ8oyBIHwTq/xskej1
	 dj+/DBBmdC/L4y7QbvDjjHuYb0NT+2otMjLNEU/v/Hp23zkgRC+peqZKE9AVnG/foG
	 eE32WOcD3q6LuBK6SpNt6eT5vF3W8QmaFEl/pYkEFzbQzzLzrrS/hDgRQD8bM0Q1Bl
	 1jcEWVUxl0LulbwX57fSzW9wGtxR9bVUP8StLAASGeKZfoxKv5DQrWQxe++4eXkhYr
	 qhi4PY/Tb7rRl0S3n6IOelhJthcX+hF68GbS7YquvFVVw+RmB18N1HfDQ1MJP5SH8S
	 SxaXiXFJrScng==
Message-ID: <259ab166-1907-4137-9865-a015b131b4d1@kernel.org>
Date: Wed, 30 Dec 2026 19:08:11 +0900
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
Subject: Re: [PATCH 1/5] scsi: leapraid: Reject negative poll queue counts
To: Dongdong Hao <doubled@leap-io-kernel.com>,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: hare@kernel.org, yjzhang@leap-io-kernel.com, kezijie@leap-io-kernel.com,
 baikefan@leap-io-kernel.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261230083443.464248-1-doubled@leap-io-kernel.com>
 <20261230083443.464248-2-doubled@leap-io-kernel.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261230083443.464248-2-doubled@leap-io-kernel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 17:34, Dongdong Hao wrote:
> The poll_queues module parameter accepts negative values, which
> can bypass the existing upper bound check and result in an
> invalid allocation size.
> 
> Use an unsigned integer for poll_queues and the corresponding
> local variables in both the MSI and MSI-X setup paths. Use
> min_t() to keep the queue count comparisons type-consistent.
> 
> Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
> Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
