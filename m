Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929651;
	b=ijVB0DTXY2AnTt+NpaaN4mq4GECdeoHal26OnNr0zynt0xk5f4w/xyWbQCUp4ALdftSC
	 B372aW0Y6Y1JL4cm0s/k/T114taFu3ZZEsN9JQwwWHX/LdpCLV8RWxlRmsRJscbcnHzob
	 2lZ1y30FnByPgSzMFXdUiAmQL62On5dE1azdnIC8zGP/mjC/gp5zYJuA6cyOaPB3KpBuE
	 oM4n/EZaT25Jz5z6x1okTuWdeGdVjOjyfWDb2YNYk9T/Qx2VkJQL9qphSFmuANVUct1Aw
	 AtADUQtv6rM5IeGyHNKw3qx2VvKyvTQ7TU1aCVI/kjiQ53iSxp+tjfoV6bShPhFlysA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929651;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=glI8oozhHOQKwWXCqB2QnK81qL591Bzpx5uW1cdnaUg=;
	b=bPi7yNM4ZPbnf/4jBVPimE19CreH+TPvRDqQYDAhDZud8enElwx0y/GnZYB/Flmr4KJ+
	 qN+unhyeJU+969l3plT5MHkYkjH4/CXAZSQACh7c1+SVfwiH56JV07HKp4L7unxPy6DTb
	 Ks9ePkbU2+nOQvcx6T2cl4uj8pc2SmN154xU7q/NpJalCUv1sqGgTIVkg4IaRREpP1D9M
	 bGlzu8hWGe+1Hmwj37tzyxOrA7jhR5A2eP5rMeK3ZHMyQeFOcGKRrQJuvvLM0836Nms5z
	 Xt2TRU60mxx4f7zn+wHfz0hsz/iRDi2AnyyssiA7jQQCsXb4Tw8oQVHX1pMYAqRb+3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7og5H4i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BA8606A31C;
	Sun, 29 Nov 2026 05:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7og5H4i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C8BF1F00896;
	Sun, 29 Nov 2026 05:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795929650;
	bh=glI8oozhHOQKwWXCqB2QnK81qL591Bzpx5uW1cdnaUg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=K7og5H4imQwceD1v/CWRnVgpUM8FkTiHudqPRWNLPSQyL2R/SiWE4T9HGPfwWEKsg
	 1klTxMS2WAoZrx476m9O124E0LCFCagk0jM6IABquJ4PzvtIeyPxHl/s5fQegS9b4l
	 30ntSYdzrAQQM9XAuBnWlMtzFfAyQ5KSwkDGDLV5POeJ//CU/QfRWnLBRHYuMYHGwr
	 MbnffcmLfgvPFpAIpVAnt/zsFoDk5h+kFy72Wjo08+AmYGzfU7zgGM9w6liKb0Sg7+
	 66ez7Er2aDo1/Y8CZyDVwwk1+YIQw+yu92LQnQxGYOIGCDwTouDLt9rWYR9Y9funPi
	 ZhXlY/12JvE3g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 71921392B1DA;
	Sun, 29 Nov 2026 05:20:50 +0000 (UTC)
Subject: Re: [GIT PULL] SCSI fixes for 7.4-rc4+
From: pr-tracker-bot@kernel.org
In-Reply-To: <170a0b5727e8d1807ac3da1c26e7e8b103d177e4.camel@HansenPartnership.com>
References: <170a0b5727e8d1807ac3da1c26e7e8b103d177e4.camel@HansenPartnership.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <170a0b5727e8d1807ac3da1c26e7e8b103d177e4.camel@HansenPartnership.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/jejb/scsi.git/ tags/scsi-fixes
X-PR-Tracked-Commit-Id: efd68f17acca65f581b9f2fa9ba50c8643ab544d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4f069ab1ec243e6b60dc438772905855c60774e8
Message-Id: <179592964900.2172772.9663948481819449219.pr-tracker-bot@kernel.org>
Date: Sun, 29 Nov 2026 05:20:49 +0000
To: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Linus Torvalds <torvalds@linux-foundation.org>, linux-scsi <linux-scsi@vger.kernel.org>, linux-kernel <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 28 Nov 2026 23:43:11 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/jejb/scsi.git/ tags/scsi-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4f069ab1ec243e6b60dc438772905855c60774e8

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
