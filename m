Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408878;
	b=W8nT8JaCfIpbNxblruBPonW+qwSsCFzIET8UeVs8mSoGmjLP6cUjrM7n+siorOCNl0TK
	 r/I+9lxbqgO+NuccV9zguSjHZmV/v93vuyIAEXfxIPNsF6UDIuBCpESj996ldhbbVmoM7
	 e0Vl0MqgSwKqtHoiy6G+TlOrk4R0hO24SEKuAa+/CzJAhpPrhchKBlAyAuBimRu9nntu8
	 qHNuNv2mh0/pL6tRotwJ2kyrYVsNBOTSBsLj3MkgUbLCdGMO5oIN5PaQz7tpXWGlO3pTZ
	 lLTJeWCno8AFkypAbOi0PGh87tpSGgiowecP1EstS/lpKsZMHMEcwiteoet91A9LFUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408878;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=brOEIkQC/DgH5+UB3T0TDCNhJz8tXXex5zq/jWdFQWc=;
	b=02pGOZETwB0QoEjqtYb6CleuWxj7nyNGHjpvdh4TL4S6ZeL96I+UBA0OQiZ/i3EMSlzl
	 Z8OmazATNRL3nxgWnBBDlsx2d1iLRFn/TrMRD1Ak1nMisvW7BHsmLHmz7W0b699AkKtL0
	 rF85iziVc5iqEDGPNFGhR7TIgjJvfGN8NjrtMNMYLwx58OpiJ1lucnca+JPtXVlc9nkbZ
	 zsgzaPttfrjsqUOrwCEGG4XTBHsXlXWV1g8t0PLJ1abn8cIuCGp/c4eYyVBs5aSdxa7cx
	 917egWS5/sgOQBZlqRjHwUBVKAAbGb2rudNaPbgqjUkrnYRMQBUUBAyGBRezGWSzN6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osFb0NGU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25C0606A31F;
	Sun, 27 Dec 2026 22:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osFb0NGU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14F541F000D9;
	Sun, 27 Dec 2026 22:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798408878;
	bh=brOEIkQC/DgH5+UB3T0TDCNhJz8tXXex5zq/jWdFQWc=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=osFb0NGUS7130lAqO35wYRW9sD/7jIiS4iPD+EPK22iH4+KijJ+NWPnvk8XHu071W
	 PXvGMlsyqIDQx8LwfZF7392KKY3WNFBZmI0rx2iX6KcZVR+i/jmUVqukUBhAQZ9nsL
	 X/BMUxKqRzc0amLrFDlPGym9d7tgfQuASFzLIg+hi6lJxzzr0+CirT4jroC5X5mes+
	 i7eAkUQCScF0ieznP6RbE1YQrs57BRYuFyrO+MINaJGKIups+w76Xj6SQDxmNbS49V
	 8ey4+dOT859LhoNUdluR8/U7x8yF/2a+dfcHnGSkxyCu7lAtS4+Ly6DKoWQhjowqaT
	 q2gdDv2uq9IFw==
To: Jia Jia <physicalmtea@gmail.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,  linux-scsi@vger.kernel.org,
  target-devel@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] scsi: target: sbc: reject protected WRITE SAME
 before DIF processing
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261212125313.16890-1-physicalmtea@gmail.com>
Message-ID: <yq1sdzitmc8.fsf@mail.kernel.org>
References: <20261212125313.16890-1-physicalmtea@gmail.com>
Date: Sun, 27 Dec 2026 17:01:17 -0500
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


Jia,

> WRITE SAME carries one logical block, but sbc_setup_write_same() passes
> the destination block count to sbc_check_prot(). With WRPROTECT set,
> this can inflate cmd->data_length beyond the supplied data SGL. A
> protected WRITE SAME spanning multiple blocks produces this report
> before the backend is reached:

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
