Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625354;
	b=GSQ8N9ybf6PHbCmj6fCdJZNqVjI9R6wjb/wc9O66CW91PskhhatUtnPiJqSakoRzC3u3
	 1lYyAxhoCueTE5sLNYw+oW4ZaOWPb9QcAljgTReFLn85AVN5y7Zq50TP8hsQb/318Fgmv
	 xiWl69EYGKXZC0WdgXvzmvhzlouAOz9i46WWfzNN0fANWLePE40p4/0oR5IXVa8yPjMrF
	 X559l4lldld9iKLELc/L+alCzSc/O8uDogUsunacyAI8yw4o/xwx5fgidb7Qq+PguU/kl
	 KuHetUUfpYri5H3ZVXTt4wRnxhbHoaQ/8Dbzpaxqud4n22FoelXGncqpCfBsMBK5E4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625354;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NUqRlwXwJatBGnT8wVgK1Mlgkp7fGCX4dOWoZOr0ibc=;
	b=HFN54RzjaXNMi9cjO/YPFP3qt3dg5WOM2IQgIPWMygnklmzIwkZKa0rnPuBrU3SVoc5D
	 s09Acx2gl7yRIfAenq6tv4IBCdOx2SEhj4g/7q1YMf4MgaFnj4bYxKtZNhvaEU3FbKbOo
	 8wxGeoFY2KE2EisoCA+bapapYGsaSzVbtsfIQ1w3HW+eDQ/m/wNXUtePKWl9r/Eoq/qUa
	 asWXgeUcWwctSFD7R481aiufWsizq8pZTiBkmVo3j/QReghWTG0TgGdji71uLLcaVkV0I
	 H/oATqGPsO3JR3bZoxNMuhlVGhiBwiNpuZqaa68YdpDMDm2VcB4oQSSqwmwHa3A2xRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yea7FG2+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84E1606A31F;
	Wed, 30 Dec 2026 10:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yea7FG2+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39D0A1F000D9;
	Wed, 30 Dec 2026 10:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625354;
	bh=NUqRlwXwJatBGnT8wVgK1Mlgkp7fGCX4dOWoZOr0ibc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Yea7FG2+NcVPtip3BTo3NU1PJKcxtWAU+Yc0qABt3HsqtaWkZit7F3zaJigpQ6WBA
	 wSSHP3VtoVey2EVaveO56jhxGNtIm+8bzlybFNlSeHYc5zJOn7Qx6Hmncmyqs/aJcQ
	 vONDPwuCw/inRW23whi1Ze3uOBrH489I2i5tbMYprsXMc1HD0/XsX0z2aiwCKHMHSE
	 vdxrQxvTP5J6orCuYodeCk7iBLEdmsRPdzp5O6LswN5Kyte/R+ymoWfDCumrFkp4tC
	 UhBmIazVA2+0LNTOoqKnQqqO+DBrCxoCjMc3abWOSUtZzawIwbkXYd2dHV7FgncWtl
	 umBRfKfaIFySA==
Message-ID: <5bb71cdc-9508-4134-b675-5e4209c421b5@kernel.org>
Date: Wed, 30 Dec 2026 19:09:11 +0900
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
Subject: Re: [PATCH 2/5] scsi: leapraid: Fix MSI-X CPU mapping
To: Dongdong Hao <doubled@leap-io-kernel.com>,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: hare@kernel.org, yjzhang@leap-io-kernel.com, kezijie@leap-io-kernel.com,
 baikefan@leap-io-kernel.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261230083443.464248-1-doubled@leap-io-kernel.com>
 <20261230083443.464248-3-doubled@leap-io-kernel.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261230083443.464248-3-doubled@leap-io-kernel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 17:34, Dongdong Hao wrote:
> The current MSI-X reply queue mapping only considers online CPUs.
> CPUs that are offline during initialization are left unmapped and
> default to reply queue 0 when brought online.
> 
> Iterate over the entire IRQ affinity mask to ensure that offline
> CPUs are also mapped to their corresponding reply queues.
> 
> Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
> Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
