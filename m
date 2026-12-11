Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956645;
	b=TQePjW4Y0Nf8QZUVweHdRkXFsiS4IaNItEg4e84KlusIvvgfPtpQ1SYczSJ8+FZUfPPd
	 DTUtvZ+3WsGIFKwstbuXc/usPG+9+ueaT7DVcc0YigPCasmVaW06xH4/tb6JEG09jqD60
	 EiIZ1sGRvU7qYSVhBfN/qrjO5HJ8uZSM8NKwnExBI60ilVVg0tgqlNYLCdxIG0s3/IlLb
	 z6II3GJaKXecQEjC+vn8VxP12fnpCsQwDkJRU8mfLSAzQ7Mi5aQoYq0MijkrjZ179ShYE
	 b1gjjNCFT1MIpLAjQGn1m67Bld1eoiG1rNE0ABBQaxdlfKuitFpqqJHPl+f1Ubc3TbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956645;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=U6U9ynnzQktHdJOxjzKaS9E/OdTJb0lw1cvtS3/erwA=;
	b=cV3ZZxHlYxSuoZn2Jxj4QXlu270p8MHkdSYliCdLLrkA16QCxGwKqSI03Hw+k54i00lt
	 7Em1WFjdM/qS+BAhgJHXj0/V5pHf4Tkkh6/dBGkmsmEmqFRhhhC4LuJiu2WJFFbweP3if
	 J0JcphjZ5EgEOxFZaLFA7oXdH0jAbH3w9sXDyvziKyD8VIBKiyOxoUABkaDpbLO3HfD5k
	 HwrKHHiyN+uJNjQzDbbvyQuBlAFJ3vC+XgPz1CN5F9aGq5MIj/7FAfw8XHFPRzSeKvRqA
	 vQKdIpFnZv0+28a/71o88pe0aRq1Z0VClvaJ5LiWI0t0OfyFsR15y52wQfTDil9OPuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIipZk9a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C53606A31A;
	Fri, 11 Dec 2026 02:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIipZk9a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269001F00A04;
	Fri, 11 Dec 2026 02:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796956645;
	bh=U6U9ynnzQktHdJOxjzKaS9E/OdTJb0lw1cvtS3/erwA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=HIipZk9avP4lu1JFUK2GAdXHU5tprDQg7fmdSly2ZoQyHIrY7YkysfKPLKSqkJQC7
	 nj8s6c5VXKe4zofAt2ohosHCgsxqD4JFaIhXDN5bV9mmLcnOSCKjPionrk/3LMZ6nu
	 aXTmQdS7RtsyEfNoZhUqkx8gqw4TTtyJdgjYQMHCYJiGTC1b4/ndeYBZQcrcQn9Gf3
	 eQelKKUKSeh+X0F5hI5j70Zx5MOufM3F20RpdPvpIEEMtXLhDImmxRMKEyqLY5oq62
	 67kcP+N8qZGdkbPdZS/hF8SRE9VQ5Myz68XpchH4WvQfnsXhj7IPh6kxdRGhibZUm+
	 nRNyRpM4TDx3A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CBF8380331C;
	Fri, 11 Dec 2026 02:37:25 +0000 (UTC)
Subject: Re: [GIT PULL] SCSI fixes for 7.4-rc6+
From: pr-tracker-bot@kernel.org
In-Reply-To: <5d17a6d2d54434e8de52150e35a5eaa948756bc0.camel@HansenPartnership.com>
References: <5d17a6d2d54434e8de52150e35a5eaa948756bc0.camel@HansenPartnership.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <5d17a6d2d54434e8de52150e35a5eaa948756bc0.camel@HansenPartnership.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/jejb/scsi.git/ tags/scsi-fixes
X-PR-Tracked-Commit-Id: aa4c3f7f1c683cbe2da332774e439376d651faa0
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4f92b4eb53d9cd3f0ecc51983758621efbae9307
Message-Id: <179695664378.4018488.912415932465980810.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 02:37:23 +0000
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

The pull request you sent on Thu, 10 Dec 2026 16:56:51 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/jejb/scsi.git/ tags/scsi-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4f92b4eb53d9cd3f0ecc51983758621efbae9307

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
