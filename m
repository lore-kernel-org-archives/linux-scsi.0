Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168609;
	b=io32C5KeBXAnDPPfoYZNBotP00UBE9MdALL4M9dzPTC14qRLKDcXxDA1lkA5heKW2RXJ
	 swttTkBelxvX6aZzPXNx9AKq1DLOl2Gyp18EKRpkgBeAHb51koYQIV+SsHCQIfX8akODA
	 8PpwRDcWtEjhiv/3hXKzmW+F1k5IFattpDHXhbb4didww+gigWzbk656MDCtYsBFahvix
	 yGk3T6x9yGKwKhHzsSeLE4jBrPwW2lzMyzoJre7N/ky326j7K5E2zyTYBvsvdCdstZQf9
	 610aBYoGdHC3rTfpi8BDG3C03KGR4GrciczpZbasf/yYcQh9QGHIeP4rjoABDBHcW+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168609;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:References:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Df4sZgqCVsV97Kqr6eGXqBGuSsvfpPCa8DpGgW2qsR8=;
	b=YRaDU+5zg/dejXswqORuzVO6fRyyTD2W7/WmTya8f/bOi2oJViUWxXhbvyFRZsYBnDh5
	 GSSYYy+LAL4o8AhSsTKUeuGp/Q8q1KaBj1J2pCNGpHthRN1Dobo5KNIptnvJsON6URZKk
	 4DlMtYoy9zJ3Hgsso183O3oyvpwymmrjOyWVNLUkPw8eTyD7TrTvyOh67Ti628KQobXAd
	 mLK5yUKV/VOApx1AqncouccukAwtoUqTKAWqo9icItdn+l8Wk4B5GKZaLjm2DfZ3Vh/kX
	 QBxf+FWXcBfa8tDeFCG/xGowt1XuMskXn8ORhVaLphhCXcXh89vi+zmP8MKEwvdVdTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EM+JL6Ko;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09862606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 03:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EM+JL6Ko
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74DD71F000D9;
	Fri, 25 Dec 2026 03:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798168608;
	bh=Df4sZgqCVsV97Kqr6eGXqBGuSsvfpPCa8DpGgW2qsR8=;
	h=Date:Subject:From:To:References:In-Reply-To;
	b=EM+JL6KovKAF8I9VxGS2UmGomeUW8LFmhHuUriZD8OyNO1VOcpzVRnqCmhRledu/n
	 RcDs77hDCE0VSoa2P2gv8sP+NLumP6LDfIY5yGL68rkuD3DOgKaenvHDF8ZOEH5amw
	 wSHE8TGwpZQoXwyC8pRF+bGXtCJXko9kyDfkjGQRTWUYWH3vvbgzKI/PgPorEkhnzk
	 vPulZfVgvLNR938wU3KKIzT38BqgeVmWk7x1T5gwXZGf+rX4KmN/6JHYAev9sya4FW
	 gyGY3nFnbTduZcaM1Iw4+4tsNHKGTgYYWgo6pkDEA6d89OQOP3C/wOXZet5sW4XGfT
	 +t5I+jQKz+otA==
Message-ID: <11802346-2794-4d14-814c-6dd60d872de9@kernel.org>
Date: Fri, 25 Dec 2026 12:16:46 +0900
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
Subject: Re: [PATCH] scsi: sd_zbc: ignore depop feature if modify zones is not
 supported
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
 linux-scsi@vger.kernel.org
References: <20261225020233.985801-1-dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261225020233.985801-1-dlemoal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/25/26 11:02, Damien Le Moal wrote:
> Reporting storage elements without the ability to remove and modify the
> zones served by a defective element is not useful as the user cannot do
> anything about the defective element through the kernel API. So mandate
> support for both reporting and removing storage elements. A user can
> still access a disk storage elements health using a passthrough command
> if remove and modify zones is not supported.
> 
> Fixes: a436866b2092 ("scsi: sd_zbc: define storage element management operations")
> Signed-off-by: Damien Le Moal <dlemoal@kernel.org>

Please ignore this. I will send a v2.
My apologies for the noise.

-- 
Damien Le Moal
Western Digital Research
