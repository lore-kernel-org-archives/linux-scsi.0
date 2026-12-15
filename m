Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307072;
	b=t1kfx4dqgH+q3pGonGhLybl2CBhtZTDBnOEOn7DDXreCJBOZOZhpPK/HAt6PP8Ng9voR
	 1FDd3tre07DRzhyZai62cBTZ7Pmfs5CQMVtsTqj2FZvyukm9sKBZjRDgqdcUnKiRb6vtR
	 2PB+OMDIUxLFSSMxTYebZq8+uFWBhDBb1Ni2Pxq/NVs7c7Q0XjyTU/60nYc2hja+8D/Bt
	 QZKPYcdeyVN160aUwIiW8BOyBchVbun0s3phqAuQbpBpv6A+4f75CDPckF0dKYvnkZuc4
	 JPkLJ3iNAVfygS0QZ3+Nx/cd6Y7YYoJF8BuEoIWZF8+t4PWkUrhOogth6ZY58RQVsww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307072;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=AELTdVM/FMP/DHXGHKaSUNvoHlQA3rJVqcxYTGhVtg4=;
	b=EUu3Zfj7FtNJwqfaCS0Toyl7U3yEGQrGva4oYLr2E+mVwNtH3e6aNrLAaGkjl+sPfiaV
	 yaHhj7dipahM4D5VaiqJI+6Y1bRZ/nCIzZVOPEyBVB+sJvmQKn/TIvl3wYhgaerYako/Q
	 Iq4+6r8X+JFlltBxLW1+gW0Zyw66OM2WYZ/B/MtMJRg6HSUXAT6buDnwpik73oUPu255G
	 XK81GyvjEY+OgSwZciZRuMjAAAoAspX2KqUI9ktUme3Q3vxwWj8jWRB3lx8UxEwYgysCi
	 saCHijpHbWWUihYzq3Wm3HrENQcVJOamIMNOMiCzF9Bz+8mIznYeXO5BGL6fdqmGSBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Saae2hqo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4544C606A31D;
	Tue, 15 Dec 2026 03:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Saae2hqo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85A0C1F01564;
	Tue, 15 Dec 2026 03:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797307071;
	bh=AELTdVM/FMP/DHXGHKaSUNvoHlQA3rJVqcxYTGhVtg4=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=Saae2hqoeKB119TMzzhCxuISmhBCN0mAyJCd1hzaZxV+ZAiSFXbxej0WlDz1FY105
	 Xqb9ueiTRrLAEQ7Q2zgWSPZrUwSVK2LCRZyLH1UjHC27eAkuTGwk1dLfWUp2wcf7/h
	 hivf48afpEaVgO1Xm6dZWRliDSuRzuem8tNQzrklji24RLSRSzIDa/itIBtK7H8YQI
	 QvTcGxnTW3wn8J0YtLd5S1c5BCHjCxNAjPLn++hoVp07I62HYuSB6k+bDaKwu3Kf0C
	 8FMM3TKW+KemSfOc0/YFdchvLiQBzmAh3Tmlr//dx+AV7XHcBDdfqN5jxLb7/R+MD7
	 1jJA6Bhnfzk7g==
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Karan Tilak Kumar <kartilak@cisco.com>,  Sesidhar Baddela
 <sebaddel@cisco.com>,  Narsimhulu Musini <nmusini@cisco.com>,  "James E.J.
 Bottomley" <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  linux-scsi@vger.kernel.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: snic: Disable the devcmd2 WQ before freeing its
 results ring
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261124180234.400564-2-oss.patchbox@gmail.com>
Message-ID: <yq1v74v42ml.fsf@mail.kernel.org>
References: <20261124180234.400564-2-oss.patchbox@gmail.com>
Date: Mon, 14 Dec 2026 22:57:50 -0500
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


Yuho,

> vnic_dev_deinit_devcmd2() frees the devcmd2 results ring before it
> disables the devcmd2 WQ. The adapter writes the result of each devcmd2
> command into that ring. When a command times out in _svnic_dev_cmd2(),
> its descriptor stays posted on the WQ, and snic_remove() ignores the
> error from svnic_dev_close(), so the adapter can still complete the
> command and write its result after the ring has been freed.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
