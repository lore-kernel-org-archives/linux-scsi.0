Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306372;
	b=ihltVema6Ek4h2SmZjJsKuCweea4QdnB1IG0uhfcAGOoRAKC36AsnoPt4Cs4chMANclE
	 t8PW9oyjtC1AViZ7OFk1TWMtO8MlujHa//TI7vYX7+2/bAmtA6TZmayBFvciFUJjqS6MZ
	 Xm09U1iyXmuHMVz3hrXuu17OWVM2aON587FFLMm19KuRgklPMIpBmZU7rRl0DTlpzdq+y
	 Bg0xDFObmIz+Q6vx8jWNusgVpUFsnDGhWaZDsc+BHUw2GDtvJgExv9P2ylC98P0wIOPUc
	 3l+hvEKhFpLpRnlYmMXM1LVTeL1DZZFQilFjSH9CDT6i544t91jMWLB3hwygQ1MaWqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306372;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=UjYmwWCCVii2otd273CsTSSRuf5vfuZghMdyWkGw3no=;
	b=uS83ZRsYgDteEv4yj+bRO30ghqlALR0PQDiMBidF+jYvjJQ4+IUH0TE9bxhP52CJSnGS
	 1t/6vjoPsQ3AuwyWmi7lh+Lj7EfxfjfD5QDlbnJIEVx9r/wbIb4fpbdtFJ4JzNHKZ/UpI
	 +HJPnN2+iMpmW5y4+IqZOxmPdZqagXIXJqb0sY/5GJtx6aPFwQua92pFN8hfK7EuIcygu
	 7HFpeR16KI8MkGBheCz429zHku2ltXMF5leL5CJpcPhyuFmrcKk8DJlySGYTI/KYtoT8M
	 L/NgNNLWMw0ogCmu0wDmxh+zm7cop2iIVTGidXje9vs3pwh2FtHEtUB/6Aji3GbxpeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBkZcC9m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64403606A33E;
	Tue, 15 Dec 2026 03:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBkZcC9m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2E651F01566;
	Tue, 15 Dec 2026 03:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306372;
	bh=UjYmwWCCVii2otd273CsTSSRuf5vfuZghMdyWkGw3no=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=RBkZcC9m8wPkl3YCtICCRaRmnOOXV587TnZUgtBhe+EglbOJy/8wZ5qVSKNCD1EjC
	 yoSX7dX8GGxYjOK5ysHeQ/rBehh7x2IYTH1BnHUQDugn5IjYCNHgjPhpvEz5gQkEsh
	 kuG3M6Cr3m8ceo32N5EVlLCwC0rTkAcw7odRe2nmzKt28x/HZkxzAO6Qf4UiXHaHGg
	 CHKggv8lxEoynfTwVH9si93IOzfdk9T9mteWLuV62rkj4X5R2pfTZGooogH/6PmT1g
	 Lvq56QgSUk7kVilirsdocuI0SM8TNsjar17u/Yo6tO1db/iZKcrM2Y8rUPDMg5gGkC
	 TrOv6irEAEFfw==
To: Ian Rogers <irogers@google.com>
Cc: Kashyap Desai <kashyap.desai@broadcom.com>,  Sumit Saxena
 <sumit.saxena@broadcom.com>,  Shivasharan S
 <shivasharan.srikanteshwara@broadcom.com>,  Chandrakanth patil
 <chandrakanth.patil@broadcom.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  megaraidlinux.pdl@broadcom.com,
  linux-scsi@vger.kernel.org,  linux-kernel@vger.kernel.org,
  llvm@lists.linux.dev,  Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH] scsi: megaraid: Fix uninitialized DMA handle and
 passthru length TOCTOU
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261119170522.1516239-1-irogers@google.com>
Message-ID: <yq1cxr35hqe.fsf@mail.kernel.org>
References: <20261119170522.1516239-1-irogers@google.com>
Date: Mon, 14 Dec 2026 22:46:10 -0500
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


Ian,

> In megadev_ioctl(), data_dma_hndl is declared uninitialized. On the
> DCMD path, when uioc.xferlen == 0, dma_alloc_coherent() is skipped,
> yet mc.xferaddr = (u32)data_dma_hndl unconditionally writes 32 bits of
> uninitialized kernel stack into the mailbox command sent to the
> adapter.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
