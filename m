Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486344;
	b=r4PCPfaywjYK0BOnjkhNw+rKRAdPJFHAXDqDeXyTZUOZwfeLxmkTf09aXTN98LeG9b2W
	 L0qsp01+uFyHEXyusnRH5tBYRBCTc9/UP6II/u4Ttu2o+IJiSJE+8LF8BiDqzn1VtEsIj
	 V3K4UDpFsibw2CjtlX9l9Rs1vSDptLqOA8QUm4a/R2rVopsz8L5AHr5yDppSuzpiBFCj9
	 tLyS6gsVjsqt4yj9dx0JAfgMQ0LrB4V7J6G1fEsn8swT/gOOyXTT4VoIcDC1M+1D0leDz
	 fDLNK6pgYFbZZdpsdIm4V88uSzdDFlgDrOi56q2jBSZsc4mOXKQLLPryhyIuCd5tGYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486344;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=VUDOsoHsrroP/mMhIF7jxxKpG1GnsfpP5Z9AaYZd7xg=;
	b=eKJfYL4YiQQpoWKDpjsqhlLMSze6j1xpsboxoUcFKd7SB0DumbmjQuJq1YnzD/f3feT7
	 ViF4ePhI81kpQJSLOqAFuGAbyIdcExdYJh3t5oV3nzSzTYJa6wd+I9YeGto37gZV2ERAK
	 nkNzoTe5L1nSk3L52LnZiUDDp1I6yZjdFT/y0C9GeXB2vTIuE8/i4FpH5vuddg9pHOQGi
	 GTuZ2N9rcXZYLsbOCKdMe7ELZNRNygy3TVY6VWoHYrlBjGI/fXr+AedtWjQE9m+2IXOJe
	 ta7h7zNn4bsY8iSe6hSKnW1dD0xswbPoOKhJbFOr5Su7A3QK8wjwbGDBSbO5TJ/vu6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3ATNLiU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F536606A682;
	Mon, 28 Dec 2026 19:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3ATNLiU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BA201F000E7;
	Mon, 28 Dec 2026 19:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486344;
	bh=VUDOsoHsrroP/mMhIF7jxxKpG1GnsfpP5Z9AaYZd7xg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=R3ATNLiUDswRGOnlgwlI7cvv7pCzb00PX7AeCXJDx6laJpxsqFiS5lA0NNIbv2a6N
	 MTF+2k1J7jbvC8IDfwXCOkwmadBfA1qhoGTIehjhJuaHA5GsS55zZSmsBC5O5acv42
	 kka4xPWXox3xM1Hjcf3w4VgjsZmtaegLUSJbqYrq2+VZvkom2E1ivXfuAxpZUA1mY3
	 aXvNBSJhe7WGsum0pByBrCjLJLFZkeO6DgQpAsMI/64PtEs0AugK7ZWbGuiOrxPLQi
	 pEgc8tpxx0Gnp7mH6jrd/2b05MwxeEdU4ANbRgs2zY9KihhLOxDkEyMMWRSVdgiXvW
	 FyfJIksG+4kHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3ED7D3931060;
	Mon, 28 Dec 2026 19:32:24 +0000 (UTC)
Subject: Re: [GIT PULL] SCSI updates for the 7.4+ merge window
From: pr-tracker-bot@kernel.org
In-Reply-To: <4752c5e1559c67dd17e574a69055b11af39b6c6e.camel@HansenPartnership.com>
References: <4752c5e1559c67dd17e574a69055b11af39b6c6e.camel@HansenPartnership.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <4752c5e1559c67dd17e574a69055b11af39b6c6e.camel@HansenPartnership.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/jejb/scsi.git/ tags/scsi-misc
X-PR-Tracked-Commit-Id: 60a37fefc2cf68f68b03a02f3e49d0b4a08e5e8e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
Message-Id: <179848634284.1943044.7875939749921144467.pr-tracker-bot@kernel.org>
Date: Mon, 28 Dec 2026 19:32:22 +0000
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

The pull request you sent on Sat, 26 Dec 2026 11:51:53 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/jejb/scsi.git/ tags/scsi-misc

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
