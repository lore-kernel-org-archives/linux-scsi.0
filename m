Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303794;
	b=5FmlHNkNdt7x6XExpoRmh4CE/F9y+18NQs9g22S0XqIpp19DMAk1MAJVSs3JKf3LGOGD
	 ZoqzwTUf9AQ9kuUc4oLyZayBlOk5NbIHqosqSsQAE3Ch9DJKJlkfR5KWs4diK8a2E7H/s
	 hcnPK64Ru3Y2XrVCsjqaumaiU5DtPJSS9PfqHFNIuYDgyexnZfvUcFKncYIbzCuiUOFfs
	 fqA6U8Jy5zta1zy7LT1E9ZL6p8Xh31/50Pv/I55V8OBvrAPnWgYo4M2dSUb+zLz1XVJ+h
	 rBrUbgJqdCJ/dzA4pZQDc46ukJqE/2pqr8JoOzYzRZuRLRz4Ldzhqlg0fT9ArS+vIYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303794;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=xIShyXPv+tyNwM2U5HnXtq3zqrVdJj3bg2XRWsiCu7M=;
	b=JBjRm/E4WbMcpICi6m/U77QQS6usGIXbfBBSkMWKfuPGZ9jVAIPVug1rQJSffdicZoK6
	 gya0d2mxhiPx/pErtDb3+3WOfjAjVfDGCUtOfiUq3KwhW2kxPwDbhbNXlNztRMZatISUG
	 Nr3Wh2ECwwBPoa9KVF9gHzm0BdK5vHZymqPmZy1grjgwWrtOkKwS3JB10+WV59eibSnta
	 NT+V0oGvG54fw+EwecO4aG4/dX62Deo/ENwb9DMqDTNl9WVOSehvLIl3OU3+ps/HRL+Rs
	 fh6qbQVV8qhVr8Jj3iL/wgWqF/Sb6T7jzqzlQ/2RrvDWnmTHY9bOlbtdFkXWoJ6bXSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clUjkNVt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A5A606A31D;
	Tue, 15 Dec 2026 03:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clUjkNVt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85EE1F00936;
	Tue, 15 Dec 2026 03:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303794;
	bh=xIShyXPv+tyNwM2U5HnXtq3zqrVdJj3bg2XRWsiCu7M=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=clUjkNVtkGlxjAkp9Co7DzHcxTITqFXQWKJODLpie54tJ7hE8mUOVECHW6L1kGiat
	 qZqqfVtvZFGr7Y2L1mmR+T6bw4ihryVQS25/ljZAJSTcwJyNA9ZARi6R2SwEZEKtN2
	 2uMWynxrCjuPrQbIYn6qNgbTOEeKOW8H2ZtxgnAHBs7T7pmwFd7f7Lg6+tBITCGy1h
	 E5ZTI7ZHhatzTF19HiBIjVUrLNrrH0cOLRTaX5S5xBw2xTcINe+aaKD1l4nt7Hw3t6
	 NRid9f3cDgcdv3j9XaAKxWbbjRHWTkBdAnN/ZQTNXuJeQI2633DcUbzk/ci2OpY9mM
	 fmPvFE/yVKI+Q==
To: Po-Wen Kao <powenkao@google.com>
Cc: linux-scsi@vger.kernel.org,  Konstantin Vyshetsky <vkon@google.com>,
  Randall Huang <huangrandall@google.com>,  Alim Akhtar
 <alim.akhtar@samsung.com>,  Bart Van Assche <bvanassche@acm.org>,  Bean
 Huo <beanhuo@micron.com>,  Bean Huo <beanhuo@iokpp.de>,  Stanley Jhu
 <stanleyjhu@google.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  Can Guo <can.guo@oss.qualcomm.com>,  Peter Wang
 <peter.wang@mediatek.com>,  Kees Cook <kees+treewide@kernel.org>,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261209062318.3749399-1-powenkao@google.com>
Message-ID: <yq18q1r8cv0.fsf@mail.kernel.org>
References: <20261209062318.3749399-1-powenkao@google.com>
Date: Mon, 14 Dec 2026 22:03:12 -0500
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


> Single-shot RX FOM measurements during UFS TX EQTR can exhibit
> run-to-run jitter, causing suboptimal TX EQ setting selection when
> nearby settings have similar eye margins. This series adds
> configurable multi-run FOM averaging and full-precision FOM sum
> ranking to TX EQTR.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
