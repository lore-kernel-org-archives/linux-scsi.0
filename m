Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625201;
	b=pYWmyHFR+eh7v0kJNlGAgiGEzII0EUNgPxiBBelelm1xYbhO/r5yKh6AZph+yRSprzQI
	 K8NIqnM96pwpTLNvRi7uidANIuiSmn56O6P5iQlUjyuxYmj6EUq/C/eVMLX6bOpanBOdh
	 hpsHd5hJK6AhdTUfXUPDd2OffC7Mw81B2EAJmsWwCrrreKliaan4Tks7S3gGx/vRvh3uF
	 KYkwGezr5ErhyRsxBD1JI0KAFz9yXYmD0C00zurO+DrA4Wxz9ikzOTufPh17UTUzcyn6z
	 7Md1F5urYoXMDIP6RaVv9gwbvldM7hiH8rE12ndql1evvqcse8EHifBBWCcK1ECytHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625201;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=74ePFwuTkwYLk4fCA3ZmqR1a+OLKD/RjMUyZMaE0gmY=;
	b=lilCKaTpNngND14bz0qUXbMTw3DWvbLSqXPAcsmo7Fnv8H8PyWxGPo5zO3DwV6g+LRb6
	 /qU8K+ycQUnOegB240BOELiI4hw+WvMbRYYO5SABwZzwHUc85xmiDKfuA6QZ/qLPxojN/
	 6nt/5VTi6pu4cjKvzEk/kog9m5ReJyF8AR1L3MZ5Nz2lzEiKvAOBFrtYoQDbFu+zE11U+
	 C+5kIeYtVJRg3Wsy8DE0yps2uJ3izXgQFh7jMjqo+96ZLT1o4bIkdcHHTZP1tOMlfJC1v
	 FEcZdao9sOyUu608nyki4ZTfHjtNXRSYP0KRNhC1n/d35ASg5a6z6uBO/UM7NcL/HXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Msn6AhCL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899EA606A31F;
	Wed, 30 Dec 2026 10:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Msn6AhCL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB2BA1F000D9;
	Wed, 30 Dec 2026 10:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625201;
	bh=74ePFwuTkwYLk4fCA3ZmqR1a+OLKD/RjMUyZMaE0gmY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Msn6AhCLXjoKky0hZy/r8wyhf44wNFRuQis60AZ8jnmgriY3pqZKbpkpVvFqeMgJ+
	 OaQV3OA0N5HjS013DT6XghBuZC9ttXBEdLXxOjgtNPoJAUFzbaj8j7k00Zc1J43JnS
	 A0ZSUhZ51nw5Xb3e1LUvjdm7q9Fg774Y6S5KjPMetf+MSGHWkiKTByFVhn0XktTbGF
	 jz0uacwFEuhGw4RTTIk3YPAspGXw2qy/gG97t24KtYbl1Sr+8fzKfFhEOR3CCkYmZZ
	 JZ0y4PlxuzJUMogczTY5w+L6+OMZ/koudKvQtrjYGBn56yW5Ycc+/TQXtgr6qbrmAa
	 FZ3UkhgqefLlA==
Message-ID: <51494381-a0bd-48b9-915c-93db13634f40@kernel.org>
Date: Wed, 30 Dec 2026 19:06:38 +0900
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
Subject: Re: [PATCH 5/5] scsi: leapraid: Reduce SCSI I/O log verbosity
To: Dongdong Hao <doubled@leap-io-kernel.com>,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: hare@kernel.org, yjzhang@leap-io-kernel.com, kezijie@leap-io-kernel.com,
 baikefan@leap-io-kernel.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261230083443.464248-1-doubled@leap-io-kernel.com>
 <20261230083443.464248-6-doubled@leap-io-kernel.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261230083443.464248-6-doubled@leap-io-kernel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 17:34, Dongdong Hao wrote:
> Logging unsuccessful SCSI I/O completions at warning level
> can flood the kernel log during error recovery.
> 
> Use dev_dbg() for SCSI I/O completion details and sense data.
> Include the CDB in the debug message instead of printing it
> separately with scsi_print_command().
> 
> Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
