Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534472;
	b=fhiuXVzRv2EN7OS382J0QhdAmoXnAYUb5UXC9HtPY4LUhSqm1oQxwC7D+r34FYp4DAXG
	 dYpUaOSPtjyqIwmWrz2I6Jb9adHorFyofo2++bkWJsJIH336mjPGLaRmeiuAGkgPJnnUF
	 8yLp45aCofSZ3K4R0QqvmyFuBhnZHQ68pWOqO2CHsQghdc/RWVMihDf4b9kZOmq5A54iJ
	 Rq9SAWilUw82rwoijN9nNF6bV9lQW/nMGc5sJXQEvAIlJfCV5f+M/kHTjuOXLgmjmuPPu
	 N3/q6Yj8U2JtJngNn1LKZmQsGfpuCqog9As7yT9e9bZek4ocFsEKnkvT+/T9lYDl/Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534472;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YQ160V9XiazD8S7sKeBxWRkjyt+Gz1RKU/piBIzqcLc=;
	b=MKhy62hN5LkayLGsKpBHmRqjIde97VUgzdxT6bfArRMPBTx4BPrQPGlkwd8ESIC+Cxo7
	 Rh0AXLBGQtSm0T/8vOyjMM5euzDaxcN7sbRGnVJFFDpyv9MwFJLo7jX5oKfbmu0OA5uC1
	 O9byDCvlxC1pe7bFsClJ6Rml0UrP8txLn0FqnZ77xs3ETVKp6aNKWvuO2hcGsmm+VWCYF
	 Z7TYMfgAyj/ascWhlFCKynFvEHg7T9kVUdYrYXqr+uSlg1GnIMvaeAuBtILtnHZhRXZgj
	 cR2AOk3ouXLcJbEMw2ORe1/RWjDF5SkBenRBWGhE3g9gUHjdvxtZHHTRNdOiQ4EhObA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1Vq972j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB69B606A333
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 05:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1Vq972j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16F21F0092B;
	Sun,  6 Dec 2026 05:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534472;
	bh=YQ160V9XiazD8S7sKeBxWRkjyt+Gz1RKU/piBIzqcLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h1Vq972jLMIt0pltErScbDnL6F0I64HvC3eSECPLqpzud/nN4djeZap1ojK0GXRA/
	 M65j56FjIYJdWD3jsmMbPkt6ub9j4uubomkVBya+40pidE87l1OcKXEYVZZLj5YxvZ
	 2ezYRWt+O7itwVYVb426KUFfCywf09H6Wo2eolelGdVnNbCawu5sDbWS9BGnxE6yZP
	 2mrPae43qwq27I1hT2ceYQQvS6pN/sfo2fxk+xaRuUB11jyanUWgkN8byPWIKK9o2O
	 y/3SCzMVNI9V0bz+lfGEsdnPEUutHiy73Q73n3lia5KiaPLUq8oRqeztuzq1vDTy2P
	 bilLhsNWuJwtw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	Niklas Cassel <cassel@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Damien Le Moal <dlemoal@kernel.org>,
	Christoph Hellwig <hch@lst.de>
Subject: Re: [PATCH] scsi: trace: print the CDL duration limit descriptor index
Date: Sun,  6 Dec 2026 00:21:05 -0500
Message-ID: <179598199055.702944.11296283689117966158.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124124137.146673-1-johannes.thumshirn@wdc.com>
References: <20261124124137.146673-1-johannes.thumshirn@wdc.com>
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

On Tue, 24 Nov 2026 13:41:37 +0100, Johannes Thumshirn wrote:

> Print the duration limit descriptor index (DLD) of READ(16), WRITE(16),
> READ(32) and WRITE(32) commands in the SCSI command tracing, so it can be
> seen which command duration limit a command was issued with.

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: trace: print the CDL duration limit descriptor index
      https://git.kernel.org/mkp/scsi/c/9e7b265835fa

-- 
Martin K. Petersen
