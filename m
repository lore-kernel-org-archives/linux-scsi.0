Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594669;
	b=bQgQjwyFDhcfxr28LJbFVjpttU67VSbERwGDlzmQJQ8Qyj8rGQxI/WWdxPLzA8zSwLwZ
	 FaUjZ3gtRpZYY+MRL3Rgx0cF3cQMKfoFuABSEkx9giyA60VFWYjXjZ998iCm+0+wh8tSo
	 VqsYR/vjKAplJm7FfPkfywX5BZ+24/8+RkKWJ7AweDZ/HAKMVieFv6U+2rici9yq8jpGR
	 n0TTlrzwbEZjSILEd8kpTiFD824+iiXcjgCWF6FTfJW9EwNgRAQzce49nh2e8qlvenSDC
	 kE6F3H+psfwDr2ZnAF+B7HwpkZQFNTcAETs/FwrNKsZo8RTWSVrJkrPeUy2jT5IV0rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594669;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Z369mZhlbHOzG0B7rXv8P0+a9u31Aczk/4EG7kE/Xzs=;
	b=m1YetyPHYROp5nJHrDKZvSPdO9oDiu8aXMvNK4ViMC/P7cOjzsHccCfcprnryrlDsiiz
	 SpdMUX3KzkYPVPGw/FlvcyKDarjurFAqy3dPI43WHZF1Ta+mD3VexhEYtiR4r16aoY1RY
	 nBkONJAZhqLqTSjyj7F02JH0S0sjoMm1R7bQp95J15LeNxtkfCmeWPfLo9TnJ9s6zJY5v
	 lLz7TT0/5AgBUn7stzpT+sHFx2U5nRcgxTFBaAeA1uF+J15kcVEHYqpzybpFUHYYVcAfK
	 5BM0PgyVzhTw3pUDgJljfXZTBmf/CwH6NhmkhALL3K9WmGRq0xnQEUxTAN2Y7pXmQ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOuN0LfC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDC8606A31F;
	Wed, 30 Dec 2026 01:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOuN0LfC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB441F000D9;
	Wed, 30 Dec 2026 01:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798594669;
	bh=Z369mZhlbHOzG0B7rXv8P0+a9u31Aczk/4EG7kE/Xzs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jOuN0LfCpk3aeo7pycE7fKvZh0zTL9hQhVIxSreZtTdEeqVmXUpuImLjuk0CbrNxR
	 DJruejNng8q20RIY4WMTa/6XIUB8L0ZAk+uZNCFB7HTeXLIVk2FccbZQSRufpPEezT
	 wXteaXY7baKKSfRDUfk/BPcZH1fEbnxeWduTUXSgCbR4i0i7ZkPOg37NX8P00VOalg
	 icGEpgnXQbfQ7Pp/eFLjjaaXttyrYRReeaJLDggBGC0LbgPCdyWxKxNvU+AqufzHhI
	 E3G6RKefczn1veT07qNHf46YAmIb5GwNw+PTXOZ3yHEN+hlJINOz4Pw3LLNBEOK4pY
	 1+hzNNwm2UnjQ==
Message-ID: <0c917c0d-95cc-444e-8a86-50a429a8408d@kernel.org>
Date: Wed, 30 Dec 2026 10:37:45 +0900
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
Subject: Re: [PATCH v2] scsi: leapraid: Add __must_hold() annotations
To: Dongdong Hao <doubled@leap-io-kernel.com>,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: hare@kernel.org, julia.lawall@inria.fr, lkp@intel.com,
 yjzhang@leap-io-kernel.com, kezijie@leap-io-kernel.com,
 baikefan@leap-io-kernel.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261229151227.381038-1-doubled@leap-io-kernel.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261229151227.381038-1-doubled@leap-io-kernel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 00:12, Dongdong Hao wrote:
> These functions already assert that the caller holds the required
> lock. Add __must_hold() annotations to their declarations so that
> Clang can also check callers at compile time.
> 
> Verified with Clang 23.1.9 and CONFIG_WARN_CONTEXT_ANALYSIS=y
> that the driver builds without warnings and that removing the
> required locking triggers the expected diagnostics.
> 
> Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/r/20261228075211.y6nyHgxo-lkp@intel.com/
> Closes: https://lore.kernel.org/r/20261228115505.Ap0ylG3X-lkp@intel.com/
> Reported-by: Julia Lawall <julia.lawall@inria.fr>
> Link: https://lore.kernel.org/r/cfb0c1ee-bbb8-222b-d8b9-e691f8540e14@inria.fr/
> Link: https://lore.kernel.org/r/ffed0ee8-d11c-c315-24d6-2d0087f12512@inria.fr/
> Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>

Looks OK to me.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
