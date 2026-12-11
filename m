Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997281;
	b=TvjILJAdETpHa2ls5H0GIKNinSdD+L83XUnLnz8Oxb0V8So270PEJPG9FkU+OZ27silv
	 zYIXtRamrhqErtTNYrM4aGIkV1P2H1KwYiLKD1X+XBNFUdCIcOMt6wim7wmb7s2W+JY+h
	 B/kFbaxbpyio6gN7+433g/mRQxdH4RPE9DHeFcToCOX/1tLcQq7lUNHpFPkU4f2SSYuJk
	 K/jMkzt72onC/sz6ksnbIKP3GLQflmiWCoNzz5Dvm2BFXLQfENU6I2TU52NtQhbxZmfIi
	 NgiDCfFO6T3fyxF3Gq2I5BGl6PE8co23xwaKWhrNI3L3JQ01+bHGLWD6IEw21odUudg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=D+C4FwDrqsL/RLkuYNnIjb/K2l7Ie5BIEF8Y+5tHSW0=;
	b=EVDHz4S8g/Bo5twW1tOchsBiTrgpQSL68qvA9ad3gQQ6RPWkl25b3xQ0e6Ua2xXFal6Z
	 F8tfrFvH4sTL//iMe1EK1M//ocKEHelYITifnM+MVHHihSvn1q/+tPZQ9Wc2QK6zMyzjr
	 IjFGyGlsmYWdSRknsGBVjEEW2ic7fTz91wzH8dz+lyWYVp9AnVBSRdAxqO+ReRgHa0rMx
	 C9/JsvZhsJgub0GE16yf1uPLYS8H3t4yxCznVN77Tr4yS3VZt8Cde7os6bz5Jd2ynVlWr
	 gX9UMnSSeN/omHHSUVm6F03M3ZOxV8X9HKXn8Xp1jzYxFrwYEZ756bzS/o2I7dI/fjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azShfVZB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A4576606A31A;
	Fri, 11 Dec 2026 13:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azShfVZB
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CAAFA1F0092B;
	Fri, 11 Dec 2026 13:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997281;
	bh=D+C4FwDrqsL/RLkuYNnIjb/K2l7Ie5BIEF8Y+5tHSW0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=azShfVZBhiYh1iGwCErDdcxyLFJ+u2Y5KrZqR8DxUZk/m/CA0WzJU1/luOL4DqYPb
	 sKHGo6umkuSKVJvqP8ighfFZmM47RaMhZXHQv7kro4hoqkJFiTr8Ts+PORpCZPZpDw
	 VlXManbzKK3088uYMqcxZnvkvY+QUBpw9Pg9+U0uCDWq9qe9hGeV8dAVquQPXOZgx7
	 hAqEBiuTdDCW1anCEn0fMhbA5SAfG5pndAxAmw1Z7iD+wigcdivRSns2knxkCtY2em
	 gBiILAnDJmAdfOUgYln7irbJw/fGbYKDAHDwf0NDpGNqy5Oe0cqMTNrPcWEXS4x1jL
	 qt2erUDbN5lqA==
Date: Fri, 11 Dec 2026 14:54:38 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v4] scsi: ufs: dt-bindings: Add compatible for Seca
 SA8787P UFS Host Controller
Message-ID: <sldfdgosbywpmz52qkj4tac7kwsp7rh2rzpzghrygd25qjm6fw@tzh4mbdidnpv>
References: <89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com>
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
In-Reply-To: <89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com>

On Fri, Dec 11, 2026 at 06:29:06PM +0530, Yadu M G wrote:
> Document the UFS host controller on the Qualcomm Seca SA8787P SoC,
> where it is managed by firmware over SCMI and is compatible with the
> SA8255P controller.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
