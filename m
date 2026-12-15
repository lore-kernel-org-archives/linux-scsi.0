Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308067;
	b=Y1PueIOQGtxwsAyQIrbHDtBbazefReSN8nuD6wk3Zr2y+LnTEgyoyfebcm9rfQnnkKWa
	 9sSV56UYAMiwJdfBRHV99JEUHNsdNib4WXLnkSwUJBkoXLQ6Q/QVJgNjD2Nu0KMGoKvQB
	 uVj0ZpKyInzVc73xVnBmccgMsOs6b8mDIAYR53s56uHVAkOgTFix0pw/EjJrqjxC2YtNa
	 aJPnfS3z7mEn7eXUsPHefpdhhXZohtfpqg//Fx6cXo9DjBW+hiseQW9876x1EKzMaHLM6
	 bG7ppsqhaJOMwYIG1zf/Qu4Z+IdSSBnZFTnj0WTjQCmJxki8BCyRaKniz4tYnkT9tLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308067;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JhLtSZc/8it4obwfc7Ey1ENJE6V5VNGCqMUSTT2EXLQ=;
	b=WQmzQ2k7NqwEKV0pKUYFXxE9ZLicQ8m0ioFps1+mMT4UzDxkdFawDN2fE9NtPAcbx1R5
	 +5uek24A+um+wU3ae2nLLchZKvDzGps5/uX2OIsPaTHA+Qhz31G27XQ0QexC6f05Yxv8O
	 ate998REHTnl3+9Oo9vzSQ7Ja1+sjWJ+1Rgk6uW8gOl5lxz1hNe2Q1e3rYWPvbDXwK3Wq
	 FzRQNmhCxvDevLDSFGAL8B8NPUcnxBCIa7/sXu79JxDETaCQspqGqjI6QNcJoz7+EmdCb
	 0VVqZpEFSvzwj1wJUZ4HTUYXzE1Bc5EzEk3HHx1E1DG+mRC/Uryv9V47NkhAugGQ4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZwYDa5+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4747F606A31D;
	Tue, 15 Dec 2026 04:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZwYDa5+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3CB91F01566;
	Tue, 15 Dec 2026 04:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308066;
	bh=JhLtSZc/8it4obwfc7Ey1ENJE6V5VNGCqMUSTT2EXLQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DZwYDa5+ZBe1nYi4buPr+07VVHX0tuPe+3De75pskziwKKDDp6HxAjX0HQ6DNpbdn
	 gFmCYMFPtTrVT6FaDV/4wqqibsdfGnF3tQuBvmqGhqhoGq5Dcyr0vYy/COXVamAN9F
	 zxCxn1J4YeXd6S8kB5gYjC0WBknBmpRxe9L/leexzuBX46CZZ0F0i5UZOfuSR403eH
	 Ezss0B0m/6YHX0ajvExSLm4W4Bv71j5k9sj4AZJNV3xru4NYH3gRSDOYFaaOaCOTEK
	 WCz9oTHVm3piKlcmxiIUz63jwq5mmEim8xHPkM95N05Lbm/Xy+YsMudn6VFr3ub+th
	 DB4eLF3StQnCA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: hare@kernel.org,
	Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	James.Bottomley@HansenPartnership.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: myrs: Put the SCSI device after logging a physical event
Date: Mon, 14 Dec 2026 23:14:03 -0500
Message-ID: <179730176508.1442515.14948144913385217343.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112071752.154639-1-zhujun2@cmss.chinamobile.com>
References: <20261112071752.154639-1-zhujun2@cmss.chinamobile.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, 12 Nov 2026 15:17:51 +0800, Zhu Jun wrote:

> myrs_log_event() takes a SCSI device reference when processing a
> physical-device event, but does not release it after logging the event
> and updating the cached device state. Each matching event leaks a
> device reference and a reference to the low-level driver module.
> 
> Put the device after processing the physical event, including when no
> host-private information is available.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: myrs: Put the SCSI device after logging a physical event
      https://git.kernel.org/mkp/scsi/c/722f8a8ba0ca

-- 
Martin K. Petersen
