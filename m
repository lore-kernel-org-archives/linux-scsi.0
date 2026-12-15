Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304592;
	b=cmNvJUqQTj5znKL/nHmPDje9ZYvSkbfogKiyvlqsQrV3RQNm7TGpVE1Eo5HsztPbfaEK
	 1Ccc2g1VT8r/8BoqDJ6W+ZuH+qFlnGproRPACDhjm8hhPgiWKFy5swHIh3Tp578zs4mfe
	 pPt8V/gYtcmZw/VpN0Z8TdMHV99vUa6rRpygdMb8LH3RaFD6ObcRnOvd2KCdEh8ujOQH7
	 7LgfY1p+OR0LnHKqUPi84rdME3ytea9/94wlL4fEVsk8u94QAcmXaQ3B33I8a6avocLmP
	 Kmf1mBOurjFajX4T+FwerQUbDEO2eguD87NDhXYT6QZSaj4odptnyWvXGC2WMb8f8eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304592;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=ZI5CTlcQy/s4UB4gSyZE33if7ANggslEEx+8i6z2d8U=;
	b=PsCGw9ieSNNyxZvN/crFOziKEN9SwQRsM6HcLl2HO1gtyCkDSNT1BbMz3rRB/Js4O9t+
	 u3K4ZYlqtZWZUCBB2oGlrwzKcxmC2FhXbr01a9XU2Kmbr7D/i8MAyuDh9A/f13q21LeZw
	 hL6gt8yf1nRItjTqFLKW5tnUOuSlWiDIzHhHYU6m0OsrHV5Bjca1KBsdFsUBncDM7UFDr
	 nxGr6B5bbeynh5vQtd/scvmE/fAUB82LxFhz8ZYhSi7J6xXplSGRS4CY3VBy3ESrAfhrb
	 LpOghK4KtLB1ZqyyDRUNjJekOFuP2fvYoMMJvrzcP+fpujKP5Nlqw8ybLvdC9wYDZ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ni7k5y8H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BC9606A31D;
	Tue, 15 Dec 2026 03:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ni7k5y8H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13AE81F00936;
	Tue, 15 Dec 2026 03:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304592;
	bh=ZI5CTlcQy/s4UB4gSyZE33if7ANggslEEx+8i6z2d8U=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=ni7k5y8HRbjzAVFD0FOsafckTPSmfRL46+pE4usBhv5qVZ5IIrDet42JQZx7Rlsq6
	 0uFo1Nt/kS8yfliU5jXXbQu6ZZHn9dQEEmaxtPyASEFyYHA9loo/tedhpGHWjwAmiy
	 R7j9GTr55LtYyUEROmn7/q8WvDnl33JEbAxEgoBtXXiaQA9vpWy1q2m1A5ODZjkkoR
	 nnDMoo7EGxbwH00lLFzbiCfxHDaXz4jH/2dyRPrNYa6/1UM5p6oNQlp1TD/t4I9AxY
	 YcK1+l9Kv2DRm3i4JwVxCREoYMY4M84oT58SjvIymORSpjqfAyVLSyxbtVIsNgHY7+
	 Jn47XE2NdTFCA==
To: Ajay Neeli <ajay.neeli@amd.com>
Cc: <mkp@kernel.org>,  <James.Bottomley@HansenPartnership.com>,
  <robh@kernel.org>,  <krzk+dt@kernel.org>,  <conor+dt@kernel.org>,
  <alim.akhtar@samsung.com>,  <bvanassche@acm.org>,  <beanhuo@micron.com>,
  <stanleyjhu@google.com>,  <peter.wang@mediatek.com>,
  <can.guo@oss.qualcomm.com>,  <sai.krishna.potthuri@amd.com>,
  <corbet@lwn.net>,  <skhan@linuxfoundation.org>,  <rdunlap@infradead.org>,
  <linux-scsi@vger.kernel.org>,  <devicetree@vger.kernel.org>,
  <linux-doc@vger.kernel.org>,  <git@amd.com>,  <michal.simek@amd.com>,
  <srinivas.goud@amd.com>,  <radhey.shyam.pandey@amd.com>
Subject: Re: [PATCH v5 0/2] UFS: Add reference clock support for AMD Versal2
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261211072223.657495-1-ajay.neeli@amd.com>
Message-ID: <yq1h5gf6xoa.fsf@mail.kernel.org>
References: <20261211072223.657495-1-ajay.neeli@amd.com>
Date: Mon, 14 Dec 2026 22:16:30 -0500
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


Ajay,

> This series adds reference clock support for AMD Versal2 UFS.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
